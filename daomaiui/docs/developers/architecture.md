# Architecture

```mermaid
flowchart LR
    B[Back end: platform] -- UiInput --> U[core: Ui]
    W[widgets, inputs, containers, dialogs, views] --> U
    T[theme] --> W
    U -- draw list --> R[render: raster]
    X[text] --> R
    R -- UiFramebuffer --> B
    U -- UiOutput --> B
    D[debug, opt-in] -. reads .-> U
```

- **Immediate mode.** The program calls widgets every frame. `Ui` keeps only interaction state, keyed by widget id.
- **One frame.** The back end fills a `UiInput`; `begin_frame` consumes it; widget calls lay out, handle input and append draw commands; `end_frame` finishes the list and sets `UiOutput` (repaint time, cursor, clipboard).
- **Back ends are separate.** The core has no `@extern`. `daomaiui/platform/win32.tg` is the Windows back end.
- **Debug is opt-in.** Nothing in the core imports `daomaiui.debug`; widgets record details only while `ui.inspect` is on.

Source ownership per file is in the [module map](../../MODULE_MAP.md).
