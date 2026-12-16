# `daomaiui.kit` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.kit.badge`

- `dk_badge(ui: Ui, text: str, color: int, cls: str = "")` — Status badge 22 high: `color` at 0.14 behind semibold text in it. [ONO-0451] Sheet type `badge` (`color` replaces the text colour).

## `daomaiui.kit.button`

- `dk_button_at(ui: Ui, wid: int, x: int, y: int, w: int, h: int, text: str, kind: int, icon: int, cls: str = "") -> bool` — A kit button at a given pixel rectangle (for widgets made of buttons); `dk_button` places one in the layout. Hover and press fade in over `style.anim_fast_ms`; returns True on the frame it is clicked. [ONO-0451] Style sheet type `button`, class `cls` or the kind's name (`primary`, `danger`, `plain`, `ghost`, `on-accent`).
- `dk_button(ui: Ui, label: str, kind: int, cls: str = "") -> bool` — A push button of `kind` (DK_BTN_*), `style.control_h_pt` high, as wide as its text plus padding (or `ui.set_next_width`).
- `dk_button_icon(ui: Ui, label: str, kind: int, icon: int, cls: str = "") -> bool` — `dk_button` with a leading icon (DK_ICON_*); an empty visible label ("##id") gives an icon-only button of the same kind.
- `dk_icon_button(ui: Ui, label: str, icon: int, cls: str = "") -> bool` — Square icon button (`control_h_pt`): on hover a rounded background fades in and the icon turns accent. [ONO-0451] Sheet type `icon-button` (`color` is the icon's).

## `daomaiui.kit.card`

- `dk_card_begin(ui: Ui, label: str, w_pt: int, cls: str = "")` — A settings card `w_pt` wide (0: the width left): the small two-layer shadow, panel fill, 1 px line, radius 10, 16 px padding. Its content goes between this and `dk_card_end` (laid out vertically); the card is as high as that content measured last frame. [ONO-0451] When the sheet styles type `card` it is `dss_card_begin` (`:hover` while the pointer is over it; `card .title` and `card button` match inside).
- `dk_card_end(ui: Ui)` — Close the active card and its layout or style scope.

## `daomaiui.kit.check`

- `dk_mark(ui: Ui, x: int, y: int, s: int, state: int, color: int)` — The mark of a check box `s` pixels square at (x, y): state 1 a dash, 2 a check, 0 nothing (the kit's `paint_check` geometry).
- `dk_check_sheet(ui: Ui, wid: int, label: str, type_name: str, cls: str, value: int, next_value: int, radio: bool) -> int` — A check box / radio row whose style `type_name` the caller has just made current with `dss_widget` (it is styled): the row box round the indicator and the label, part `<type>::indicator` (`:checked`; a check box's `color` is its mark, a radio's the dot). A click gives `next_value`; returns the value after the click. Shared by `dk_check3` and the stock `checkbox` / `radio` of dui_sheet.
- `dk_check3(ui: Ui, label: str, value: int, cls: str = "") -> int` — Tri-state check box: 0 = none, 1 = some, 2 = all. A click on "none" or "some" gives "all", on "all" gives "none". Returns the new value. [ONO-0451] Sheet type `check3` (the row: label colour, font), part `check3::indicator` (the box; `:checked` for some and all, the mark tells them apart; its `color` is the mark's).

## `daomaiui.kit.chip`

- `dk_chip(ui: Ui, label: str, selected: bool, dot: int, cls: str = "") -> bool` — Tag chip 28 high: surface fill with a line border; accent border, tint and text on hover; solid accent when `selected`. `dot`: colour of a leading dot, or 0. Returns True on the frame it is clicked. [ONO-0451] Sheet type `chip` (`:checked` = selected).

## `daomaiui.kit.footer`

- `dk_footer_begin(ui: Ui, n_buttons: int, button_w_pt: int)` — A right-aligned row for `n_buttons` buttons `button_w_pt` wide (call `ui.set_next_width(button_w_pt)` before each); close with `dk_footer_end`.
- `dk_footer_end(ui: Ui)` — Close the footer row.

## `daomaiui.kit.icon`

- `dk_icon(ui: Ui, kind: int, cx: int, cy: int, size: int, color: int)` — A painted stand-in for an icon-font glyph centred on (cx, cy), `size` across, all 24.8; strokes of the icon font's weight.

## `daomaiui.kit.labels`

- `dk_label(ui: Ui, text: str, size_pt: int, bold: bool, color: int, cls: str = "")` — A line of text in the kit's face at `size_pt` (points-as-pixels). [ONO-0451] Sheet type `label`.
- `dk_caption(ui: Ui, text: str, cls: str = "")` — Section title: 15 px semibold in the label colour after a 3 px accent bar. [ONO-0451] Sheet type `caption` (its box replaces the bar: give it a `border-left`).
- `dk_row_title(ui: Ui, title: str, desc: str, cls: str = "")` — A settings row's text: semibold title over a muted description. [ONO-0451] Sheet type `row-title` (the title's colour and font, a box round both lines), part `row-title::desc` (the description's colour and font).

## `daomaiui.kit.menu`

- `dk_menu_title(ui: Ui, text: str, cls: str = "")` — A small muted caption at the top of a context menu. [ONO-0451] Sheet type `menu-title`.
- `dk_menu_search_field(ui: Ui, label: str, text: str, hint: str) -> str` — Submit after opening the context menu and before its rows. The field takes focus on opening. Use the returned text to filter the rows.
- `dk_menu_row(ui: Ui, label: str, icon: int, hint: str, danger: bool, cls: str = "") -> bool` — A context-menu row 30 high: icon, label, optional right-hand hint ("Ctrl+C"). Hover: accent at 0.10 with radius 5 and accent text (danger rows stay red on a red tint). A click closes the open popup and returns True. Inside `ui.begin_disabled` it is faded and inert. [ONO-0451] Sheet type `menu-row` (class `danger` for a danger row when `cls` is empty; `color` is the label's and the icon's), part `menu-row::hint`.
- `dk_menu_separator(ui: Ui, cls: str = "")` — Hairline between groups of menu rows. [ONO-0451] Sheet type `menu-separator` (its box: `height`, `background`, `margin`).

## `daomaiui.kit.modal`

- `dk_begin_modal(ui: Ui, name: str, title: str, w_pt: int, cls: str = "", resizable: bool = False, pad_bottom_pt: int = -1) -> bool` — Dialog chrome over `ui.begin_modal`: three-layer shadow, 2 px border, radius 8, a 50 px header with the style's header gradient and rounded top corners, the title in white semibold and a close button (it closes the dialog). Returns True while the modal is open; then submit the body, optionally `dk_footer_begin` .. `dk_footer_end`, and `dk_end_modal`. `resizable=True` adds the modal width grip. `pad_bottom_pt` sets the bottom inset as in `Ui.begin_modal`. [ONO-0451] Sheet type `modal` (a box over the dialog's panel), parts `modal::header` and `modal::close`.
- `dk_end_modal(ui: Ui)` — End the active modal scope.

## `daomaiui.kit.progress`

- `dk_bar_sheet(ui: Ui, cls: str, label: str, wid: int, chunk: str, x: int, y: int, w: int, h: int, permille: int, state: int)` — The box of the styled bar (current style) at the pixel rectangle and its chunk, part `chunk` (id `anim_id(wid, 11)`), over `permille` of the content box (the accent when the sheet does not style the chunk).
- `dk_progress(ui: Ui, label: str, permille: int, cls: str = "")` — Progress bar, `style.progress_h_pt` high, radius half its height; the filled part glides to a new value over `style.anim_slow_ms`. Width `style.slider_w_pt` unless `ui.set_next_width` / `_fill`. `label` is only its id. [ONO-0451] Sheet type `progress` (the track), part `progress::chunk` (the filled part).

## `daomaiui.kit.push_right`

- `dk_push_right(ui: Ui, w: int)` — In a row: move the cursor so that a widget `w` pixels wide placed next ends at the right edge of the room left.

## `daomaiui.kit.scroll_bars`

- `dk_scroll_bars(ui: Ui, n0: int, track: str, handle: str, cls: str, state: int)` — Paint the scroll bars the core recorded in `ui.bar_log` from entry `n0` on (while `ui.skin_bars` was set) and forget them: the track is the part `track` (e.g. `table::scroll-bar`, id `anim_id(bar, 1)`), the thumb the part `handle` (`table::scroll-bar::handle`, id `anim_id(bar, 2)`) laid along the track's content box; `:hover` / `:pressed` while the bar is, plus the bits of `state` (`:disabled`). What the sheet does not style is painted as `ui.scrollbar_paint` paints it (the same commands when it styles neither).

## `daomaiui.kit.search_field`

- `dk_search_field(ui: Ui, label: str, text: str, hint: str) -> str` — `dk_text_field` with a leading magnifier.

## `daomaiui.kit.segmented`

- `dk_segmented_width(ui: Ui, items: list[str]) -> int` — Width in pixels `dk_segmented` will take for `items` (for `dk_push_right`).
- `dk_cells_sheet(ui: Ui, wid: int, type_name: str, label: str, part: str, cls: str, current: int, items: list[str], font0: int, pad: int, gap: int, min_h: int) -> int` — The box of a styled widget `type_name` round a row of cells, each a part `part` (`:checked` for the current one) as wide as its text plus the part's padding (at least `pad`), `gap` apart; each cell is a Tab stop and a click selects it. Returns the selected index.
- `dk_segmented(ui: Ui, label: str, current: int, items: list[str], cls: str = "") -> int` — Segmented control: joined cells, only the outer corners rounded; the selected cell is solid accent (it slides to a newly chosen cell), a hovered one gets the ghost tint and accent text. Returns the selected index; `ui.last` is the whole control. [ONO-0451] Sheet type `segmented` (the frame round the cells), part `segmented::segment` (`:checked` = selected).

## `daomaiui.kit.sheet`

- `dk_sheet_vars(dark: bool) -> str` — The `:root` palette shared by the core group's sheets (dk_sheet, dcl_sheet, dui_sheet), light or dark.
- `dk_sheet(dark: bool = False) -> str` — A complete style sheet for the kit's widgets (types in docs/css_types_core.md), light or `dark`. Load it with `dss_load`; set `ui.style.disabled_alpha = 1000` too if the `:disabled` rules of other (unwired) widgets should not be faded twice.

## `daomaiui.kit.slider`

- `dk_slider_parts(ui: Ui, cls: str, label: str, wid: int, groove: str, fill: str, handle: str, x: int, y: int, w: int, h: int, kc: int, kd: int, state: int)` — Groove, fill and handle of a horizontal slider in the pixel box (x, y, w, h) whose knob centre is `kc` (24.8, absolute) and default diameter `kd` pixels: each is the part named (`slider::groove`, `slider::fill`, `slider::handle`, ids `anim_id(wid, 11..13)`) when the sheet styles it, else the kit's look. The groove is the part's `height` high (default `style.slider_track_pt`), centred; the fill runs from its start to the knob; the handle is `width` x `height` (default `kd`).
- `dk_step_slider(ui: Ui, label: str, idx: int, steps: int, cls: str = "") -> int` — Step slider: a 4 px track, accent up to the knob, a dot per step, a white knob with the knob shadow and an accent centre. Drag or click to pick a step (the knob glides to it), Left/Right with focus. Width `style.slider_w_pt` unless `ui.set_next_width`. Returns the step. [ONO-0451] Sheet type `step-slider`, parts `step-slider::groove`, `::fill`, `::handle` (see `dk_slider_parts`); the step dots stay.

## `daomaiui.kit.spinner`

- `dk_spinner(ui: Ui, label: str, size_pt: int, cls: str = "")` — A 270 degree arc turning at `style.spinner_deg_per_s`. It asks for frames only while it is submitted: a spinner that is not shown costs nothing. [ONO-0451] Sheet type `spinner` (`width`, the box; `color` is the arc's).

## `daomaiui.kit.stepper`

- `dk_stepper(ui: Ui, label: str, value: int, lo: int, hi: int, step: int, cls: str = "") -> int` — Numeric input: minus button, the value in a field, plus button. Click the buttons, use Up/Down (or the wheel) while it is hovered or focused. Returns the new value (clamped to lo..hi); `ui.last.changed` says whether it moved; `ui.last` is the whole control. [ONO-0451] Sheet type `stepper` is the value field; the two buttons are kit buttons (`button.plain`, or class `cls`).

## `daomaiui.kit.switch`

- `dk_switch(ui: Ui, label: str, on: bool, cls: str = "") -> bool` — An on/off switch (40 x 22): the knob slides and the track turns from `line2` to the accent over `style.anim_fast_ms`. The visible part of `label` is drawn to the right ("##id" for none). Pass the value, store the result; `ui.last.changed` on the frame it flips. [ONO-0451] Sheet type `switch` (the track, `:checked` while on, `color` / `font-size` of the label), part `switch::knob` (its `width` / `height`, default the track's content height).
- `dk_switch_small(ui: Ui, label: str, on: bool, cls: str = "") -> bool` — `dk_switch` at the small size (30 x 17). [ONO-0477] Under a sheet it is `switch.small` (the class `small` is added to `cls`), so the sheet can give it its own size.

## `daomaiui.kit.tabs`

- `dk_tabs(ui: Ui, label: str, current: int, items: list[str], cls: str = "") -> int` — Underline tabs: the selected one in semibold accent with a 2.5 px underline that slides to a newly chosen tab; hovered ones turn accent. Returns the selected index. [ONO-0451] Sheet type `tabs` (the strip), part `tabs::tab` (`:checked` = selected; give it a `border-bottom` for the underline).

## `daomaiui.kit.text_field`

- `dk_text_field(ui: Ui, label: str, text: str, hint: str) -> str` — Text field with a hint while empty; hover border, focus border and halo, accent caret (the kit look of `ui.text_edit`; all editing keys, selection, IME and clipboard as there). Pass the text, store the result.

## `daomaiui.kit.tile`

- `dk_tile(ui: Ui, label: str, w: int, h: int, state: int, number: str, name: str, selected: bool, cls: str = "") -> bool` — A device tile `w` x `h` pixels: shadow by state, the picture (a placeholder gradient here; a grey tile when offline), the number and name over it, a connection badge, the state ring outside the tile (green live, orange offline, amber while a task runs, purple while hovered, accent when `selected`, with a soft glow) and the moving highlight on the ring while hovered or running (it asks for frames only then). Returns True on the frame it is clicked; everything else (double click, right click, drag) is in `ui.last`.
- `dk_tile_image(ui: Ui, label: str, w: int, h: int, state: int, number: str, name: str, selected: bool, image: int, cls: str = "", source_x: int = 0, source_y: int = 0, source_w: int = 0, source_h: int = 0, turn: int = 0) -> bool` — [ONO-0407] `dk_tile` whose picture is image `image` of the application's `UiImages` (0: the placeholder gradient), stretched over the whole tile with its rounded corners, bilinear (use `source_x`, `source_y`, `source_w` and `source_h` to crop in 24.8 image pixels, and `turn` for clockwise quarter turns). A new version of the image repaints only the picture (dirty rectangles). [ONO-0451] Sheet type `tile` (`:hover`, `:checked` = selected; class `offline` / `running` from `state` when `cls` is empty): its box (shadow, the ring as a border or outline, a hover lift) replaces the tile's shadow, ring and sweep; the picture, texts and badge stay.

## `daomaiui.kit.toast`

- `dk_toast(ui: Ui, label: str, text: str, color: int, icon: int, cls: str = "") -> bool` — A toast card in the layout (44 high; width `ui.set_next_width` or 290 pt): radius 6, a 4 px bar in `color` on the left, a tinted icon disc, the toast shadow. Returns True on the frame it is clicked (to dismiss it). [ONO-0451] Sheet type `toast`.
- `dk_toast_overlay(ui: Ui, label: str, text: str, color: int, icon: int, shown_at_ms: int, duration_ms: int, cls: str = "") -> bool` — A toast above everything at the bottom centre of the surface, from `shown_at_ms` (the `ui.time_ms` when it was raised) for `duration_ms` (`style.toast_ms`, or `toast_error_ms` for errors). It slides up and fades in over `style.anim_ms` and out at the end, and asks for frames only while it moves plus one at its expiry. A click dismisses it. Returns True while it is shown: keep calling it until it returns False.

## `daomaiui.kit.icon_font`

- `dui_icon_font_load(path: str) -> int` — load an icon .ttf (e.g. `resources/lucide.ttf`); joins the Icon and Proportional families. Also `dui_icon_font_load_bytes`, `dui_icon_font_id`, `dui_icon_font_loaded`.
- `dui_icon_glyph(ui: Ui, cp: int, cx: int, cy: int, size: int, color: int) -> bool` — paint an icon-font glyph centred on pixel (cx, cy). `dui_icon_name(ui, name, ...)` by Lucide name; `dui_icon_glyph_fx(...)` in 24.8 coordinates.
- `dui_icon_resolve_cp(kind: int) -> int` / `dui_icon_dk_to_lucide(kind: int) -> int` — map `DK_ICON_*` ids (and pass raw PUA code points through) to Lucide code points.

## `daomaiui.kit.icons_lucide`

- `dui_lucide_cp(name: str) -> int` — Lucide glyph name (kebab case) → PUA code point, or 0. `dui_lucide_count() -> int`. Constants `DUI_LIC_*` (e.g. `DUI_LIC_CROWN`) mirror the app's icon list.
