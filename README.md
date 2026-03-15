# Übersicht Widgets

macOS desktop widgets in Sequoia style. Drag, minimize, hide, delete, auto light/dark theme.

## Structure

```
ubersicht-widgets/
├── widgets/              # Widget source files
│   ├── claude-cheatsheet.jsx
│   ├── claude-trae.jsx
│   └── claude-commands.jsx
├── template/             # Template for new widgets
│   └── widget-template.jsx
├── install.sh            # Installer (all widgets)
└── deploy.sh             # Deploy single widget to desktop
```

## Create a new widget

```bash
# Copy template
cp template/widget-template.jsx widgets/my-widget.jsx

# Edit content — change WIDGET_NAME, WIDGET_POSITION, and sections
# Then deploy
./deploy.sh widgets/my-widget.jsx
```

## Deploy

```bash
# Deploy one widget
./deploy.sh widgets/my-widget.jsx

# Deploy all widgets
./install.sh

# Transfer to another Mac — copy install.sh and run:
bash install.sh
```

## Widget controls

| Action | How |
|---|---|
| Drag | Grab handle at top |
| Theme toggle | Click ☀/☽ button |
| Theme auto | Double-click ☀/☽ |
| Minimize | Click − |
| Hide (pill) | Click × |
| Restore | Click pill |
| Delete permanently | Click × on pill |
