# Styling and rendering

## Style sheets

`dss_load` reads a CSS-like sheet. Widgets from `daomaiui.theme.widgets`
(`dsh_*`) are painted by the sheet. `dui_all_sheets` returns the built-in
light or dark sheets.

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.theme.style_sheet import dss_clear, dss_load, dss_error_count, dss_style_from_sheet
from daomaiui.theme.widgets import dsh_button, dui_all_sheets

ui = Ui()
inp = UiInput()
dss_clear()
dss_load(dui_all_sheets(True))
dss_load("button.danger { background: #B42318; color: #FFFFFF; }")
print(dss_error_count())
dss_style_from_sheet(ui)

ui.begin_frame(inp)
dsh_button(ui, "Remove", "danger")
ui.end_frame()
```

## Effects and animation

`daomaiui.render.effects` has easing, transforms, opacity groups, shadows and
glow. `Ui.animate_bool` and `Ui.animate_value` move a value over time.

## Headless rendering

`dui_render` paints the draw list into a `UiFramebuffer`, without a window.

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.render.raster import UiFramebuffer, dui_render

ui = Ui()
inp = UiInput()
inp.screen_w = 200
inp.screen_h = 100
ui.begin_frame(inp)
ui.label("Hello")
ui.end_frame()

fb = UiFramebuffer()
fb.resize(200, 100)
dui_render(fb, ui.draw)
print(fb.pixel(0, 0))
```

`dui_fb_to_ppm(fb)` returns the picture as a PPM text for inspection.

Reference: [theme](api/theme.md), [render](api/render.md), [text](api/text.md).
