#!/bin/bash
# Claude Code Widgets — installer for macOS
# Installs 3 widgets: Claude Code cheatsheet + Claude in Trae + ⌘⇧P Commands
# Features: drag, minimize, hide (pill), remove, light/dark auto+manual
# Usage: bash install-claude-widgets.sh

set -e

echo "=== Claude Code Widgets Installer ==="
echo ""

# 1. Homebrew
if ! command -v brew &>/dev/null; then
  echo "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  [ -f /opt/homebrew/bin/brew ] && eval "$(/opt/homebrew/bin/brew shellenv)"
else
  echo "Homebrew: OK"
fi

# 2. Übersicht
if ! brew list --cask ubersicht &>/dev/null 2>&1 && [ ! -d "/Applications/Übersicht.app" ]; then
  echo "Installing Übersicht..."
  brew install --cask ubersicht
else
  echo "Übersicht: OK"
fi

# 3. Widgets dir
WIDGET_DIR="$HOME/Library/Application Support/Übersicht/widgets"
mkdir -p "$WIDGET_DIR"

# ============================================================
# Widget 1: Claude Code Cheatsheet
# ============================================================
cat > "$WIDGET_DIR/claude-cheatsheet.jsx" << 'WIDGET_EOF'
import { run } from "uebersicht";
export const refreshFrequency = 5000;
export const command = `defaults read -g AppleInterfaceStyle 2>/dev/null || echo Light`;
export const className = `
  top: 60px; right: 30px; width: 300px;
  font-family: -apple-system, "SF Pro Text", "Helvetica Neue", sans-serif;
  font-size: 13px; -webkit-font-smoothing: antialiased; z-index: 1; cursor: default;
  * { margin: 0; padding: 0; box-sizing: border-box; }
  .widget-wrap { background: rgba(255,255,255,0.72); backdrop-filter: blur(40px) saturate(1.8); -webkit-backdrop-filter: blur(40px) saturate(1.8); border: 0.5px solid rgba(0,0,0,0.12); border-radius: 16px; padding: 14px 16px; box-shadow: 0 0 0 0.5px rgba(0,0,0,0.06), 0 4px 16px rgba(0,0,0,0.08), 0 1px 3px rgba(0,0,0,0.06); color: #1d1d1f; transition: background 0.3s, color 0.3s, border-color 0.3s, box-shadow 0.3s; }
  .widget-wrap.dark { background: rgba(40,40,42,0.72); border-color: rgba(255,255,255,0.1); box-shadow: 0 0 0 0.5px rgba(255,255,255,0.05), 0 4px 16px rgba(0,0,0,0.3), 0 1px 3px rgba(0,0,0,0.2); color: #f5f5f7; }
  .drag-handle { width: 36px; height: 4px; background: rgba(0,0,0,0.15); border-radius: 2px; margin: 0 auto 10px; cursor: grab; transition: background 0.3s; }
  .dark .drag-handle { background: rgba(255,255,255,0.2); }
  .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
  .header.collapsed { margin-bottom: 0; }
  h1 { font-size: 13px; font-weight: 600; letter-spacing: 0.5px; color: inherit; opacity: 0.85; flex: 1; text-align: center; }
  .ctrl-btn { width: 22px; height: 22px; border-radius: 50%; border: 0.5px solid rgba(0,0,0,0.12); background: rgba(0,0,0,0.05); cursor: pointer; display: flex; align-items: center; justify-content: center; font-size: 12px; line-height: 1; transition: background 0.2s, border-color 0.2s; flex-shrink: 0; color: inherit; padding: 0; margin-left: 4px; }
  .ctrl-btn:hover { background: rgba(0,0,0,0.1); }
  .dark .ctrl-btn { border-color: rgba(255,255,255,0.15); background: rgba(255,255,255,0.08); }
  .dark .ctrl-btn:hover { background: rgba(255,255,255,0.15); }
  .ctrl-btn.close:hover { background: rgba(255,59,48,0.2); }
  .dark .ctrl-btn.close:hover { background: rgba(255,69,58,0.3); }
  .btn-group { display: flex; align-items: center; }
  .section { margin-bottom: 8px; background: rgba(0,0,0,0.04); border-radius: 10px; padding: 8px 10px; transition: background 0.3s; }
  .section:last-child { margin-bottom: 0; }
  .dark .section { background: rgba(255,255,255,0.06); }
  h2 { font-size: 11px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; color: #007aff; transition: color 0.3s; }
  .dark h2 { color: #0a84ff; }
  .row { display: flex; justify-content: space-between; align-items: center; padding: 2px 0; line-height: 1.5; }
  .desc { font-size: 12px; flex: 1; opacity: 0.75; }
  .key { font-family: "SF Mono", "Menlo", monospace; font-size: 11px; background: rgba(0,0,0,0.06); border: 0.5px solid rgba(0,0,0,0.1); padding: 1px 7px; border-radius: 5px; white-space: nowrap; margin-left: 6px; color: inherit; transition: background 0.3s, border-color 0.3s; }
  .dark .key { background: rgba(255,255,255,0.08); border-color: rgba(255,255,255,0.1); }
  .pill { display: inline-flex; align-items: center; gap: 6px; background: rgba(255,255,255,0.72); backdrop-filter: blur(40px) saturate(1.8); -webkit-backdrop-filter: blur(40px) saturate(1.8); border: 0.5px solid rgba(0,0,0,0.12); border-radius: 20px; padding: 6px 14px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); cursor: pointer; font-size: 12px; font-weight: 500; color: #1d1d1f; transition: background 0.2s, box-shadow 0.2s; }
  .pill:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.12); }
  .pill.dark { background: rgba(40,40,42,0.72); border-color: rgba(255,255,255,0.1); color: #f5f5f7; }
  .pill.dark:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.3); }
  .pill-icon { font-size: 14px; }
  .content { overflow: hidden; transition: max-height 0.3s ease, opacity 0.3s ease; }
  .content.open { max-height: 600px; opacity: 1; }
  .content.shut { max-height: 0; opacity: 0; }
`;
export const initialState = { x: 0, y: 0, dragging: false, themeOverride: null, minimized: false, hidden: false };
export const updateState = (event, prev) => {
  if (!event) return prev;
  if (event.type === "DRAG_START") return { ...prev, dragging: true, startX: event.cx, startY: event.cy, origX: prev.x, origY: prev.y };
  if (event.type === "DRAG_MOVE" && prev.dragging) return { ...prev, x: prev.origX + (event.cx - prev.startX), y: prev.origY + (event.cy - prev.startY) };
  if (event.type === "DRAG_END") return { ...prev, dragging: false };
  if (event.type === "TOGGLE_THEME") { const d = prev.themeOverride ? prev.themeOverride === "dark" : event.systemDark; return { ...prev, themeOverride: d ? "light" : "dark" }; }
  if (event.type === "RESET_THEME") return { ...prev, themeOverride: null };
  if (event.type === "MINIMIZE") return { ...prev, minimized: !prev.minimized };
  if (event.type === "HIDE") return { ...prev, hidden: true };
  if (event.type === "SHOW") return { ...prev, hidden: false };
  if (event.type === "REMOVE") return { ...prev, removed: true };
  return prev;
};
export const render = ({ output, x, y, themeOverride, minimized, hidden, removed }, dispatch) => {
  const systemDark = output && output.trim() === "Dark";
  const isDark = themeOverride ? themeOverride === "dark" : systemDark;
  const isManual = themeOverride !== null;
  const style = { transform: `translate(${x}px, ${y}px)` };
  const widgetFile = "$HOME/Library/Application Support/Übersicht/widgets/claude-cheatsheet.jsx";
  const doRemove = () => { dispatch({ type: "REMOVE" }); run(`rm "${widgetFile}"`); };
  const onMouseDown = (e) => {
    e.preventDefault(); dispatch({ type: "DRAG_START", cx: e.clientX, cy: e.clientY });
    const onMove = (ev) => dispatch({ type: "DRAG_MOVE", cx: ev.clientX, cy: ev.clientY });
    const onUp = () => { dispatch({ type: "DRAG_END" }); window.removeEventListener("mousemove", onMove); window.removeEventListener("mouseup", onUp); };
    window.addEventListener("mousemove", onMove); window.addEventListener("mouseup", onUp);
  };
  if (removed) return null;
  if (hidden) {
    return (<div style={{ ...style, display: "flex", alignItems: "center", gap: 4 }}>
      <div className={"pill" + (isDark ? " dark" : "")} onClick={() => dispatch({ type: "SHOW" })}><span className="pill-icon">&#9776;</span><span>Claude Code</span></div>
      <button className="ctrl-btn close" onClick={doRemove} title="Удалить виджет" style={{ width: 18, height: 18, fontSize: 10, borderRadius: "50%", border: "0.5px solid rgba(0,0,0,0.12)", background: "rgba(0,0,0,0.05)", cursor: "pointer", display: "flex", alignItems: "center", justifyContent: "center", color: "inherit" }}>{"\u00D7"}</button>
    </div>);
  }
  const icon = isDark ? "\u263E" : "\u2600";
  const themeTitle = isManual ? (isDark ? "Dark" : "Light") + " (manual). Dbl-click = auto" : "Auto. Click to override";
  return (
    <div className={"widget-wrap" + (isDark ? " dark" : "")} style={style}>
      <div className="drag-handle" onMouseDown={onMouseDown} />
      <div className={"header" + (minimized ? " collapsed" : "")}>
        <button className="ctrl-btn" onClick={() => dispatch({ type: "TOGGLE_THEME", systemDark })} onDoubleClick={(e) => { e.preventDefault(); dispatch({ type: "RESET_THEME" }); }} title={themeTitle}>{icon}</button>
        <h1>Claude Code</h1>
        <div className="btn-group">
          <button className="ctrl-btn" onClick={() => dispatch({ type: "MINIMIZE" })} title={minimized ? "Развернуть" : "Свернуть"}>{minimized ? "+" : "\u2013"}</button>
          <button className="ctrl-btn close" onClick={() => dispatch({ type: "HIDE" })} title="Убрать">{"\u00D7"}</button>
        </div>
      </div>
      <div className={"content " + (minimized ? "shut" : "open")}>
        <div className="section"><h2>Клавиши</h2>
          <div className="row"><span className="desc">Отменить</span><span className="key">^C</span></div>
          <div className="row"><span className="desc">Очистить экран</span><span className="key">^L</span></div>
          <div className="row"><span className="desc">Откатить</span><span className="key">Esc Esc</span></div>
          <div className="row"><span className="desc">Мышление</span><span className="key">⌥T</span></div>
          <div className="row"><span className="desc">Сменить модель</span><span className="key">⌥P</span></div>
          <div className="row"><span className="desc">Разрешения</span><span className="key">⇧Tab</span></div>
          <div className="row"><span className="desc">Задачи</span><span className="key">^T</span></div>
          <div className="row"><span className="desc">Новая строка</span><span className="key">⌥Enter</span></div>
          <div className="row"><span className="desc">Файл в промпт</span><span className="key">@путь</span></div>
          <div className="row"><span className="desc">Bash</span><span className="key">!cmd</span></div>
        </div>
        <div className="section"><h2>Команды</h2>
          <div className="row"><span className="desc">Справка</span><span className="key">/help</span></div>
          <div className="row"><span className="desc">Сжать контекст</span><span className="key">/compact</span></div>
          <div className="row"><span className="desc">Новая сессия</span><span className="key">/clear</span></div>
          <div className="row"><span className="desc">Память</span><span className="key">/memory</span></div>
          <div className="row"><span className="desc">Настройки</span><span className="key">/config</span></div>
          <div className="row"><span className="desc">Ревью кода</span><span className="key">/simplify</span></div>
          <div className="row"><span className="desc">Массовые правки</span><span className="key">/batch</span></div>
        </div>
        <div className="section"><h2>Терминал</h2>
          <div className="row"><span className="desc">Claude Code</span><span className="key">c</span></div>
          <div className="row"><span className="desc">Git status</span><span className="key">gs</span></div>
          <div className="row"><span className="desc">Git diff</span><span className="key">gd</span></div>
          <div className="row"><span className="desc">Git log</span><span className="key">gl</span></div>
        </div>
        <div className="section"><h2>Полезное</h2>
          <div className="row"><span className="desc">Запомни</span><span className="key">"запомни..."</span></div>
          <div className="row"><span className="desc">MCP сервер</span><span className="key">claude mcp add</span></div>
          <div className="row"><span className="desc">Субагенты</span><span className="key">/agents</span></div>
          <div className="row"><span className="desc">Хуки</span><span className="key">/hooks</span></div>
        </div>
      </div>
    </div>
  );
};
WIDGET_EOF

