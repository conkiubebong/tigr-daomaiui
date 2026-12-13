# `daomaiui.views` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.views.cells`

- `dvw_cell_text(ui: Ui, v: DvwView, s: str) -> str` — A text cell (left-aligned unless the column says otherwise), cut with "..." to fit. An editable cell returns the new text on the frame its in-place edit is committed, else `s`.
- `dvw_cell_number(ui: Ui, v: DvwView, s: str) -> str` — A number cell: the caller's formatted text, right-aligned. Editing works as for `dvw_cell_text` (the caller parses what comes back).
- `dvw_cell_check(ui: Ui, v: DvwView, on: bool) -> bool` — A check box cell; a click on the box or Space on the current cell toggles it. Returns the new value. [ONO-0477] Under a sheet: part `<type>::check` (`:checked`, `:hover` of its row, `:disabled`; `width` is its size, `color` the mark).
- `dvw_cell_progress(ui: Ui, v: DvwView, permille: int)` — A progress bar (0..1000) with its percentage.
- `dvw_cell_icon(ui: Ui, v: DvwView, text: str, color: int, image: int)` — An icon-mode item: a rounded square of `color` (or image `image` of the application's UiImages when > 0) over its label, cut to fit.

## `daomaiui.views.columns`

- `dvw_columns_select(cv: DvwColumns, level: int, item: int)` — Select `item` in column `level` from code, as a click there would: the selection of the deeper columns is dropped, column `level + 1` shows the children of `item`, and the item is scrolled into view by the next `dvw_columns_count` of that column. `level` may be at most `len(cv.path)` (the column right of the last selected item); other values, or a negative item, are ignored. Call it before `dvw_columns_begin` (at start, to show the second column) or after `dvw_columns_end`; `cv.changed` reports only the user's changes.
- `dvw_columns_set_path(cv: DvwColumns, path: list[int])` — Select a whole path from code: `path[L]` in column L (an empty list clears the selection; the path ends at its first negative entry). The deepest column is scrolled to its item; an entry beyond the items its column has is dropped, with what follows it, by `dvw_columns_count`.
- `dvw_columns_begin(ui: Ui, cv: DvwColumns, label: str, w_pt: int, h_pt: int, col_w_pt: int, row_h_pt: int, cls: str)` — Start a column view, columns `col_w_pt` wide. Then `while dvw_columns_level(ui, cv):` gives one column per level.
- `dvw_columns_level(ui: Ui, cv: DvwColumns) -> bool` — Next column: `cv.level` (0 .. len(cv.path)); its parent items are `cv.path[0 .. level - 1]`. Answer with `dvw_columns_count`.
- `dvw_columns_count(ui: Ui, cv: DvwColumns, n: int)` — How many items column `cv.level` has; then `dvw_columns_next`.
- `dvw_columns_next(ui: Ui, cv: DvwColumns) -> bool` — Next visible item of the column: `cv.item`, its rectangle in `cv.cell_x/y/w/h`. Answer with `dvw_columns_item`.
- `dvw_columns_item(ui: Ui, cv: DvwColumns, text: str, has_children: bool)` — Draw the next item in the active column and indicate whether it has children.
- `dvw_columns_end(ui: Ui, cv: DvwColumns)` — Finish the columns view and restore any active item clip.

## `daomaiui.views.edit_done_row`

- `dvw_edit_done_row(v: DvwView) -> int` — View row (table, list) or key (tree) of the edit committed this frame.

## `daomaiui.views.header`

- `dvw_header_add(h: DvwHeader, title: str, width_pt: int, kind: int) -> int` — Add a column; returns its logical index. Numbers are right-aligned, check boxes centred, everything else left-aligned.
- `dvw_header_count(h: DvwHeader) -> int` — Return the number of columns in the header.
- `dvw_header_set_width(h: DvwHeader, col: int, width_pt: int)` — Set the requested width of a column in logical points.
- `dvw_header_set_min_width(h: DvwHeader, col: int, min_pt: int)` — Set the minimum width of a column in logical points.
- `dvw_header_set_hidden(h: DvwHeader, col: int, hidden: bool)` — Set whether a column is hidden.
- `dvw_header_set_align(h: DvwHeader, col: int, align: int)` — Set the alignment of a column.
- `dvw_header_set_editable(h: DvwHeader, col: int, editable: bool)` — Set whether a column is editable.
- `dvw_header_set_sort(h: DvwHeader, col: int, direction: int)` — Show the sort indicator on `col` (-1 / DVW_SORT_NONE: none). Does not set `sort_changed` (that reports the user's clicks).
- `dvw_header_visual(h: DvwHeader, col: int) -> int` — Visual position of logical column `col` (hidden columns included).
- `dvw_header_move(h: DvwHeader, src: int, dst: int)` — Move the column at visual position `src` so that it ends at visual position `dst` (both over all columns, hidden ones included).
- `dvw_header_layout(ui: Ui, h: DvwHeader, view_w: int)` — Pixel layout of the visible columns for a view `view_w` pixels wide: `h.vis` (logical index per visual slot), `h.vx` (left edge from the start of the content), `h.vw` (width), `h.total_w`.
- `dvw_header(ui: Ui, h: DvwHeader, label: str, cls: str) -> bool` — A header on its own, as wide as the layout allows: resize, fit, reorder and sort as in a view. Returns `h.sort_changed`. Lay out the columns under it with `h.vis / vx / vw` (pixels from its left edge).

## `daomaiui.views.list`

- `dvw_list_sections(v: DvwView, starts: list[int])` — Sections of the list: the item index where each one starts, ascending (empty: no sections). Cheap to call every frame.
- `dvw_list_begin(ui: Ui, v: DvwView, label: str, count: int, w_pt: int, h_pt: int, row_h_pt: int, cls: str)` — Start a list of `count` items (`v.icon_mode`: a grid of icons through `ui.grid_begin`). Then `while dvw_list_next(ui, v):`.
- `dvw_list_next(ui: Ui, v: DvwView) -> bool` — Next visible entry: an item (`v.item`, the cell rectangle) or, with `v.is_section`, a section header (`v.section`; the last entry of a frame may be the sticky header, `v.is_sticky`).
- `dvw_list_section(ui: Ui, v: DvwView, title: str)` — Paint a section header (inside `dvw_list_next` when `v.is_section`).
- `dvw_list_end(ui: Ui, v: DvwView)` — Finish the list or icon layout for the frame.

## `daomaiui.views.model`

- `dvw_text_starts(text: str, prefix: str) -> bool` — `text` starts with `prefix`, ignoring case (type-ahead).
- `dvw_text_contains(text: str, part: str) -> bool` — `part` occurs in `text`, ignoring case (filters).

## `daomaiui.views.order`

- `dvw_order_reset(o: DvwOrder, count: int)` — Model order, nothing filtered out.
- `dvw_order_set_count(o: DvwOrder, count: int)` — The model grew or shrank: new items are appended (shown, unsorted: sort again if wanted), items at or past `count` are dropped.
- `dvw_order_count(o: DvwOrder) -> int` — Number of items shown.
- `dvw_order_model(o: DvwOrder, shown: int) -> int` — Model index of shown position `shown`.
- `dvw_order_shown(o: DvwOrder, model: int) -> int` — Shown position of model index `model`, -1 if filtered out.
- `dvw_order_unsort(o: DvwOrder)` — Back to model order (the filter stays).
- `dvw_order_sort_int(o: DvwOrder, keys: list[int], descending: bool)` — Stable sort by `keys[model]` (one int per model item).
- `dvw_order_sort_str(o: DvwOrder, keys: list[str], descending: bool, ignore_case: bool)` — Stable sort by `keys[model]` (code-point order; `ignore_case` folds letters first).
- `dvw_order_filter(o: DvwOrder, keep: list[int])` — Show only the model items with `keep[model] != 0` (sorted order kept).
- `dvw_order_filter_begin(o: DvwOrder)` — Filter by asking: `while dvw_order_filter_next(o): dvw_order_filter_keep(o, matches(o.item))`.
- `dvw_order_filter_next(o: DvwOrder) -> bool` — Advance to the next item for a filtering decision and apply results at the end.
- `dvw_order_filter_keep(o: DvwOrder, keep: bool)` — Record whether to keep the current filtering item.
- `dvw_order_sort_begin(o: DvwOrder, descending: bool)` — Sort with the caller's comparison (stable merge sort): `while dvw_order_sort_next(o): dvw_order_sort_answer(o, cmp(o.cmp_a, o.cmp_b))`, where cmp < 0 means model item `cmp_a` goes first, > 0 `cmp_b`, 0 keeps them in their present order.
- `dvw_order_sort_next(o: DvwOrder) -> bool` — Advance the incremental sort to its next comparison.
- `dvw_order_sort_answer(o: DvwOrder, cmp: int)` — The comparison of `o.cmp_a` with `o.cmp_b` (negative, 0, positive).

## `daomaiui.views.property_grid`

- `dvw_property_grid_begin(ui: Ui, v: DvwView, hdr: DvwHeader, label: str, w_pt: int, h_pt: int, cls: str)` — A two-column tree of names and editors. `hdr` has two columns (name, value); groups are nodes with children. Then the `dvw_tree_ask` loop, then `while dvw_property_grid_next(ui, v):` with `dvw_cell_text` for column 0 and a `dvw_prop_*` editor for column 1. A click on a value (or F2, or typing) edits text, numbers and colours in place.
- `dvw_property_grid_next(ui: Ui, v: DvwView) -> bool` — Advance to the next property-grid item and return whether one remains.
- `dvw_property_grid_end(ui: Ui, v: DvwView)` — Close the property-grid view.
- `dvw_color_text(c: int) -> str` — `#RRGGBB` (opaque) or `#AARRGGBB`.
- `dvw_parse_color(s: str, fallback: int) -> int` — `#RGB`, `#RRGGBB` or `#AARRGGBB` (the `#` optional, either case).
- `dvw_prop_text(ui: Ui, v: DvwView, s: str) -> str` — A text property; returns the new text when an edit is committed.
- `dvw_prop_int(ui: Ui, v: DvwView, n: int) -> int` — A whole-number property, edited as text; text that is not a number is ignored (the value stays).
- `dvw_prop_bool(ui: Ui, v: DvwView, on: bool) -> bool` — A yes / no property: a check box (click or Space).
- `dvw_prop_choice(ui: Ui, v: DvwView, current: int, items: list[str]) -> int` — One of `items`: the toolkit's combo box over the cell.
- `dvw_prop_color(ui: Ui, v: DvwView, c: int) -> int` — A colour property: a swatch and its hex text, edited as text.

## `daomaiui.views.seek`

- `dvw_seek(v: DvwView) -> bool` — Type-ahead: True while the view wants the text of row `v.seek_row` (a tree: node `v.seek_key`) to compare with what was typed; answer with `dvw_seek_text`. Only on the frames the user typed; each row is asked at most once, starting at the current row.
- `dvw_seek_text(v: DvwView, text: str)` — The text of `v.seek_row`; when it starts with what was typed (case ignored) that row becomes current and selected, and the search ends.

## `daomaiui.views.selection`

- `dvw_is_selected(v: DvwView, row: int, col: int) -> bool` — Whether view row `row`, logical column `col` is selected (a tree or a list: the row; `col` is ignored).
- `dvw_row_is_selected(v: DvwView, row: int) -> bool` — Whether any cell of view row `row` is selected.
- `dvw_selected_rows(v: DvwView) -> list[int]` — View rows with a selected cell, ascending (cost: rows x selection steps; call it when the selection changed, not every frame).
- `dvw_clear_selection(v: DvwView)` — Clear the selection and mark it changed.
- `dvw_select_all(v: DvwView)` — Select all available items when extended selection is enabled.
- `dvw_set_current(v: DvwView, row: int, col: int)` — Make view row `row` (and logical column `col`) the current item and select it alone; it is scrolled into view on the next layout.

## `daomaiui.views.sheet`

- `dvw_sheet(dark: bool = False) -> str` — A complete, light style sheet for the views of this module: `table`, `tree`, `list`, `property-grid`, `column-view`, their parts (`::header`, `::header-cell`, `::row`, `::cell`, `::branch`, `list::item`, `list::section`, `column-view::column`, `column-view::item`) and their states. Load it with `dss_load(dvw_sheet())`. The colours are variables (`--dvw-*`), so an application can load its own `:root` after it. `dark`: the same rules in dark colours.
- `dvw_sheet_dark() -> str` — The same sheet in dark colours: `dvw_sheet(True)` (kept for older callers).

## `daomaiui.views.table`

- `dvw_table_begin(ui: Ui, v: DvwView, hdr: DvwHeader, label: str, rows: int, w_pt: int, h_pt: int, row_h_pt: int, cls: str)` — Start a table of `rows` rows with the columns of `hdr`, `w_pt` x `h_pt` points (0: the width left / to the bottom of the surface), rows `row_h_pt` high (0: from the font). Handles the frame's input and the header; then `while dvw_table_next(ui, v):` yields the visible cells.
- `dvw_table_next(ui: Ui, v: DvwView) -> bool` — Next visible cell: `v.row` (view row), `v.col` (logical column), the rectangle `v.cell_x/y/w/h`, `v.cell_sel`, `v.cell_cur`. False when all are done.
- `dvw_table_end(ui: Ui, v: DvwView)` — Close the active table view.

## `daomaiui.views.tree`

- `dvw_tree_ask(v: DvwView) -> bool` — True while the tree wants the children of node `v.ask_key` (`DVW_ROOT` for the top level): give each with `dvw_tree_child`, in order. A node is asked once, when it is first opened (and again only after `dvw_tree_reset`). Call after `dvw_tree_begin`, until False.
- `dvw_tree_child(v: DvwView, key: int, has_children: bool)` — One child of `v.ask_key` (inside the `dvw_tree_ask` loop). `key` is the application's id of the node; `has_children` shows the expand arrow (a node that turns out to have none loses it when opened).
- `dvw_tree_reset(v: DvwView)` — Forget every node (the application changed its tree). The top level and the nodes that were open are asked for again by the next `dvw_tree_ask` loop; open, selected, current and checked nodes keep their state by key.
- `dvw_tree_find(v: DvwView, key: int) -> int` — Internal index of the node with `key`, -1 if not known (linear).
- `dvw_tree_expand(v: DvwView, key: int, is_open: bool)` — Open or close the node with `key` from code. [ONO-0479] A key the tree does not know yet (its parent was not asked for) is remembered as a pending expansion: the node opens when `dvw_tree_child` gives it, and its children are asked for in the same `dvw_tree_ask` loop. So a branch several levels deep opens in the first frame when its keys are expanded before the loop (at start: right after creating the view), as far as the data source answers in that loop. Closing a pending key forgets it.
- `dvw_tree_expand_keys(v: DvwView, keys: list[int])` — [ONO-0479] `dvw_tree_expand(v, key, True)` for each key, known or pending (a path from the top: `[1, 13]` opens node 1 and its child 13).
- `dvw_tree_pending(v: DvwView, key: int) -> bool` — [ONO-0479] True when `key` is not known yet and waits to be opened.
- `dvw_tree_is_open(v: DvwView, key: int) -> bool` — Return whether the node with this key is open.
- `dvw_tree_check(v: DvwView, key: int) -> int` — Check state of the node with `key`: 0 off, 1 partial, 2 on.
- `dvw_tree_set_check(v: DvwView, key: int, state: int)` — Set a node's check state (0 / 2); its branch and parents follow.
- `dvw_tree_is_selected(v: DvwView, key: int) -> bool` — Return whether the node with this key is selected.
- `dvw_tree_selected_keys(v: DvwView) -> list[int]` — Return the keys of selected nodes.
- `dvw_tree_current_key(v: DvwView) -> int` — Key of the current node, DVW_ROOT when there is none.
- `dvw_tree_visible_count(v: DvwView) -> int` — Return how many nodes are visible in the tree.
- `dvw_tree_begin(ui: Ui, v: DvwView, hdr: DvwHeader, label: str, w_pt: int, h_pt: int, row_h_pt: int, cls: str)` — Start a tree; logical column 0 of `hdr` holds the tree (a tree with no other columns: one column, `hdr.visible = False`). Then the `dvw_tree_ask` loop, then `while dvw_tree_next(ui, v):`.
- `dvw_tree_next(ui: Ui, v: DvwView) -> bool` — Next visible cell of the tree: `v.key` (the node), `v.depth`, `v.row` (visible row), `v.col`. The first column's rectangle starts after the indentation, arrow and check box.
- `dvw_tree_end(ui: Ui, v: DvwView)` — Close the active tree view.
