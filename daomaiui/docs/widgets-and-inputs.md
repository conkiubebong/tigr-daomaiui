# Widgets and inputs

A widget call returns the new value or what happened this frame. Your program
owns the values: pass the current one in and store what comes back.

## Core widgets

The `Ui` object has the basics as methods.

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput

ui = Ui()
inp = UiInput()
agree = False
volume = 40
name = ""

ui.begin_frame(inp)
ui.label("Settings")
agree = ui.checkbox("I agree", agree)
volume = ui.slider("Volume", volume, 0, 100)
name = ui.text_edit("name", name)
if ui.button("Save"):
    print("saved")
ui.end_frame()
```

## Widget ids

A widget is identified by its label. Two widgets with the same label in the
same scope clash. Give each a scope with `push_id_str` or `push_id_int`
(close it with `pop_id`), for example inside a loop.

## Richer controls

`daomaiui.widgets` adds push buttons with options, ranges, ratings, gauges,
pagination, breadcrumbs and others. `dcl_push_button` returns result bits:

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.widgets.push_button import dcl_push_button
from daomaiui.widgets.constants import DCL_BTN_PRIMARY, DCL_R_CLICK

ui = Ui()
inp = UiInput()
ui.begin_frame(inp)
if (dcl_push_button(ui, "Publish", DCL_BTN_PRIMARY, False) & DCL_R_CLICK) != 0:
    print("publish")
ui.end_frame()
```

## Text and number inputs

`daomaiui.inputs` takes an options object that you create once and keep. It
also carries results such as `changed` and `submitted`.

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.inputs.line_edit import DinLineOpts, din_line_edit
from daomaiui.inputs.spin import DinSpinOpts, din_spin_int

ui = Ui()
inp = UiInput()
email_opts = DinLineOpts()
email_opts.placeholder = "you@example.com"
email_opts.clear_button = True
width_opts = DinSpinOpts()
width_opts.lo = 0
width_opts.hi = 100
width_opts.suffix = " px"
email = ""
width = 10

ui.begin_frame(inp)
email = din_line_edit(ui, "email", email, email_opts)
if email_opts.submitted:
    print("enter pressed")
width = din_spin_int(ui, "Width", width, width_opts)
ui.end_frame()
```

The full list is in the API reference: [widgets](api/widgets.md),
[inputs](api/inputs.md), [core](api/core.md), [kit](api/kit.md).