echo "Widget 1 (Claude Code): OK"

# ============================================================
# Widget 2: Claude in Trae
# ============================================================
cat > "$WIDGET_DIR/claude-trae.jsx" << 'WIDGET_EOF'
import { run } from "uebersicht";
export const refreshFrequency = 5000;
export const command = `defaults read -g AppleInterfaceStyle 2>/dev/null || echo Light`;
export const className = `
  top: 60px; right: 350px; width: 280px;
  font-family: -apple-system, "SF Pro Text", "Helvetica Neue", sans-serif;
  font-size: 13px; -webkit-font-smoothing: antialiased; z-index: 1; cursor: default;
  * { margin: 0; padding: 0; box-sizing: border-box; }
  .widget-wrap { background: rgba(255,255,255,0.72); backdrop-filter: blur(40px) saturate(1.8); -webkit-backdrop-filter: blur(40px) saturate(1.8); border: 0.5px solid rgba(0,0,0,0.12); border-radius: 16px; padding: 14px 16px; box-shadow: 0 0 0 0.5px rgba(0,0,0,0.06), 0 4px 16px rgba(0,0,0,0.08), 0 1px 3px rgba(0,0,0,0.06); color: #1d1d1f; transition: background 0.3s, color 0.3s, border-color 0.3s, box-shadow 0.3s; }
  .widget-wrap.dark { background: rgba(40,40,42,0.72); border-color: rgba(255,255,255,0.1); box-shadow: 0 0 0 0.5px rgba(255,255,255,0.05), 0 4px 16px rgba(0,0,0,0.3), 0 1px 3px rgba(0,0,0,0.2); color: #f5f5f7; }
  .drag-handle { width: 36px; height: 4px; background: rgba(0,0,0,0.15); border-radius: 2px; margin: 0 auto 10px; cursor: grab; transition: background 0.3s; }
  .dark .drag-handle { background: rgba(255,255,255,0.2); }
  .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
  .header.collapsed { margin-bottom: 0; }
  h1 { font-size: 13px; font-weight: 600; letter-spacing: 0.5px; color: inherit; opacity: 0.85; flex: 1; text-align: center; }
  .ctrl-btn { width: 22px; height: 22px; border-radius: 50%; border: 0.5px solid rgba(0,0,0,0.12); background: rgba(0,0,0,0.05); cursor: pointer; display: flex; align-items: center; justify-content: center; font-size: 12px; line-height: 1; transition: background 0.2s, border-color 0.2s; flex-shrink: 0; color: inherit; padding: 0; margin-left: 4px; }
  .ctrl-btn:hover { background: rgba(0,0,0,0.1); }
  .dark .ctrl-btn { border-color: rgba(255,255,255,0.15); background: rgba(255,255,255,0.08); }
  .dark .ctrl-btn:hover { background: rgba(255,255,255,0.15); }
  .ctrl-btn.close:hover { background: rgba(255,59,48,0.2); }
  .dark .ctrl-btn.close:hover { background: rgba(255,69,58,0.3); }
  .btn-group { display: flex; align-items: center; }
  .section { margin-bottom: 8px; background: rgba(0,0,0,0.04); border-radius: 10px; padding: 8px 10px; transition: background 0.3s; }
  .section:last-child { margin-bottom: 0; }
  .dark .section { background: rgba(255,255,255,0.06); }
  h2 { font-size: 11px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; color: #007aff; transition: color 0.3s; }
  .dark h2 { color: #0a84ff; }
  .row { display: flex; justify-content: space-between; align-items: center; padding: 2px 0; line-height: 1.5; }
  .desc { font-size: 12px; flex: 1; opacity: 0.75; }
  .key { font-family: "SF Mono", "Menlo", monospace; font-size: 11px; background: rgba(0,0,0,0.06); border: 0.5px solid rgba(0,0,0,0.1); padding: 1px 7px; border-radius: 5px; white-space: nowrap; margin-left: 6px; color: inherit; transition: background 0.3s, border-color 0.3s; }
  .dark .key { background: rgba(255,255,255,0.08); border-color: rgba(255,255,255,0.1); }
  .note { font-size: 11px; opacity: 0.55; line-height: 1.4; padding: 3px 0 0; }
  .pill { display: inline-flex; align-items: center; gap: 6px; background: rgba(255,255,255,0.72); backdrop-filter: blur(40px) saturate(1.8); -webkit-backdrop-filter: blur(40px) saturate(1.8); border: 0.5px solid rgba(0,0,0,0.12); border-radius: 20px; padding: 6px 14px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); cursor: pointer; font-size: 12px; font-weight: 500; color: #1d1d1f; transition: background 0.2s, box-shadow 0.2s; }
  .pill:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.12); }
  .pill.dark { background: rgba(40,40,42,0.72); border-color: rgba(255,255,255,0.1); color: #f5f5f7; }
  .pill.dark:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.3); }
  .pill-icon { font-size: 14px; }
  .content { overflow: hidden; transition: max-height 0.3s ease, opacity 0.3s ease; }
  .content.open { max-height: 500px; opacity: 1; }
  .content.shut { max-height: 0; opacity: 0; }
`;
export const initialState = { x: 0, y: 0, dragging: false, themeOverride: null, minimized: false, hidden: false };
export const updateState = (event, prev) => {
  if (!event) return prev;
  if (event.type === "DRAG_START") return { ...prev, dragging: true, startX: event.cx, startY: event.cy, origX: prev.x, origY: prev.y };
  if (event.type === "DRAG_MOVE" && prev.dragging) return { ...prev, x: prev.origX + (event.cx - prev.startX), y: prev.origY + (event.cy - prev.startY) };
  if (event.type === "DRAG_END") return { ...prev, dragging: false };
  if (event.type === "TOGGLE_THEME") { const d = prev.themeOverride ? prev.themeOverride === "dark" : event.systemDark; return { ...prev, themeOverride: d ? "light" : "dark" }; }
  if (event.type === "RESET_THEME") return { ...prev, themeOverride: null };
  if (event.type === "MINIMIZE") return { ...prev, minimized: !prev.minimized };
  if (event.type === "HIDE") return { ...prev, hidden: true };
  if (event.type === "SHOW") return { ...prev, hidden: false };
  if (event.type === "REMOVE") return { ...prev, removed: true };
  return prev;
};
export const render = ({ output, x, y, themeOverride, minimized, hidden, removed }, dispatch) => {
  const systemDark = output && output.trim() === "Dark";
  const isDark = themeOverride ? themeOverride === "dark" : systemDark;
  const isManual = themeOverride !== null;
  const style = { transform: `translate(${x}px, ${y}px)` };
  const widgetFile = "$HOME/Library/Application Support/Übersicht/widgets/claude-trae.jsx";
  const doRemove = () => { dispatch({ type: "REMOVE" }); run(`rm "${widgetFile}"`); };
  const onMouseDown = (e) => {
    e.preventDefault(); dispatch({ type: "DRAG_START", cx: e.clientX, cy: e.clientY });
    const onMove = (ev) => dispatch({ type: "DRAG_MOVE", cx: ev.clientX, cy: ev.clientY });
    const onUp = () => { dispatch({ type: "DRAG_END" }); window.removeEventListener("mousemove", onMove); window.removeEventListener("mouseup", onUp); };
    window.addEventListener("mousemove", onMove); window.addEventListener("mouseup", onUp);
  };
  if (removed) return null;
  if (hidden) {
    return (<div style={{ ...style, display: "flex", alignItems: "center", gap: 4 }}>
      <div className={"pill" + (isDark ? " dark" : "")} onClick={() => dispatch({ type: "SHOW" })}><span className="pill-icon">&#9776;</span><span>Trae</span></div>
      <button className="ctrl-btn close" onClick={doRemove} title="Удалить виджет" style={{ width: 18, height: 18, fontSize: 10, borderRadius: "50%", border: "0.5px solid rgba(0,0,0,0.12)", background: "rgba(0,0,0,0.05)", cursor: "pointer", display: "flex", alignItems: "center", justifyContent: "center", color: "inherit" }}>{"\u00D7"}</button>
    </div>);
  }
  const icon = isDark ? "\u263E" : "\u2600";
  const themeTitle = isManual ? (isDark ? "Dark" : "Light") + " (manual). Dbl-click = auto" : "Auto. Click to override";
  return (
    <div className={"widget-wrap" + (isDark ? " dark" : "")} style={style}>
      <div className="drag-handle" onMouseDown={onMouseDown} />
      <div className={"header" + (minimized ? " collapsed" : "")}>
        <button className="ctrl-btn" onClick={() => dispatch({ type: "TOGGLE_THEME", systemDark })} onDoubleClick={(e) => { e.preventDefault(); dispatch({ type: "RESET_THEME" }); }} title={themeTitle}>{icon}</button>
        <h1>Claude in Trae</h1>
        <div className="btn-group">
          <button className="ctrl-btn" onClick={() => dispatch({ type: "MINIMIZE" })} title={minimized ? "Развернуть" : "Свернуть"}>{minimized ? "+" : "\u2013"}</button>
          <button className="ctrl-btn close" onClick={() => dispatch({ type: "HIDE" })} title="Убрать">{"\u00D7"}</button>
        </div>
      </div>
      <div className={"content " + (minimized ? "shut" : "open")}>
        <div className="section"><h2>Открыть Claude в Trae</h2>
          <div className="row"><span className="desc">Палитра команд</span><span className="key">⌘⇧P</span></div>
          <div className="row"><span className="desc">Боковая панель</span><span className="key">Side Bar</span></div>
          <div className="row"><span className="desc">Вкладкой</span><span className="key">New Tab</span></div>
          <div className="row"><span className="desc">В терминале</span><span className="key">claude</span></div>
          <div className="note">Набери "Claude" в палитре</div>
        </div>
        <div className="section"><h2>Работа в Trae</h2>
          <div className="row"><span className="desc">Упомянуть файл</span><span className="key">@файл</span></div>
          <div className="row"><span className="desc">Вставить ссылку</span><span className="key">^K</span></div>
          <div className="row"><span className="desc">Терминал</span><span className="key">^`</span></div>
          <div className="row"><span className="desc">Фокус на чат</span><span className="key">Focus Input</span></div>
        </div>
        <div className="section"><h2>Первые шаги в проекте</h2>
          <div className="row"><span className="desc">Создать CLAUDE.md</span><span className="key">/init</span></div>
          <div className="row"><span className="desc">Обновить Claude</span><span className="key">brew upgrade claude-code</span></div>
          <div className="note">Запускай из папки проекта, не из ~</div>
        </div>
        <div className="section"><h2>Режимы Claude Code</h2>
          <div className="row"><span className="desc">Боковая панель</span><span className="key">код + чат рядом</span></div>
          <div className="row"><span className="desc">Вкладка</span><span className="key">большой чат</span></div>
          <div className="row"><span className="desc">Терминал</span><span className="key">полный CLI</span></div>
          <div className="note">Side Bar — обычная работа, Terminal — сложные задачи</div>
        </div>
      </div>
    </div>
  );
};
WIDGET_EOF

echo "Widget 2 (Claude in Trae): OK"

# ============================================================
# Widget 3: ⌘⇧P Commands
# ============================================================
cat > "$WIDGET_DIR/claude-commands.jsx" << 'WIDGET_EOF'
import { run } from "uebersicht";
export const refreshFrequency = 5000;
export const command = `defaults read -g AppleInterfaceStyle 2>/dev/null || echo Light`;
export const className = `
  top: 60px; right: 650px; width: 340px;
  font-family: -apple-system, "SF Pro Text", "Helvetica Neue", sans-serif;
  font-size: 13px; -webkit-font-smoothing: antialiased; z-index: 1; cursor: default;
  * { margin: 0; padding: 0; box-sizing: border-box; }
  .widget-wrap { background: rgba(255,255,255,0.72); backdrop-filter: blur(40px) saturate(1.8); -webkit-backdrop-filter: blur(40px) saturate(1.8); border: 0.5px solid rgba(0,0,0,0.12); border-radius: 16px; padding: 14px 16px; box-shadow: 0 0 0 0.5px rgba(0,0,0,0.06), 0 4px 16px rgba(0,0,0,0.08), 0 1px 3px rgba(0,0,0,0.06); color: #1d1d1f; transition: background 0.3s, color 0.3s, border-color 0.3s, box-shadow 0.3s; }
  .widget-wrap.dark { background: rgba(40,40,42,0.72); border-color: rgba(255,255,255,0.1); box-shadow: 0 0 0 0.5px rgba(255,255,255,0.05), 0 4px 16px rgba(0,0,0,0.3), 0 1px 3px rgba(0,0,0,0.2); color: #f5f5f7; }
  .drag-handle { width: 36px; height: 4px; background: rgba(0,0,0,0.15); border-radius: 2px; margin: 0 auto 10px; cursor: grab; transition: background 0.3s; }
  .dark .drag-handle { background: rgba(255,255,255,0.2); }
  .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
  .header.collapsed { margin-bottom: 0; }
  h1 { font-size: 13px; font-weight: 600; letter-spacing: 0.5px; color: inherit; opacity: 0.85; flex: 1; text-align: center; }
  .ctrl-btn { width: 22px; height: 22px; border-radius: 50%; border: 0.5px solid rgba(0,0,0,0.12); background: rgba(0,0,0,0.05); cursor: pointer; display: flex; align-items: center; justify-content: center; font-size: 12px; line-height: 1; transition: background 0.2s, border-color 0.2s; flex-shrink: 0; color: inherit; padding: 0; margin-left: 4px; }
  .ctrl-btn:hover { background: rgba(0,0,0,0.1); }
  .dark .ctrl-btn { border-color: rgba(255,255,255,0.15); background: rgba(255,255,255,0.08); }
  .dark .ctrl-btn:hover { background: rgba(255,255,255,0.15); }
  .ctrl-btn.close:hover { background: rgba(255,59,48,0.2); }
  .dark .ctrl-btn.close:hover { background: rgba(255,69,58,0.3); }
  .btn-group { display: flex; align-items: center; }
  .section { margin-bottom: 8px; background: rgba(0,0,0,0.04); border-radius: 10px; padding: 8px 10px; transition: background 0.3s; }
  .section:last-child { margin-bottom: 0; }
  .dark .section { background: rgba(255,255,255,0.06); }
  h2 { font-size: 11px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 4px; color: #007aff; transition: color 0.3s; }
  .dark h2 { color: #0a84ff; }
  .row { display: flex; justify-content: space-between; align-items: baseline; padding: 2.5px 0; line-height: 1.5; }
  .desc { font-size: 12px; opacity: 0.65; flex: 1; padding-left: 6px; }
  .cmd { font-family: "SF Mono", "Menlo", monospace; font-size: 11px; background: rgba(0,0,0,0.06); border: 0.5px solid rgba(0,0,0,0.1); padding: 1px 7px; border-radius: 5px; white-space: nowrap; color: inherit; transition: background 0.3s, border-color 0.3s; flex-shrink: 0; }
  .dark .cmd { background: rgba(255,255,255,0.08); border-color: rgba(255,255,255,0.1); }
  .note { font-size: 11px; opacity: 0.55; line-height: 1.4; padding: 4px 0 0; }
  .pill { display: inline-flex; align-items: center; gap: 6px; background: rgba(255,255,255,0.72); backdrop-filter: blur(40px) saturate(1.8); -webkit-backdrop-filter: blur(40px) saturate(1.8); border: 0.5px solid rgba(0,0,0,0.12); border-radius: 20px; padding: 6px 14px; box-shadow: 0 2px 8px rgba(0,0,0,0.08); cursor: pointer; font-size: 12px; font-weight: 500; color: #1d1d1f; transition: background 0.2s, box-shadow 0.2s; }
  .pill:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.12); }
  .pill.dark { background: rgba(40,40,42,0.72); border-color: rgba(255,255,255,0.1); color: #f5f5f7; }
  .pill.dark:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.3); }
  .pill-icon { font-size: 14px; }
  .content { overflow: hidden; transition: max-height 0.3s ease, opacity 0.3s ease; }
  .content.open { max-height: 700px; opacity: 1; }
  .content.shut { max-height: 0; opacity: 0; }
`;
export const initialState = { x: 0, y: 0, dragging: false, themeOverride: null, minimized: false, hidden: false };
export const updateState = (event, prev) => {
  if (!event) return prev;
  if (event.type === "DRAG_START") return { ...prev, dragging: true, startX: event.cx, startY: event.cy, origX: prev.x, origY: prev.y };
  if (event.type === "DRAG_MOVE" && prev.dragging) return { ...prev, x: prev.origX + (event.cx - prev.startX), y: prev.origY + (event.cy - prev.startY) };
  if (event.type === "DRAG_END") return { ...prev, dragging: false };
  if (event.type === "TOGGLE_THEME") { const d = prev.themeOverride ? prev.themeOverride === "dark" : event.systemDark; return { ...prev, themeOverride: d ? "light" : "dark" }; }
  if (event.type === "RESET_THEME") return { ...prev, themeOverride: null };
  if (event.type === "MINIMIZE") return { ...prev, minimized: !prev.minimized };
  if (event.type === "HIDE") return { ...prev, hidden: true };
  if (event.type === "SHOW") return { ...prev, hidden: false };
  if (event.type === "REMOVE") return { ...prev, removed: true };
  return prev;
};
export const render = ({ output, x, y, themeOverride, minimized, hidden, removed }, dispatch) => {
  const systemDark = output && output.trim() === "Dark";
  const isDark = themeOverride ? themeOverride === "dark" : systemDark;
  const isManual = themeOverride !== null;
  const style = { transform: `translate(${x}px, ${y}px)` };
  const widgetFile = "$HOME/Library/Application Support/Übersicht/widgets/claude-commands.jsx";
  const doRemove = () => { dispatch({ type: "REMOVE" }); run(`rm "${widgetFile}"`); };
  const onMouseDown = (e) => {
    e.preventDefault(); dispatch({ type: "DRAG_START", cx: e.clientX, cy: e.clientY });
    const onMove = (ev) => dispatch({ type: "DRAG_MOVE", cx: ev.clientX, cy: ev.clientY });
    const onUp = () => { dispatch({ type: "DRAG_END" }); window.removeEventListener("mousemove", onMove); window.removeEventListener("mouseup", onUp); };
    window.addEventListener("mousemove", onMove); window.addEventListener("mouseup", onUp);
  };
  if (removed) return null;
  if (hidden) {
    return (<div style={{ ...style, display: "flex", alignItems: "center", gap: 4 }}>
      <div className={"pill" + (isDark ? " dark" : "")} onClick={() => dispatch({ type: "SHOW" })}><span className="pill-icon">&#9776;</span><span>Commands</span></div>
      <button className="ctrl-btn close" onClick={doRemove} title="Удалить виджет" style={{ width: 18, height: 18, fontSize: 10, borderRadius: "50%", border: "0.5px solid rgba(0,0,0,0.12)", background: "rgba(0,0,0,0.05)", cursor: "pointer", display: "flex", alignItems: "center", justifyContent: "center", color: "inherit" }}>{"\u00D7"}</button>
    </div>);
  }
  const icon = isDark ? "\u263E" : "\u2600";
  const themeTitle = isManual ? (isDark ? "Dark" : "Light") + " (manual). Dbl-click = auto" : "Auto. Click to override";
  return (
    <div className={"widget-wrap" + (isDark ? " dark" : "")} style={style}>
      <div className="drag-handle" onMouseDown={onMouseDown} />
      <div className={"header" + (minimized ? " collapsed" : "")}>
        <button className="ctrl-btn" onClick={() => dispatch({ type: "TOGGLE_THEME", systemDark })} onDoubleClick={(e) => { e.preventDefault(); dispatch({ type: "RESET_THEME" }); }} title={themeTitle}>{icon}</button>
        <h1>Commands</h1>
        <div className="btn-group">
          <button className="ctrl-btn" onClick={() => dispatch({ type: "MINIMIZE" })} title={minimized ? "Развернуть" : "Свернуть"}>{minimized ? "+" : "\u2013"}</button>
          <button className="ctrl-btn close" onClick={() => dispatch({ type: "HIDE" })} title="Убрать">{"\u00D7"}</button>
        </div>
      </div>
      <div className={"content " + (minimized ? "shut" : "open")}>
        <div className="section"><h2>Основные</h2>
          <div className="row"><span className="cmd">Open in Side Bar</span><span className="desc">Боковая панель</span></div>
          <div className="row"><span className="cmd">Open in New Tab</span><span className="desc">Вкладка на весь экран</span></div>
          <div className="row"><span className="cmd">Open in Terminal</span><span className="desc">CLI в терминале</span></div>
          <div className="row"><span className="cmd">Open in New Window</span><span className="desc">Отдельное окно</span></div>
        </div>
        <div className="section"><h2>Навигация</h2>
          <div className="row"><span className="cmd">Focus Input</span><span className="desc">Курсор в чат</span></div>
          <div className="row"><span className="cmd">Focus on View</span><span className="desc">Фокус на панель</span></div>
          <div className="row"><span className="cmd">Toggle Claude Code</span><span className="desc">Показать / скрыть</span></div>
          <div className="row"><span className="cmd">@-Mention</span><span className="desc">Ссылка на файл (^K)</span></div>
        </div>
        <div className="section"><h2>Прочее</h2>
          <div className="row"><span className="cmd">Open Walkthrough</span><span className="desc">Гайд для новичков</span></div>
          <div className="row"><span className="cmd">Show Logs</span><span className="desc">Отладка проблем</span></div>
          <div className="row"><span className="cmd">Logout</span><span className="desc">Выйти из аккаунта</span></div>
        </div>
        <div className="note" style={{ textAlign: "center", paddingTop: 6 }}>⌘⇧P → "Claude" в Trae / VS Code</div>
      </div>
    </div>
  );
};
WIDGET_EOF

echo "Widget 3 (Commands): OK"

# 5. Launch / refresh
echo ""
echo "Launching Übersicht..."
open -a "Übersicht"

echo ""
echo "=== Done! All 3 widgets installed ==="
echo "  - = minimize, x = hide, x on pill = delete"
echo "  Reinstall: bash ~/Desktop/install-claude-widgets.sh"
