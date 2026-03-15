import { run } from "uebersicht";

export const refreshFrequency = 5000;

export const command = `defaults read -g AppleInterfaceStyle 2>/dev/null || echo Light`;

export const className = `
  top: 60px;
  right: 30px;
  width: 300px;
  font-family: -apple-system, "SF Pro Text", "Helvetica Neue", sans-serif;
  font-size: 13px;
  -webkit-font-smoothing: antialiased;
  z-index: 1;
  cursor: default;

  * { margin: 0; padding: 0; box-sizing: border-box; }

  .widget-wrap {
    background: rgba(255, 255, 255, 0.72);
    backdrop-filter: blur(40px) saturate(1.8);
    -webkit-backdrop-filter: blur(40px) saturate(1.8);
    border: 0.5px solid rgba(0, 0, 0, 0.12);
    border-radius: 16px;
    padding: 14px 16px;
    box-shadow: 0 0 0 0.5px rgba(0,0,0,0.06), 0 4px 16px rgba(0,0,0,0.08), 0 1px 3px rgba(0,0,0,0.06);
    color: #1d1d1f;
    transition: background 0.3s, color 0.3s, border-color 0.3s, box-shadow 0.3s;
  }
  .widget-wrap.dark {
    background: rgba(40, 40, 42, 0.72);
    border-color: rgba(255, 255, 255, 0.1);
    box-shadow: 0 0 0 0.5px rgba(255,255,255,0.05), 0 4px 16px rgba(0,0,0,0.3), 0 1px 3px rgba(0,0,0,0.2);
    color: #f5f5f7;
  }

  .drag-handle { width: 36px; height: 4px; background: rgba(0,0,0,0.15); border-radius: 2px; margin: 0 auto 10px; cursor: grab; transition: background 0.3s; }
  .dark .drag-handle { background: rgba(255,255,255,0.2); }

  .header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 12px; }
  .header.collapsed { margin-bottom: 0; }

  h1 { font-size: 13px; font-weight: 600; letter-spacing: 0.5px; color: inherit; opacity: 0.85; flex: 1; text-align: center; }

  .ctrl-btn {
    width: 22px; height: 22px; border-radius: 50%;
    border: 0.5px solid rgba(0,0,0,0.12); background: rgba(0,0,0,0.05);
    cursor: pointer; display: flex; align-items: center; justify-content: center;
    font-size: 12px; line-height: 1; transition: background 0.2s, border-color 0.2s;
    flex-shrink: 0; color: inherit; padding: 0; margin-left: 4px;
  }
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

  /* --- Hidden pill --- */
  .pill {
    display: inline-flex; align-items: center; gap: 6px;
    background: rgba(255,255,255,0.72);
    backdrop-filter: blur(40px) saturate(1.8);
    -webkit-backdrop-filter: blur(40px) saturate(1.8);
    border: 0.5px solid rgba(0,0,0,0.12);
    border-radius: 20px;
    padding: 6px 14px;
    box-shadow: 0 2px 8px rgba(0,0,0,0.08);
    cursor: pointer;
    font-size: 12px; font-weight: 500;
    color: #1d1d1f;
    transition: background 0.2s, box-shadow 0.2s;
  }
  .pill:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.12); }
  .pill.dark {
    background: rgba(40,40,42,0.72);
    border-color: rgba(255,255,255,0.1);
    color: #f5f5f7;
  }
  .pill.dark:hover { box-shadow: 0 4px 12px rgba(0,0,0,0.3); }
  .pill-icon { font-size: 14px; }

  .content { overflow: hidden; transition: max-height 0.3s ease, opacity 0.3s ease; }
  .content.open { max-height: 600px; opacity: 1; }
  .content.shut { max-height: 0; opacity: 0; }
`;

export const initialState = {
  x: 0, y: 0, dragging: false,
  themeOverride: null,
  minimized: false,
  hidden: false,
};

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
    e.preventDefault();
    dispatch({ type: "DRAG_START", cx: e.clientX, cy: e.clientY });
    const onMove = (ev) => dispatch({ type: "DRAG_MOVE", cx: ev.clientX, cy: ev.clientY });
    const onUp = () => { dispatch({ type: "DRAG_END" }); window.removeEventListener("mousemove", onMove); window.removeEventListener("mouseup", onUp); };
    window.addEventListener("mousemove", onMove);
    window.addEventListener("mouseup", onUp);
  };

  if (removed) return null;

  if (hidden) {
    return (
      <div style={{ ...style, display: "flex", alignItems: "center", gap: 4 }}>
        <div className={"pill" + (isDark ? " dark" : "")} onClick={() => dispatch({ type: "SHOW" })}>
          <span className="pill-icon">&#9776;</span>
          <span>Claude Code</span>
        </div>
        <button className={"ctrl-btn close" + (isDark ? "" : "")} onClick={doRemove} title="Удалить виджет" style={{ width: 18, height: 18, fontSize: 10, borderRadius: "50%", border: "0.5px solid rgba(0,0,0,0.12)", background: "rgba(0,0,0,0.05)", cursor: "pointer", display: "flex", alignItems: "center", justifyContent: "center", color: "inherit" }}>{"\u00D7"}</button>
      </div>
    );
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
        <div className="section">
          <h2>Клавиши</h2>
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

        <div className="section">
          <h2>Команды</h2>
          <div className="row"><span className="desc">Справка</span><span className="key">/help</span></div>
          <div className="row"><span className="desc">Сжать контекст</span><span className="key">/compact</span></div>
          <div className="row"><span className="desc">Новая сессия</span><span className="key">/clear</span></div>
          <div className="row"><span className="desc">Память</span><span className="key">/memory</span></div>
          <div className="row"><span className="desc">Настройки</span><span className="key">/config</span></div>
          <div className="row"><span className="desc">Ревью кода</span><span className="key">/simplify</span></div>
          <div className="row"><span className="desc">Массовые правки</span><span className="key">/batch</span></div>
        </div>

        <div className="section">
          <h2>Терминал</h2>
          <div className="row"><span className="desc">Claude Code</span><span className="key">c</span></div>
          <div className="row"><span className="desc">Git status</span><span className="key">gs</span></div>
          <div className="row"><span className="desc">Git diff</span><span className="key">gd</span></div>
          <div className="row"><span className="desc">Git log</span><span className="key">gl</span></div>
        </div>

        <div className="section">
          <h2>Полезное</h2>
          <div className="row"><span className="desc">Запомни</span><span className="key">"запомни..."</span></div>
          <div className="row"><span className="desc">MCP сервер</span><span className="key">claude mcp add</span></div>
          <div className="row"><span className="desc">Субагенты</span><span className="key">/agents</span></div>
          <div className="row"><span className="desc">Хуки</span><span className="key">/hooks</span></div>
        </div>
      </div>
    </div>
  );
};
