# `daomaiui.containers` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.containers.align`

- `dct_align_begin(ui: Ui, label: str, align: int, w_pt: int, h_pt: int, cls: str)` — Place a block (laid out vertically) inside a box `w_pt` x `h_pt` (width `DCT_FILL` / 0: the width left; height 0: the block's own height, `DCT_FILL`: the room below) by `align` (`DCT_ALIGN_*`). The box is what the layout reserves. Sizing: the box is exact; the block's position uses its size measured last frame (first frame: top-left).
- `dct_align_end(ui: Ui)` — Close the active align scope.

## `daomaiui.containers.carousel`

- `dct_carousel_begin(ui: Ui, label: str, count: int, current: int, w_pt: int, h_pt: int, cls: str) -> int` — Pages side by side, one in view: drag (or swipe) sideways to go to the next / previous one (it snaps to a page when released: past a quarter of the width it moves on), click the arrows at the sides or a dot at the bottom, or Left / Right with the focus on it. Then for each index: `if dct_carousel_page(ui, i): ... dct_carousel_page_end(ui)`, and `dct_carousel_end(ui)`. Returns the current page (pass it back next frame). Only the pages in view are submitted. Sizing: exact.
- `dct_carousel_page(ui: Ui, index: int) -> bool` — Render the indexed carousel page when it intersects the viewport and open its layout scope if it is visible.
- `dct_carousel_page_end(ui: Ui)` — Close the active carousel page scope.
- `dct_carousel_end(ui: Ui)` — Close the active carousel scope.

## `daomaiui.containers.column`

- `dct_column_begin(ui: Ui, label: str, h_pt: int, cls: str)` — A column `h_pt` high (`DCT_FILL` / 0: the room below) whose `dct_spring` calls share the height left (bottom alignment, centring). It is a region: `DCT_FILL` heights inside end at its bottom.
- `dct_column_end(ui: Ui)` — Close the active column scope.

## `daomaiui.containers.dock`

- `dct_dock_area_begin(ui: Ui, label: str, cls: str, w_pt: int = 0, h_pt: int = 0)` — An area with docked panels round a centre, from the layout cursor to the bottom of the region, as wide as the layout; or `w_pt` x `h_pt` points ([ONO-0479]; each 0 / `DCT_FILL`: the width left, the room below). Inside: any number of `dct_dock_begin` (each takes a slice of what is left, on its side, in call order), then `dct_dock_center_begin` / `_end` for the rest, then `dct_dock_area_end`. Sizing: exact (every slice is known from the arguments and the stored sizes).
- `dct_dock_area_end(ui: Ui)` — Close the active dock area scope.
- `dct_dock_begin(ui: Ui, label: str, title: str, side: int, size_pt: int, cls: str) -> bool` — A docked panel on `side` (DCT_SIDE_LEFT / _RIGHT / _TOP / _BOTTOM) of the dock area, `size_pt` wide (or high) at first, with a title bar, a resize handle on its inner edge (drag; or focus it and use the arrow keys) and a button that collapses it to a strip along the edge (the title, written downwards on a side strip; a click or Enter on the strip opens it again). True when the panel is open: submit its content (a clipped region; `DCT_FILL` heights reach its bottom) and call `dct_dock_end`. Floating / re-docking is not offered.
- `dct_dock_end(ui: Ui)` — Close the active dock scope.
- `dct_dock_center_begin(ui: Ui)` — The room the docks left: a clipped region; close with `dct_dock_center_end`.
- `dct_dock_center_end(ui: Ui)` — Close the active dock center scope.
- `dct_dock_collapsed(ui: Ui, label: str) -> bool` — Return whether the dock is collapsed.
- `dct_dock_set_collapsed(ui: Ui, label: str, collapsed: bool)` — Set the stored collapsed state for the named dock.
- `dct_dock_size(ui: Ui, label: str, default_pt: int) -> int` — The panel's width (height) in pixels, as last set.

## `daomaiui.containers.drawer`

- `dct_drawer_open(ui: Ui, label: str)` — Open drawer `label` (submitted with `dct_drawer_begin`).
- `dct_drawer_close(ui: Ui, label: str)` — Close the named drawer and request a repaint when its state changes.
- `dct_drawer_is_open(ui: Ui, label: str) -> bool` — Return whether the named drawer is open.
- `dct_drawer_begin(ui: Ui, label: str, side: int, size_pt: int, cls: str) -> bool` — A drawer: a panel `size_pt` wide (high for top / bottom) that slides in over the content from `side` while open, above a scrim that takes the pointer. Escape (when nothing above it takes it), or a press on the scrim, closes it; so does `dct_drawer_close`. True while it is shown (open or sliding out): submit its content and call `dct_drawer_end`. Submit it at the top level (it lies on its own layer, above windows and below modals and popups). Sizing: exact.
- `dct_drawer_end(ui: Ui)` — Close the active drawer scope.

## `daomaiui.containers.flow`

- `dct_flow_begin(ui: Ui, label: str, cls: str)` — A flow: widgets go left to right and wrap to a new line when the next one does not fit (`ui.begin_row_wrapped`). Plain widgets wrap exactly in the first frame; an item made of several widgets goes between `dct_flow_item_begin` / `_end` and wraps by its width measured last frame.
- `dct_flow_end(ui: Ui)` — Close the active flow scope.
- `dct_flow_item_begin(ui: Ui, key: str)` — A composite item of a flow (a column of widgets); `key` identifies it for its remembered width.
- `dct_flow_item_end(ui: Ui)` — Close the active flow item scope.

## `daomaiui.containers.form`

- `dct_form_begin(ui: Ui, label: str, wrap_below_pt: int, cls: str)` — A two-column form: labels on the left, aligned to the widest label, fields on the right taking the rest of the width. When the width left is under `wrap_below_pt`, each label goes above its field instead. dct_form_begin(ui, "acct", 360, "") dct_form_row(ui, "Name", True) # True: required mark name = ui.text_edit("##name", name) dct_form_row_end(ui, "As on your ID card", err) # help, error ("" = none) dct_form_end(ui) Sizing: the label column is as wide as the widest label measured last frame (in the first frame each row uses the widest label so far); the field column is exact. A changed label width asks for one more frame.
- `dct_form_row(ui: Ui, text: str, required: bool)` — Start a row: paint its label (with a red " *" when `required`) and open the field column, laid out vertically. Close with `dct_form_row_end`.
- `dct_form_row_end(ui: Ui, help: str, error: str)` — Close a row; `help` (muted) and `error` (in the danger colour) are wrapped under the field when not empty.
- `dct_form_end(ui: Ui)` — Close the active form scope.
- `dct_form_label_width(ui: Ui, label: str) -> int` — The label column width of form `label` (last frame's measurement).

## `daomaiui.containers.frame`

- `dct_frame_begin(ui: Ui, label: str, shape: int, look: int, cls: str, w_pt: int = 0)` — A frame around content laid out inside it with 8 pt of padding, as wide as the layout or `w_pt` points ([ONO-0479]; 0 / `DCT_FILL`: the width left): `DCT_FRAME_BOX` (an outline), `DCT_FRAME_PANEL` (panel fill and outline) or `DCT_FRAME_STYLED` (rounded panel fill); `look` `DCT_LOOK_PLAIN`, `_RAISED` (a soft shadow and a lighter top edge) or `_SUNKEN` (the field colour and an inner shade at the top), in the flat style of the library. Sizing: a box is exact in the first frame (drawn after the content); a filled frame paints its fill first, so it uses the content height of last frame (one more frame on a change).
- `dct_frame_end(ui: Ui)` — Close the active frame scope.

## `daomaiui.containers.grid`

- `dct_grid_begin(ui: Ui, label: str, cols: list[int], rows: list[int], gap_pt: int, w_pt: int, h_pt: int, cls: str)` — A grid of `len(cols)` columns and `len(rows)` rows. A track is fixed (> 0, points), sized to its content (`DCT_TRACK_CONTENT`), or a stretch track (`dct_track_stretch(weight)`) sharing what is left. `gap_pt` between tracks. Width `w_pt` (`DCT_FILL` / 0: the width left); height `h_pt` (0: the sum of the rows; `DCT_FILL`: the room below, which the stretch rows share). Put content in cells: dct_grid_begin(ui, "g", cols, rows, 6, DCT_FILL, 0, "") dct_grid_cell(ui, 0, 0, 1, 2, DCT_ALIGN_FILL) # row, col, row span, col span ui.label("Spans two columns") dct_grid_cell_end(ui) dct_grid_end(ui) Sizing: fixed and stretch tracks are exact in the first frame. A content track is as large as the largest content of a one-track cell in it, measured last frame; a cell spanning several tracks that needs more gives the excess to the last content track of its span. Alignment of a cell's content also uses last frame's content size. A change asks for one more frame.
- `dct_grid_cell(ui: Ui, row: int, col: int, row_span: int, col_span: int, align: int)` — Open the cell at (row, col) spanning `row_span` x `col_span` tracks; its content is laid out vertically, clipped to the cell and placed by `align` (`DCT_ALIGN_*`, horizontal + vertical). Ids inside are scoped by the cell. Close with `dct_grid_cell_end`.
- `dct_grid_cell_end(ui: Ui)` — Close the active grid cell scope.
- `dct_grid_end(ui: Ui)` — Close the grid: it occupies its whole size in the layout. `ui.last` is the grid's rectangle.
- `dct_grid_track(ui: Ui, label: str, is_row: bool, i: int) -> int` — Size in pixels of column (or row) `i` of grid `label` as laid out last frame's measurement (content tracks) - for tests and for painting lines between tracks.

## `daomaiui.containers.group_box`

- `dct_group_box_begin(ui: Ui, label: str, title: str, checkable: bool, checked: bool, flat: bool, cls: str, w_pt: int = 0) -> bool` — A titled group as wide as the layout, or `w_pt` points wide ([ONO-0479]; 0 / `DCT_FILL`: the width left). `checkable`: a check box before the title turns the content on and off (it is disabled while unchecked); returns the new check state (True when not checkable). `flat`: only the title and a line under it, no box. Content is laid out vertically inside; close with `dct_group_box_end`. Sizing: exact in the first frame (the outline is painted after the content).
- `dct_group_box_end(ui: Ui)` — Close the active group box scope.

## `daomaiui.containers.lines`

- `dct_hline(ui: Ui, cls: str)` — A horizontal line across the width left (QFrame::HLine).
- `dct_vline(ui: Ui, h_pt: int, cls: str)` — A vertical line `h_pt` high (0: one row) in a row (QFrame::VLine).

## `daomaiui.containers.menu_bar`

- `dct_menu_bar_begin(ui: Ui, label: str, cls: str)` — A menu bar as wide as the layout: call `dct_menu_begin` for each menu, then `dct_menu_bar_end`. dct_menu_bar_begin(ui, "main", "") if dct_menu_begin(ui, "&File"): if dct_menu_item(ui, "&Open...", "Ctrl+O", DK_ICON_NONE, True): ... dct_menu_separator(ui) if dct_submenu_begin(ui, "&Recent", DK_ICON_NONE, True): if dct_menu_item(ui, "a.tg", "", DK_ICON_NONE, True): ... dct_submenu_end(ui) dct_menu_end(ui) dct_menu_bar_end(ui) A click on a title opens its menu; while one is open, hovering another title opens that one. Alt + the underlined letter ("&File") opens a menu from anywhere. In an open menu: Up / Down / Home / End move, Right opens a sub-menu (or the next menu), Left closes one (or goes to the previous menu), Enter / Space choose, Escape closes one level, a letter chooses the item it underlines or else jumps to the item whose text starts with the letters typed (type-ahead). Pointing at an item with a sub-menu opens it after 250 ms (a click opens it at once). A press outside the bar and its menus closes them all; so does choosing an item. While a menu is open it takes the keyboard (the focus is given back on close). Sizing: the bar is exact; a menu panel is as wide as its widest item last frame (its background is painted after the items, at the exact size of this frame).
- `dct_menu_bar_end(ui: Ui)` — Close the active menu bar scope.
- `dct_menu_bar_is_open(ui: Ui, label: str) -> bool` — Whether a menu of bar `label` is open.

## `daomaiui.containers.menu`

- `dct_menu_begin(ui: Ui, title: str) -> bool` — A menu title in the bar; True while its menu is open: then submit its items and call `dct_menu_end` (only then).
- `dct_menu_end(ui: Ui)` — Close the active menu scope.
- `dct_menu_item(ui: Ui, label: str, shortcut: str, icon: int, enabled: bool) -> bool` — A command: True on the frame it is chosen (the menus then close). `label` may mark its mnemonic with '&'; `shortcut` is only shown, right aligned ("Ctrl+S"; the application handles the key itself); `icon` a `DK_ICON_*` (DK_ICON_NONE: none).
- `dct_menu_check(ui: Ui, label: str, shortcut: str, checked: bool, enabled: bool) -> bool` — A check item: returns the new state (flipped on the frame it is chosen): `wrap = dct_menu_check(ui, "&Word wrap", "", wrap, True)`.
- `dct_menu_radio(ui: Ui, label: str, selected: bool, enabled: bool) -> bool` — A radio item (one of a group the caller keeps): True on the frame it is chosen.
- `dct_menu_separator(ui: Ui)` — Insert a separator in the active menu.
- `dct_submenu_begin(ui: Ui, label: str, icon: int, enabled: bool) -> bool` — An item that opens a sub-menu beside the panel; True while it is open: then submit its items and call `dct_submenu_end` (only then).
- `dct_submenu_end(ui: Ui)` — Close the active submenu scope.

## `daomaiui.containers.nav_rail`

- `dct_nav_rail(ui: Ui, label: str, icons: list[int], labels: list[str], current: int, cls: str, h_pt: int = 0) -> int` — A navigation rail: a column of icon destinations, the current one marked by a pill behind its icon and a bar on the edge (both slide to a new choice), as high as the room below the cursor, or `h_pt` points ([ONO-0479]; 0 / `DCT_FILL`: the room below). A menu button at the top widens the rail to show the labels (animated) and narrows it again (`dct_nav_rail_expanded`). Click, or Up / Down / Enter with the focus on it (Tab), choose. Returns the current index. Sizing: exact.
- `dct_nav_rail_expanded(ui: Ui, label: str) -> bool` — Return whether the named navigation rail is expanded.

## `daomaiui.containers.reserve_bottom`

- `dct_reserve_bottom(ui: Ui, h: int)` — Take `h` pixels off the bottom of the current region for what is painted there (a status bar): `DCT_FILL` heights after this stop above it.

## `daomaiui.containers.row`

- `dct_row_begin(ui: Ui, label: str, cls: str)` — A row whose `dct_spring` / `dct_stretch` calls share the width left: the row is as wide as the layout allows. Sizing: the room left is the row's width minus what its other widgets took last frame (first frame: springs are 0); a change asks for one more frame.
- `dct_row_end(ui: Ui)` — Close the active row scope.

## `daomaiui.containers.sheet`

- `dct_sheet(dark: bool = False) -> str` — The style sheet of the containers, light or `dark` (load with `dss_load`).
- `dct_sheet_dark() -> str` — The dark variant: the same rules over dark `:root` colours (`dct_sheet(True)`, kept for older callers).

## `daomaiui.containers.space_below`

- `dct_space_below(ui: Ui) -> int` — Pixels from the layout cursor down to the bottom of the enclosing region (surface less its margin, pane, page, cell, dock, column).

## `daomaiui.containers.splitter`

- `dct_splitter_begin(ui: Ui, label: str, horizontal: bool, shares: list[int], mins_pt: list[int], w_pt: int, h_pt: int, cls: str) -> bool` — A splitter of `len(shares)` panes side by side (`horizontal`) or one above the other, `w_pt` x `h_pt` (`DCT_FILL` / 0: the room there is). `shares` are the initial proportions (any scale: [1, 3]); `mins_pt` the least size of each pane (an empty list: none). The first pane is open after this call; `dct_splitter_next` moves to the next one, and `dct_splitter_end` closes. Each returns True when its pane is visible (not collapsed); its content is clipped to it, laid out vertically, and `DCT_FILL` heights inside end at its bottom (nested splitters). The handles between panes drag (resize cursor), take the keyboard focus (Tab; arrows move by 10 pt, Home / End to a pane's least size, Enter collapses or restores) and collapse / restore the smaller neighbour on a double click. Sizes are kept by id as proportions, so the splitter keeps them when the window is resized; least sizes are honoured then too. Sizing: exact in the first frame (everything comes from the arguments and the kept proportions).
- `dct_splitter_next(ui: Ui) -> bool` — Close the current pane and open the next one; True when it is visible.
- `dct_splitter_end(ui: Ui)` — Close the last pane and the splitter; it occupies its whole size in the layout. `ui.last` is the splitter's rectangle.
- `dct_splitter_size(ui: Ui, label: str, i: int, avail: int) -> int` — Pixel size pane `i` of splitter `label` has for `avail` pixels of panes (proportion kept by id; 0 when collapsed).
- `dct_splitter_collapsed(ui: Ui, label: str, i: int) -> bool` — Return whether pane `i` is collapsed in the named splitter.

## `daomaiui.containers.spring`

- `dct_spring(ui: Ui, weight: int)` — Empty space taking a `weight` share of the room left in the enclosing `dct_row_begin` / `dct_column_begin` (one spring before the last widgets right-aligns them; one on each side centres).

## `daomaiui.containers.stack`

- `dct_stack_begin(ui: Ui, label: str, current: int, cls: str)` — One page of several shown (QStackedWidget): call `dct_stack_page(ui, i)` for each page; it returns True for the current one only, whose content goes until `dct_stack_page_end`. Sizing: as large as the shown page (exact). Transition hook: `dct_stack_transition` gives how far a page change has gone and `dct_stack_previous` the page it came from, for a cross-fade or slide painted by the caller (or by the effects module later); nothing moves and nothing is asked for unless they are called.
- `dct_stack_page(ui: Ui, index: int) -> bool` — Open a column scope for the selected page and return `true`. Other pages return `false`.
- `dct_stack_page_end(ui: Ui)` — Close the active stack page scope.
- `dct_stack_end(ui: Ui)` — Close the active stack scope.
- `dct_stack_transition(ui: Ui, label: str, duration_ms: int) -> int` — Progress, permille, of the last page change of stack `label` over `duration_ms` (1000 when none is under way); while it is below 1000 a frame is asked for.
- `dct_stack_previous(ui: Ui, label: str) -> int` — The page shown before the last change (-1: none).

## `daomaiui.containers.status_bar`

- `dct_status_show(ui: Ui, label: str, message: str, ms: int)` — Show `message` in status bar `label` for `ms` milliseconds (0: until replaced or cleared) in place of its normal text (QStatusBar's showMessage). May be called anywhere in the frame.
- `dct_status_clear(ui: Ui, label: str)` — Clear the current status message and request a repaint if a message was present.
- `dct_status_message(ui: Ui, label: str) -> str` — The temporary message shown now ("" when none).
- `dct_status_bar_begin(ui: Ui, label: str, text: str, cls: str)` — A status bar along the bottom of the current region (the surface, a window...), whatever the layout cursor: call it before the content that fills the room down to the bottom, which then stops above the bar. `text` is the normal message at the left; a message given to `dct_status_show` replaces it until it times out (a frame is asked for at that time, none before). `dct_status_section` adds permanent sections from the right end leftwards. Close with `dct_status_bar_end`. Sizing: exact.
- `dct_status_section(ui: Ui, text: str, min_w_pt: int)` — A permanent section at the right (the first call is the right-most), at least `min_w_pt` wide.
- `dct_status_bar_end(ui: Ui, grip: bool)` — Close the bar; with `grip`, a size grip at the right end: `ui.last` is then the grip, whose `dragged`, `drag_dx` / `drag_dy` tell the application how to resize its window.

## `daomaiui.containers.stretch`

- `dct_stretch(ui: Ui, weight: int)` — The next sizable widget (one that honours `ui.set_next_width`: text field, slider, progress, combo, label_wrap / label_fit, dk_button) gets a `weight` share of the room left in the enclosing row on top of nothing: it is as wide as that share.

## `daomaiui.containers.tabs`

- `dct_tab_closed(ui: Ui) -> int` — After a tab bar call: the index whose close button (or middle click) asked to close it this frame, else -1. The application removes it.
- `dct_tab_moved_from(ui: Ui) -> int` — After a tab bar call: the index of the tab dragged past a neighbour this frame, else -1; `dct_tab_moved_to` is where it goes. The application swaps the two (the returned current index already follows).
- `dct_tab_moved_to(ui: Ui) -> int` — Return the destination index of the most recent tab move in the active tab context, or `-1`.
- `dct_tab_added(ui: Ui) -> bool` — After a tab bar call: True when its "+" button was clicked.
- `dct_tab_bar(ui: Ui, label: str, titles: list[str], icons: list[int], marks: list[int], current: int, flags: int, cls: str) -> int` — A tab bar across the width left: pass the titles, per-tab icons (`DK_ICON_*`; an empty list: none) and marks (`DCT_TAB_MODIFIED`, `DCT_TAB_NO_CLOSE`; empty: none), the current index and `DCT_TABS_*` flags; returns the new current index. A press selects a tab; the focused tab takes Left / Right / Home / End; with `DCT_TABS_CTRL_TAB` Ctrl+Tab / Ctrl+Shift+Tab cycle. `DCT_TABS_CLOSABLE`: a close button per tab and a middle click close (`dct_tab_closed`); `DCT_TABS_MOVABLE`: drag a tab along the bar (`dct_tab_moved_from` / `_to`); `DCT_TABS_ADD`: a "+" button (`dct_tab_added`); `DCT_TABS_MENU`: a list of every tab. When the tabs do not fit, scroll buttons and the list appear and the wheel scrolls; the current tab is kept in view. The application owns the lists and applies closes and moves. Sizing: exact in the first frame (tab sizes come from the titles).
- `dct_tab_page_begin(ui: Ui, label: str, h_pt: int, cls: str)` — The page under a `dct_tab_bar`: a panel as wide as the layout and `h_pt` high (`DCT_FILL` / 0: the room below); content is laid out vertically inside its padding, clipped to it, and `DCT_FILL` heights inside end at its bottom. Close with `dct_tab_page_end`. Exact in the first frame.
- `dct_tab_page_end(ui: Ui)` — Close the active tab page scope.
- `dct_tab_widget_begin(ui: Ui, label: str, titles: list[str], icons: list[int], marks: list[int], current: int, flags: int, position: int, w_pt: int, h_pt: int, cls: str) -> int` — A tab bar and its page in one rectangle `w_pt` x `h_pt` (`DCT_FILL` / 0: the room there is), the bar on side `position` (`DCT_TAB_TOP / BOTTOM / LEFT / RIGHT`; a side bar is as wide as its widest tab). Returns the current index (as `dct_tab_bar`); then submit the current page's content and call `dct_tab_widget_end`. Ids inside are scoped by the widget. Exact in the first frame.
- `dct_tab_widget_end(ui: Ui)` — Close the active tab widget scope.

## `daomaiui.containers.tool_bar`

- `dct_tool_bar_begin(ui: Ui, label: str, cls: str)` — A tool bar as wide as the layout: `dct_tool_button`, `dct_tool_separator` and `dct_tool_stretch` (what follows goes to the right end), then `dct_tool_bar_end`. When the items do not fit, those that do not are left out of the bar and listed in a menu opened by a button at its right end (QToolBar's extension button). Sizing: the bar is exact; which items fit and the room a stretch takes use the total width the items needed last frame.
- `dct_tool_button(ui: Ui, text: str, icon: int, show_text: bool, enabled: bool) -> bool` — A flat tool button with a `DK_ICON_*` icon and, when `show_text`, its text beside it (otherwise the text is its tooltip). True when clicked, in the bar or in the overflow menu.
- `dct_tool_separator(ui: Ui)` — Lay out and paint a separator in the active toolbar.
- `dct_tool_stretch(ui: Ui)` — Push the items after it to the right end of the bar (no effect while the bar overflows).
- `dct_tool_bar_end(ui: Ui)` — Close the active tool bar scope.
- `dct_tool_bar_overflows(ui: Ui, label: str) -> bool` — Whether tool bar `label` did not fit last frame.

## `daomaiui.containers.tool_box`

- `dct_tool_box_begin(ui: Ui, label: str, multi: bool, cls: str)` — An accordion: pages with a header each, one open at a time (`multi` False, like QToolBox; the first page starts open) or any number open. Pages open and close with an animation of their height (`ui.animate_bool`, `style.anim_ms`), and nothing is asked for once it has ended. dct_tool_box_begin(ui, "tb", False, "") if dct_tool_box_page(ui, "Network", DK_ICON_GEAR): ...content... dct_tool_box_page_end(ui) dct_tool_box_end(ui) Sizing: headers are exact; an open page is as high as its content was last frame (scaled by the animation while it moves).
- `dct_tool_box_page(ui: Ui, title: str, icon: int) -> bool` — A page header; True when the page's content is to be submitted now (open, or closing still), then call `dct_tool_box_page_end`.
- `dct_tool_box_page_end(ui: Ui)` — Close the active tool box page scope.
- `dct_tool_box_end(ui: Ui)` — Close the active tool box scope.
- `dct_tool_box_open(ui: Ui, label: str, page: int, multi: bool) -> bool` — Whether page `page` of tool box `label` is open (kept by id).

## `daomaiui.containers.track_stretch`

- `dct_track_stretch(weight: int) -> int` — A grid track that shares the room left with the other stretch tracks in proportion to `weight`.
