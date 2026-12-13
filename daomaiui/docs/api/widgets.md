# `daomaiui.widgets` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.widgets.avatar`

- `dcl_initials(name: str) -> str` — The initials of a name: the first letter of the first and of the last word, upper-cased when ASCII ("Ada Lovelace" gives "AL").
- `dcl_avatar(ui: Ui, name: str, size_pt: int, image: int, presence: int, cls: str = "") -> int` — A round avatar `size_pt` across: the picture `image` (an id of the application's UiImages; 0 for none), else the initials of `name` in white on a colour derived from the name (the same name always gives the same colour). `presence` DCL_PRESENCE_* adds a status dot at the lower right. Returns the colour used for the background (0 with an image).

## `daomaiui.widgets.breadcrumb`

- `dcl_breadcrumb_hidden_first(ui: Ui, label: str) -> int` — After `dcl_breadcrumb(ui, label, ...)`: the first item that was collapsed into the "..." part (-1 when none).
- `dcl_breadcrumb_hidden_last(ui: Ui, label: str) -> int` — Return the last hidden segment index for the breadcrumb, or `-1`.
- `dcl_breadcrumb(ui: Ui, label: str, items: list[str], cls: str = "") -> int` — A path of clickable levels separated by chevrons (Home > Projects > Tigr). When the width left cannot hold them all, the middle ones collapse into one "..." part, keeping the first item and as many of the last as fit. Returns the index of the item clicked on this frame, DCL_CRUMB_MORE when the "..." part was (the collapsed range is `dcl_breadcrumb_hidden_first` .. `_last`), else -1. The last item is the current one and is drawn bold.

## `daomaiui.widgets.button_box`

- `dcl_button_box(ui: Ui, label: str, mask: int, default_btn: int, order: int, cls: str = "") -> int` — A dialog's standard buttons (QDialogButtonBox): `mask` is a bit set of DCL_BB_* (OK, Cancel, Yes, No, Apply, Close, Save, Discard, Help, Retry), right-aligned in the width left. `default_btn` (one DCL_BB_* bit, or 0) gets the default ring and answers Enter while nothing else has focus; Escape answers the rejecting button (Cancel, else Close, else No) while nothing has focus. `order` DCL_ORDER_WINDOWS (OK Cancel ... Help) or DCL_ORDER_MAC (Help ... Discard Cancel OK). Returns the DCL_BB_* bit of the button that fired on this frame, else 0.

## `daomaiui.widgets.button_group`

- `dcl_button_group_row(ui: Ui, label: str, current: int, items: list[str], cls: str = "") -> int` — A row of exclusive checkable buttons (Qt's QButtonGroup with exclusive buttons): one button is checked, a click checks another, Left / Right with focus move the check (and the focus) one button on. All buttons are as wide as the widest text. Returns the checked index.
- `dcl_button_group_column(ui: Ui, label: str, current: int, items: list[str], cls: str = "") -> int` — `dcl_button_group_row` stacked top to bottom (Up / Down move the check).

## `daomaiui.widgets.color_swatch`

- `dcl_color_swatch(ui: Ui, label: str, color: int, size_pt: int, selected: bool, cls: str = "") -> bool` — A colour chip (0xAARRGGBB; a translucent colour shows over a checkerboard) of `size_pt`: a border, an accent ring while `selected` or hovered. True on the frame it is clicked.

## `daomaiui.widgets.command_link`

- `dcl_command_link(ui: Ui, title: str, desc: str, cls: str = "") -> bool` — A command link: a title line, a description under it and an arrow at the left; the whole row is the button. Takes the width left in the layout (or `ui.set_next_width`). True on the frame it is clicked.

## `daomaiui.widgets.dial`

- `dcl_dial(ui: Ui, label: str, value: int, lo: int, hi: int, step: int, opts: int, notches: int, size_pt: int, cls: str = "") -> int` — A rotary knob over `lo..hi`: drag round the centre (the value follows the pointer's angle), or with focus Left/Down and Right/Up by `step`, PageUp/PageDown by ten steps, Home/End; the wheel turns it while hovered. The sweep is 270 degrees with the gap at the bottom; DCL_DIAL_WRAP makes it a full circle starting at the top where `hi` wraps back to `lo` (a compass); `notches` marks are painted round the outside (0: none). DCL_DIAL_VALUE writes the value in the middle. Returns the value.

## `daomaiui.widgets.divider_label`

- `dcl_divider_label(ui: Ui, text: str, align: int, cls: str = "") -> int` — A horizontal line across the width left with a caption in it (DCL_ALIGN_LEFT, _CENTER, _RIGHT). Returns the width.

## `daomaiui.widgets.elide`

- `dcl_elide_text(s: str, font: int, max_w: int, mode: int) -> str` — `s` shortened to fit `max_w` pixels with "..." where characters were taken out: at the start (DCL_ELIDE_LEFT), the middle or the end.
- `dcl_label_elide(ui: Ui, text: str, mode: int, color: int, cls: str = "") -> bool` — One line of text that is shortened with "..." when it does not fit the width left in the layout (or `ui.set_next_width`): DCL_ELIDE_LEFT keeps the end (file paths), _MIDDLE both ends, _RIGHT the start. `color` 0 is the text colour. The full text is the tooltip of an elided label. Returns True when it was elided.

## `daomaiui.widgets.fab`

- `dcl_fab(ui: Ui, label: str, icon: int, cls: str = "") -> bool` — A floating action button: a round accent button with a shadow (it lifts on hover). With a visible `label` it is an extended pill with the text beside the icon. True on the frame it is clicked.

## `daomaiui.widgets.gauge`

- `dcl_gauge(ui: Ui, label: str, value: int, lo: int, hi: int, size_pt: int, zones: list[int], unit: str, cls: str = "") -> int` — An arc gauge `size_pt` across: a 270 degree scale from `lo` to `hi` (clamped), coloured zones (`zones` holds three ints per zone: from, to, colour; data colours chosen by the caller, e.g. green / amber / red), a needle that glides to the value and the value with `unit` under the hub. Returns the value shown (clamped).

## `daomaiui.widgets.icon_toggle`

- `dcl_icon_toggle(ui: Ui, label: str, icon_off: int, icon_on: int, on: bool, cls: str = "") -> bool` — An icon-only toggle (a heart, a star, a bell): square, `icon_off` while off and `icon_on` in the accent colour while on. `label` is its id (and its accessible name). Pass the state, store the result.

## `daomaiui.widgets.icon`

- `dcl_icon(ui: Ui, kind: int, cx: int, cy: int, size: int, color: int)` — An icon centred on (cx, cy), `size` across, all 24.8: dui_kit's DK_ICON_* below 20, the DCL_ICON_* below.

## `daomaiui.widgets.immediate_button`

- `Button.interact(mouse_x, mouse_y, mouse_down)` — Call once per frame from the draw loop. Returns this frame's `Response`. Click semantics (matching egui's `Response::clicked()`): a click requires the press to have STARTED while hovering this widget, and completes only on the release frame if the pointer is STILL over the widget then. Pressing elsewhere and dragging onto the widget does not count; pressing on the widget and dragging off before releasing cancels the click (both proven by the test cases below).

## `daomaiui.widgets.key_cap`

- `dcl_key_cap(ui: Ui, combo: str, cls: str = "") -> int` — A keyboard shortcut drawn as keys: "Ctrl + K" gives two caps with a plus between. Not interactive. Returns the number of keys.

## `daomaiui.widgets.lcd_number`

- `dcl_lcd_number(ui: Ui, text: str, height_pt: int, color: int, cls: str = "") -> int` — Seven-segment digits like an LCD, `height_pt` high. `text` may hold the digits, `-` for a sign, `.` for a decimal point, `:` for a clock, a space and the letters A b C d E F H L o P r u (as Qt's QLCDNumber); unlit segments are shown faint. `color` 0 is the accent. Returns the width in pixels.

## `daomaiui.widgets.link`

- `dcl_link(ui: Ui, text: str, visited: bool, cls: str = "") -> bool` — A hyperlink: accent text (the visited colour when `visited`), an underline while hovered or focused, the hand cursor. True on the frame it is clicked (Enter or Space with focus too).

## `daomaiui.widgets.pagination`

- `dcl_pagination(ui: Ui, label: str, page: int, pages: int, cls: str = "") -> int` — Page navigation for `pages` pages (1-based `page`): first and previous buttons, the page numbers (the first, the last, and the current one with one on each side; "..." stands for a gap longer than one page), next and last. The buttons that cannot act are disabled. Left / Right while a page button has focus change the page and keep the focus on it. Returns the page (clamped to 1..pages).

## `daomaiui.widgets.progress_ex`

- `dcl_progress_ex(ui: Ui, label: str, permille: int, opts: int, text: str, warn_at: int, danger_at: int, cls: str = "") -> int` — A progress bar of `permille` (0..1000). DCL_PG_VERTICAL fills from the bottom, DCL_PG_SEGMENTED is a row of blocks, DCL_PG_TEXT writes `text` (or the percentage when it is empty) inside, DCL_PG_THRESHOLD colours the fill by value (ok below `warn_at`, warning from it, danger from `danger_at`: a disk usage bar), DCL_PG_INDETERMINATE is a stripe that runs along while the amount is unknown (it asks for frames while shown). The fill glides to a new value. Width `slider_w_pt` (120 pt tall vertical) unless `set_next_width`. Returns the value shown, permille.

## `daomaiui.widgets.progress_ring`

- `dcl_progress_ring(ui: Ui, label: str, permille: int, size_pt: int, indeterminate: bool, cls: str = "") -> int` — A circular progress indicator `size_pt` across: a track ring, the arc from the top clockwise for `permille` (0..1000) and, from 40 pt up, the percentage in the middle. `indeterminate`: a growing and shrinking arc that turns (asks for frames while shown). Returns the value shown.

## `daomaiui.widgets.push_button`

- `dcl_push_button(ui: Ui, label: str, opts: int, checked: bool, cls: str = "") -> int` — A push button: `control_h_pt` high, as wide as its text (or `ui.set_next_width`). `opts` is a bit set of DCL_BTN_*. Returns a bit set: DCL_R_CLICK on the frame it fires (a click, Space/Enter with focus, or Enter anywhere while nothing else has focus for DCL_BTN_DEFAULT), DCL_R_MENU instead of it for DCL_BTN_MENU (open your popup under `ui.last`; Down with focus does it too), DCL_R_CHECKED = the checked state after the call for DCL_BTN_CHECKABLE (pass the previous one in).

## `daomaiui.widgets.range`

- `dcl_range_pack(lo_val: int, hi_val: int) -> int` — The two ends of a range slider as one int (values within +-2^30; what `dcl_range_slider` takes and returns): `dcl_range_lo` / `dcl_range_hi` unpack it.
- `dcl_range_lo(packed: int) -> int` — Extract the lower bound from a packed range value.
- `dcl_range_hi(packed: int) -> int` — Extract the upper bound from a packed range value.
- `dcl_range_slider(ui: Ui, label: str, packed: int, lo: int, hi: int, min_gap: int, step: int, opts: int, tick_every: int, cls: str = "") -> int` — A slider with two handles over `lo..hi`; the handles cannot cross and stay `min_gap` units apart. Takes and returns the two values packed by `dcl_range_pack` (unpack with `dcl_range_lo` / `dcl_range_hi`). Drag a handle, press on the track to move the nearer one there, or with focus on a handle: Left/Down, Right/Up by `step`, Home/End to the limit. Options DCL_SL_VERTICAL / _TICKS / _LABELS / _BUBBLE as `dcl_slider_ex`.

## `daomaiui.widgets.rating`

- `dcl_rating(ui: Ui, label: str, value: int, stars: int, half: bool, cls: str = "") -> int` — A star rating. `value` counts steps: whole stars, or (with `half`) half stars, so 0 .. `stars` or 0 .. 2 x `stars`. Hovering previews the value under the pointer, a click sets it (a click on the value already set clears it), Left/Right with focus step, Home clears, End is the maximum. Returns the value.

## `daomaiui.widgets.rich_label`

- `dcl_rich_label(ui: Ui, markup: str, cls: str = "") -> int` — Wrapped text with a small markup: `<b>bold</b>`, `<i>italic</i>`, `<c=RRGGBB>coloured</c>`, `<a>link</a>`, `<br>` for a line break, and `&lt; &gt; &amp;` for the characters of the markup. The width is what is left in the layout (or `ui.set_next_width`). Links are underlined, brighter when hovered, Tab stops, and the hand cursor shows over them. Returns the index (0, 1, ... in order of appearance) of the link clicked on this frame, else -1.

## `daomaiui.widgets.scroll_bar`

- `dcl_scroll_bar(ui: Ui, label: str, offset: int, content: int, view: int, line: int, opts: int, cls: str = "") -> int` — A stand-alone scroll bar. `offset` is how far the content is scrolled (0 .. content - view), `content` / `view` the extents of the content and of what is visible (the thumb is the visible fraction, at least 20 pt long). Drag the thumb; press the track beside it for one `view` page towards the pointer; the optional arrow buttons (DCL_SB_ARROWS) and the keys (Up/Left, Down/Right) move by `line`, PageUp/PageDown by a page, Home/End to the ends; held parts repeat; the wheel scrolls while hovered. DCL_SB_VERTICAL: vertical (160 pt long unless `set_next_width`), otherwise horizontal over the width left. Returns the offset.

## `daomaiui.widgets.sheet`

- `dcl_sheet(dark: bool = False) -> str` — A complete style sheet for the controls (types in docs/css_types_core.md), light or `dark`, on the palette of `dk_sheet_vars`.

## `daomaiui.widgets.skeleton`

- `dcl_skeleton(ui: Ui, width_pt: int, height_pt: int, radius_pt: int, cls: str = "") -> int` — A placeholder block shown while content loads: a quiet rounded rectangle (a circle when it is square and the radius is large). Static. `width_pt` 0 takes the width left.
- `dcl_skeleton_text(ui: Ui, lines: int, width_pt: int, cls: str = "") -> int` — `lines` skeleton text lines; the last one is shorter.

## `daomaiui.widgets.slider`

- `dcl_slider_ex(ui: Ui, label: str, value: int, lo: int, hi: int, step: int, page: int, opts: int, tick_every: int, cls: str = "") -> int` — A slider over `lo..hi` (inclusive), horizontal or (DCL_SL_VERTICAL; `lo` at the bottom) vertical, with tick marks every `tick_every` units (DCL_SL_TICKS), numbers under them (DCL_SL_LABELS) and a value bubble while the knob is dragged (DCL_SL_BUBBLE). Drag the knob; a press on the track beside the knob moves it one `page` towards the pointer; with focus Left/Down and Right/Up step by `step`, PageDown/PageUp by `page`, Home/End jump to the ends; the wheel steps while hovered. Length `style.slider_w_pt` (160 pt vertical) unless `set_next_width`. Returns the value; `ui.last.changed`, `ui.last` = the whole control.

## `daomaiui.widgets.sparkline`

- `dcl_sparkline(ui: Ui, values: list[int], width_pt: int, height_pt: int, kind: int, color: int, cls: str = "") -> int` — A tiny chart of `values`, scaled between their smallest and largest: DCL_SPARK_LINE (the last point marked), _AREA (the line over a faint fill) or _BARS (bars from zero or the minimum). `color` 0 is the accent. `width_pt` 0 takes the width left. Returns the number of values.

## `daomaiui.widgets.split_button`

- `dcl_split_button(ui: Ui, label: str, icon: int, primary: bool, cls: str = "") -> int` — A split button: the main action and an arrow part that opens a menu. Returns DCL_R_CLICK for the main part, DCL_R_MENU for the arrow part (Down with focus too), 0 otherwise; `ui.last` is the whole button.

## `daomaiui.widgets.status_light`

- `dcl_status_light(ui: Ui, state: int, text: str, cls: str = "") -> int` — A round indicator lamp (DCL_LIGHT_OFF, _OK, _WARN, _ERROR, _BUSY) with a glow and a highlight, and `text` to its right. BUSY pulses and asks for frames while it is shown; the others are static. Returns `state`.

## `daomaiui.widgets.tool_button`

- `dcl_tool_button(ui: Ui, label: str, icon: int, opts: int, checked: bool, cls: str = "") -> int` — A tool button: an icon (DK_ICON_* / DCL_ICON_*), optionally with the text of `label` beside it or under it (`opts & 3`: DCL_TB_ICON_ONLY, _TEXT_BESIDE, _TEXT_UNDER, _TEXT_ONLY), an arrow glyph (DCL_TB_ARROW), a checkable state (DCL_TB_CHECKABLE), the face only on hover (DCL_TB_AUTORAISE) and a separate popup part (DCL_TB_MENU: its click is DCL_R_MENU in the result). Result bits as `dcl_push_button`.
