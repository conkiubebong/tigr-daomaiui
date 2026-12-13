# Dialogs and item views

## Dialogs

Open a dialog once, then call it every frame. It returns the code of the button
that closed it, and `0` while it is open or closed.

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.dialogs.message import ddl_message_open, ddl_question
from daomaiui.dialogs.constants import DDL_BTN_YES

ui = Ui()
inp = UiInput()
ui.begin_frame(inp)
if ui.button("Delete"):
    ddl_message_open(ui, "confirm")
if ddl_question(ui, "confirm", "Delete", "Delete the file?") == DDL_BTN_YES:
    print("deleted")
ui.end_frame()
```

Also available: input, progress, wizard, about, error log, notifications,
command palette, colour, font and file dialogs ([dialogs](api/dialogs.md)).

## Tables

A view keeps its own state in a `DvwView`; a table adds a `DvwHeader` with the
columns. Loop over the visible cells and fill each one.

```tigr
from daomaiui.core.context import Ui
from daomaiui.core.types import UiInput
from daomaiui.views.model import DvwView
from daomaiui.views.header import DvwHeader, dvw_header_add
from daomaiui.views.table import dvw_table_begin, dvw_table_next, dvw_table_end
from daomaiui.views.cells import dvw_cell_text, dvw_cell_number
from daomaiui.views.constants import DVW_CELL_TEXT, DVW_CELL_NUMBER

ui = Ui()
inp = UiInput()
view = DvwView()
header = DvwHeader()
dvw_header_add(header, "Name", 170, DVW_CELL_TEXT)
dvw_header_add(header, "Size", 90, DVW_CELL_NUMBER)
names: list[str] = ["a.txt", "b.txt"]
sizes: list[int] = [3, 12]

ui.begin_frame(inp)
dvw_table_begin(ui, view, header, "files", len(names), 300, 160, 0, "")
while dvw_table_next(ui, view):
    if view.col == 0:
        names[view.row] = dvw_cell_text(ui, view, names[view.row])
    else:
        dvw_cell_number(ui, view, str(sizes[view.row]) + " KB")
dvw_table_end(ui, view)
ui.end_frame()
```

Trees, lists, column views and property grids follow the same
begin / next / end pattern ([views](api/views.md)).
