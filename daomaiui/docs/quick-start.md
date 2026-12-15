# Quick start

## Install

Run from your project's directory:

```sh
daomai install tigr_daomaiui
```

## One frame without a window

`Ui` keeps layout, interaction state and the draw list. `UiInput` carries the
input events and the viewport size. Widgets are function calls between
`begin_frame` and `end_frame`.

```tigr
from daomaiui import Ui, UiInput, dcl_push_button

ui = Ui()
frame = UiInput()
frame.screen_w = 320
frame.screen_h = 240
ui.begin_frame(frame)
print(dcl_push_button(ui, "Save", 0, False))
ui.end_frame()
```

`daomai run app.tg` prints `0`: nothing activated the button. This works on any
supported host because no window is involved.

## A window (Windows)

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.platform.win32 import UiWindow
from daomaiui.render.raster import UiFramebuffer

win = UiWindow()
win.open("Counter", 320, 240)          # size in points
ui = Ui()
inp = UiInput()
fb = UiFramebuffer()
count = 0
while win.poll(inp, ui.out.repaint_after_ms):   # blocks while idle
    ui.begin_frame(inp)
    ui.label("Count: " + str(count))
    if ui.button("Add one"):
        count += 1
    ui.end_frame()
    inp.frame_done()
    win.apply(ui.out)                   # cursor, clipboard, input method
    win.render_and_present(fb, ui.draw)
win.close()
```

A window uses the native Windows API, so build it instead of using
`daomai run`:

```sh
daomai build app.tg --release -o app.exe
```

## Next

- [Widgets and inputs](widgets-and-inputs.md)
- [Layout and containers](layout.md)
