# Layout and containers

Widgets stack from top to bottom. Containers change that. Every `..._begin`
needs its matching `..._end` in the same frame.

## Rows and springs

A spring takes a share of the room left in a row: one spring before the last
widgets aligns them to the right.

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.containers.row import dct_row_begin, dct_row_end
from daomaiui.containers.spring import dct_spring

ui = Ui()
inp = UiInput()
ui.begin_frame(inp)
dct_row_begin(ui, "actions", "")
ui.button("Help")
dct_spring(ui, 1)
ui.button("Cancel")
ui.button("OK")
dct_row_end(ui)
ui.end_frame()
```

A row measures its other widgets on the previous frame, so springs are empty on
the first frame and the row asks for one more.

## What else is there

| Need | Containers |
| --- | --- |
| Arrange | `column`, `grid`, `flow`, `form`, `align`, `stack` |
| Divide the window | `splitter`, `dock`, `drawer`, `nav_rail` |
| Group | `group_box`, `frame`, `tool_box`, `tabs`, `carousel` |
| Bars and menus | `menu_bar`, `menu`, `tool_bar`, `status_bar` |

Signatures are in [containers](api/containers.md) and [layout](api/layout.md).
`Ui` also has `begin_row`, `begin_column`, `begin_window` and `begin_scroll`
([core](api/core.md)).
