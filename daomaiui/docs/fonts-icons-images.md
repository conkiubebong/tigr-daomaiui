# Fonts, icons and images

## Font families

Fonts are organized into named **families** (`Proportional`, `Monospace`,
`Icon`, plus custom names), each an ordered fallback chain. When text is
measured or drawn through a family handle, every code point uses the first face
in the chain that has a glyph for it, so one run can mix several scripts and
icons.

```tigr
from daomaiui.text.font_registry import dui_font_family, dui_font_family_add_file
from daomaiui.kit.icon_font import dui_icon_font_load

res = "modules/tigr-daomaiui/daomaiui/resources/"
prop = dui_font_family("Proportional")
dui_font_family_add_file(prop, res + "fonts/be-vietnam-pro-regular.ttf")
dui_icon_font_load(res + "lucide.ttf")
```

Only the Lucide icon font (`resources/lucide.ttf`, ISC) is bundled. The text
fonts are **drop-in slots**: you add the files yourself, and a missing file is
skipped (the call returns `0`). See the
[font slots](../resources/fonts/README.md). Large CJK fonts belong in a
separate font module that registers its bytes with
`dui_font_family_add_bytes`.

## Icons

After `dui_icon_font_load`, draw an icon by its Lucide name with
`dui_icon_name(ui, "crown", cx, cy, 20, color)`, or pass a `DUI_LIC_*` or
`DK_ICON_*` id where a widget takes an icon.

## PNG images

This needs the `tigr-image` package (`daomai install tigr-image`).

```tigr
import fs
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.render.images import UiImages
from daomaiui.render.images_png import dui_image_load_png

ui = Ui()
inp = UiInput()
images = UiImages()
logo = 0
if fs.exists("logo.png"):
    logo = dui_image_load_png(images, "logo.png")   # id >= 1, or 0 if it cannot be decoded

ui.begin_frame(inp)
if logo != 0:
    ui.paint_image(logo, 0, 0, 64 * 256, 64 * 256, 0, 0xFFFFFFFF, 1)
ui.end_frame()
```

`dui_image_load_png` stops the program when the file cannot be opened, so check
that it exists first.

Draw lists with images need `dui_render_images`, or
`UiWindow.render_images_and_present` in a window.
