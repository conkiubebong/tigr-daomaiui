# `daomaiui.theme` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.theme.style_sheet`

- `DssState.flush()` — The rules changed: every computed style and every widget's animation state is forgotten.
- `DssState.clear()` — Clear parsed styles and their cached state.
- `DssState.memo(s: str) -> int` — Hash of a type or class string, remembered for the last four.
- `DssState.load(text: str) -> int` — Parse stylesheet text and return the number of errors added.
- `DssState.var_color(vh: int) -> int` — The colour the custom property of name hash `vh` holds (the last definition loaded wins, as for `var()`), DSS_UNSET when there is no such property or its value is not one colour.
- `DssState.scope_push(th: int, cls: str, idh: int, state: int)` — Push a selector scope with type, classes, ID hash and state.
- `DssState.scope_pop()` — Pop the current selector scope, if any.
- `DssState.compute(th: int, cls: str, idh: int, state: int) -> int` — Work out the computed style of an element inside the current scopes and append it to the pool; returns its offset.
- `DssState.lookup(th: int, cls: str, clsh: int, idh: int, state: int) -> int` — The cached computed style for these inputs (computed on a miss).
- `DssState.sweep()` — Discard cached rows that are stale for the current frame.
- `DssState.tick(frame: int)` — Advance the stylesheet frame and sweep stale cache entries when needed.
- `DssState.select(now: int, wid: int, th: int, cls: str, clsh: int, label: str, state: int)` — Make the style of widget `wid` current, starting a transition when it changed and stepping what is moving.
- `DssState.box_push(a: int, b: int, c: int, d: int, e: int, f: int, g: int, h: int, i: int, j: int, k: int, l: int)` — Push the supplied style-box record fields.
- `DssState.box_pop() -> int` — Pop one style-box stack value, returning zero when empty.
- `DssState.set_content(x: int, y: int, w: int, h: int)` — Store the current content rectangle.
- `dss_clear()` — Forget every rule, keyframe set, custom property, error and warning.
- `dss_load(text: str) -> int` — Parse a style sheet and add its rules after those already loaded (later rules win at equal specificity). Never fails: what cannot be understood is reported in `dss_error` ("line:column: message") and skipped up to the next ';' or '}', unknown properties are collected in `dss_warning`. Returns the number of errors of this call. Every computed style is recomputed afterwards and running transitions are dropped.
- `dss_error_count() -> int` — Errors reported by the `dss_load` calls since `dss_clear`.
- `dss_error(i: int) -> str` — Error i: "line:column: message" (positions count from 1).
- `dss_warning_count() -> int` — Warnings (unknown properties, approximated features) so far.
- `dss_warning(i: int) -> str` — Warning i: "line:column: message".
- `dss_rule_count() -> int` — Selector / declaration-block pairs loaded (a comma list counts once per selector).
- `dss_computed_count() -> int` — Computed styles worked out since the module was loaded (it stops growing once every (type, class, id, state) in use has been seen).
- `dss_pool_size() -> int` — Integers held by the computed styles and the transition blocks (statistics: it does not grow while nothing new is seen or started).
- `dss_computed(type_name: str, cls: str, id_name: str, state: int) -> int` — Handle of the computed style of an element of type `type_name` with the class names in `cls` (space separated), the id `id_name` and the state bits `state` (DSS_HOVER | ...), inside the scopes open now. Cached: the same inputs give the same handle without recomputing.
- `dss_record_types(on: bool)` — Start (True) or stop recording the type names `dss_begin` and `dss_computed` are called with (every widget and part that asks the sheet for its style). Starting clears what was recorded. Off by default; while off the only cost is one test of a flag per call, and nothing is allocated. For tests and tools: a sheet author's list of the types a screen uses (`dss_recorded_types`).
- `dss_record_clear()` — Forget the recorded types (recording stays on or off): call at the start of a frame to get that frame's types.
- `dss_recording() -> bool` — Return whether stylesheet recording is active.
- `dss_recorded_types() -> list[str]` — The distinct type names recorded since `dss_record_types(True)` or `dss_record_clear()`, in the order first seen (a copy).
- `dss_value(cs: int, field: int) -> int` — Field `field` (DSS_*) of the computed style `cs`.
- `dss_var(name: str) -> int` — The colour (0xAARRGGBB) of the custom property `name` (`"--accent"` or `"accent"`) as the loaded sheets define it, the last definition winning as for `var()`. `DSS_UNSET` when no loaded sheet defines it or its value is not one colour (a length, a list, `currentcolor`).
- `dss_var_or(name: str, fallback: int) -> int` — `dss_var(name)`, or `fallback` when it is `DSS_UNSET`.
- `dss_style_from_sheet(ui: Ui) -> int` — Make `ui.style`'s colours those of the loaded sheets, so that what no rule reaches (widgets and parts not wired to the sheet, the window background `Ui.begin_frame` paints) follows the sheet's palette. Call it between frames, after `dss_load`, and again after loading the sheets of another theme. Reads the palette variables of DESIGN.md 3.13 (`--page --surface --surface-2 --sunken --border --border-strong --ink --muted --accent --accent-strong --on-accent --hover --ok --warn --danger`) and then the `app-window` rule (its `background` and `color` win over `--page` and `--ink`). A field whose variable is missing keeps its value; metrics, fonts and `kit_look` are not touched. With no sheet loaded it changes nothing. Returns how many palette variables were found.
- `dss_scope_begin(type_name: str, cls: str, label: str, state: int)` — Enter a container for descendant selectors (`card .title`, `card:hover button`): the widgets styled until `dss_scope_end` have an ancestor of this type, class, id and state.
- `dss_scope_end()` — Leave the container entered by `dss_scope_begin`.
- `dss_state(ui: Ui, wid: int, checked: bool) -> int` — The state bits of widget `wid` as the core knows them before `interact`: DSS_HOVER, DSS_PRESSED, DSS_FOCUS, or DSS_DISABLED inside a disabled scope; plus DSS_CHECKED when `checked`.
- `dss_begin(ui: Ui, type_name: str, cls: str, label: str, wid: int, state: int)` — Make the computed style of a widget current: type `type_name` ("button", "toggle::knob" ...), class names `cls`, the id from `label` (what follows `##`, else the label) and the state bits. A change of style since the last frame starts the transitions the new style declares, from the values showing now; a `@keyframes` animation named by the style runs on the frame clock. The `dss_*` getters and `dss_box_begin` then read the values of this frame. Asks for another frame only while something is moving.
- `dss_styled() -> bool` — True when at least one rule of the sheet (with declarations) matches the widget made current by `dss_begin`. A widget that also has a look of its own from `ui.style` paints that one when this is False, so an application without a style sheet looks as it did.
- `dss_moving() -> bool` — True when the style made current last is in a transition or a running animation.
- `dss_get(field: int) -> int` — Raw value of a field (DSS_*) of the current style.
- `dss_is_set(field: int) -> bool` — False when the sheet gave no value for this field.
- `dss_len(ui: Ui, field: int, ref: int) -> int` — A length field of the current style in 24.8 pixels; a percentage is taken of `ref` (24.8 pixels), an em of the style's font size. 0 when unset.
- `dss_px(ui: Ui, field: int) -> int` — A length field of the current style in whole pixels (rounded).
- `dss_color(ui: Ui) -> int` — The text colour of the current style (`color`), or the theme's text colour when the sheet gives none.
- `dss_font(ui: Ui) -> int` — Font handle for the current style's `font-size` / `font-weight` (the body font when neither is given).
- `dss_radius_px(ui: Ui, w: int, h: int) -> int` — The largest corner radius of the current style for a `w` x `h` pixel box, in pixels (a percentage is taken of the smaller side): what a widget hands to a clip or to `dfx_ripple`.
- `dss_outer_w(ui: Ui, content_w: int) -> int` — Width in pixels of the box around a content `content_w` pixels wide: plus padding and border, or the style's `width`, kept inside `min-width` / `max-width` (the box model is border-box).
- `dss_outer_h(ui: Ui, content_h: int) -> int` — Height in pixels of the box around a content `content_h` pixels high.
- `dss_box_fx(ui: Ui, x: int, y: int, w: int, h: int)` — `dss_box_begin` with the box in 24.8 pixels (a part that moves by fractions of a pixel, like a switch's knob).
- `dss_box_begin(ui: Ui, x: int, y: int, w: int, h: int)` — Paint the box of the current style at the pixel rectangle: enter its transform (about `transform-origin`) and its opacity group, then the box shadows, the background (colour or gradient, rounded by `border-radius`) and the border. Call it BEFORE `ui.interact`, so the widget is hit-tested where it is drawn. The content box (inside border and padding) is then in `dss_content_x / _y / _w / _h`. Close with `dss_box_end`.
- `dss_content_x() -> int` — Left of the content box of the last `dss_box_begin`, pixels.
- `dss_content_y() -> int` — Top of the content box of the last `dss_box_begin`, pixels.
- `dss_content_w() -> int` — Width of the content box of the last `dss_box_begin`, pixels.
- `dss_content_h() -> int` — Height of the content box of the last `dss_box_begin`, pixels.
- `dss_box_end(ui: Ui)` — Close `dss_box_begin`: paint the outline (outside the box, `outline` / `outline-offset`: the focus ring), set the cursor the style asks for while hovered, and leave the opacity group and the transform.
- `dss_label(ui: Ui, text: str, cls: str)` — A line of text of type `label`, styled by the sheet (colour, font size and weight, padding, background, margin).
- `dss_button(ui: Ui, label: str, cls: str) -> bool` — A push button of type `button` drawn entirely from the style sheet; True in the frame it is clicked. `cls`: its class names. States the sheet can style: `:hover`, `:pressed`, `:focus`, `:disabled`. With `ripple: <colour> [<time>]` in its style a disc spreads from the point of each press.
- `dss_toggle(ui: Ui, label: str, cls: str, on: bool) -> bool` — A switch drawn from the style sheet: type `toggle` is the track (`width`, `height`, background, `:checked`), `toggle::knob` the knob (its `width` / `height`, default: the track's content height). The knob travels on a spring, so it overshoots a little and settles. Returns the new value (toggled by a click).
- `dss_card_begin(ui: Ui, label: str, cls: str, w_pt: int)` — Start a container of type `card`, `w_pt` points wide (0: the width left in the layout), whose box comes from the style sheet; what follows is laid out inside its padding until `dss_card_end`. `:hover` is true while the pointer is anywhere over the card, so a sheet can lift it (`card:hover { transform: translateY(-4px); box-shadow: ... }`); the content moves with it. Widgets inside can be addressed with descendant selectors (`card .title`). The padding is the same on all four sides: `padding-left` plus the left border width (a layout group takes one number).
- `dss_card_end(ui: Ui)` — Close `dss_card_begin`.
- `dss_widget(ui: Ui, type_name: str, cls: str, label: str, wid: int, state: int) -> bool` — `dss_begin` then `dss_styled()`: True when the sheet styles this widget (then paint it with `dss_box_begin` .. `dss_box_end`).
- `dss_part(ui: Ui, type_name: str, cls: str, label: str, pid: int, state: int, x: int, y: int, w: int, h: int) -> bool` — A part of a widget (`type::part`, id `pid`, usually `ui.anim_id(wid, n)`) at a pixel rectangle: when the sheet styles it, its box is painted and True returned (close it with `dss_box_end`); else nothing is painted and the widget paints the part its own way.
- `dss_part_fx(ui: Ui, type_name: str, cls: str, label: str, pid: int, state: int, x: int, y: int, w: int, h: int) -> bool` — `dss_part` with the rectangle in 24.8 pixels.
- `dss_fit_w(ui: Ui, content_w: int, default_w: int) -> int` — Width of a styled widget: content plus the sheet's padding and border, at least the widget's own `default_w`, then the sheet's `width` / `min-width` / `max-width` (pixels).
- `dss_fit_h(ui: Ui, content_h: int, default_h: int) -> int` — Height of a styled widget, as `dss_fit_w`.
- `dss_size_or(ui: Ui, field: int, default_px: int) -> int` — A length field (`DSS_WIDTH`, `DSS_HEIGHT` ...) of the current style in pixels, or `default_px` when the sheet does not give it.
- `dss_color_or(fallback: int) -> int` — `color` of the current style, or `fallback` (the widget's own ink).
- `dss_font_or(ui: Ui, fallback: int) -> int` — The font of the current style's `font-size` / `font-weight`, or the widget's own `fallback` font when the sheet gives neither.
- `dss_bg_or(fallback: int) -> int` — The solid background of the current style (for a widget that paints a fill of its own, such as a progress chunk or a check mark), or `fallback` when the sheet gives none (transparent).
- `dss_text_in(ui: Ui, x: int, y: int, w: int, h: int, s: str, font: int, color: int, align: int) -> int` — One line of text in the pixel box, centred vertically; `align` 0 left, 1 centre, 2 right. Returns its width.
- `dss_content_text(ui: Ui, s: str, font: int, color: int, align: int) -> int` — `dss_text_in` in the content box of the last `dss_box_begin`.
- `dss_use(cs: int, state: int)` — Make the computed style `cs` (a handle from `dss_computed`) current without a motion row: `dss_styled`, `dss_get`, `dss_box_begin` .. `dss_box_end` then read it. For a part repeated many times in a frame (the check box of every row of a table): the caller resolves the style once per state and frame and paints each item with it, so an item costs no look-up at all. No transitions or animations (they need an id); `state` only decides whether the style's cursor applies (`DSS_HOVER`).

## `daomaiui.theme.style`

- `UiStyle.set_font(font_id: int, font_pt: int)` — Text font from the next frame on: id 0 is the built-in bitmap font, >= 1 a face registered with `dui_fonts_load_file`; `font_pt` is its size (TrueType: typographic points).
- `UiStyle.set_fonts_px(font_id: int, bold_id: int, body_pt: int)` — [ONO-0403] Body face, semibold face and the body size in points that are pixels at 100 % (the kit look's text sizes are given that way: 14 means 14 px at 100 %, as in CSS). From the next frame on.
- `UiStyle.shadow_copy(which: int) -> list[int]` — [ONO-0403] A copy of shadow preset `which`: 1 small, 2 modal, 3 popup, 4 tile hover, 5 toast, 6 knob (DUI_SHADOW_* in dui_ui).
- `UiStyle.set_dark()` — Apply the built-in dark palette.
- `UiStyle.set_light()` — Apply the built-in light palette.

## `daomaiui.theme.viewphone`

- `dui_viewphone_palette_light() -> ViewphonePalette` — The light ViewPhone palette.
- `dui_viewphone_palette_dark() -> ViewphonePalette` — The dark ViewPhone palette.
- `dui_viewphone_style(p: ViewphonePalette) -> UiStyle` — [ONO-0403] A complete `UiStyle` in the ViewPhone look from palette `p`: the classic fields mapped as PAINT_NOTES.md 7.3 says, every kit token copied, `kit_look` on. Fonts are not known here: install them with `style.set_fonts_px(regular_id, semibold_id, 14)` (or keep the built-in bitmap font).
- `dui_viewphone_light() -> UiStyle` — [ONO-0403] The light ViewPhone look as a complete `UiStyle`.
- `dui_viewphone_dark() -> UiStyle` — [ONO-0403] The dark ViewPhone look as a complete `UiStyle`.

## `daomaiui.theme.widgets`

- `dsh_label(ui: Ui, text: str, cls: str = "")` — `ui.label` (one line; a text with "\\n" stays stock). Type `label`.
- `dsh_button(ui: Ui, label: str, cls: str = "") -> bool` — `ui.button`. Type `button` (the kit's buttons share it).
- `dsh_small_button(ui: Ui, label: str, cls: str = "") -> bool` — `ui.small_button`. Type `small-button`.
- `dsh_text_button(ui: Ui, label: str, cls: str = "") -> bool` — `ui.text_button` (a link). Type `text-button`.
- `dsh_checkbox(ui: Ui, label: str, checked: bool, cls: str = "") -> bool` — `ui.checkbox`. Type `checkbox`, part `checkbox::indicator` (`:checked`).
- `dsh_radio(ui: Ui, label: str, current: int, value: int, cls: str = "") -> int` — `ui.radio`. Type `radio`, part `radio::indicator` (`:checked`).
- `dsh_collapsing(ui: Ui, label: str, cls: str = "") -> bool` — `ui.collapsing` (same open state, kept under the same id). Type `collapsing`, `:checked` and `:on` while open; `color` is the text and the chevron.
- `dsh_selectable(ui: Ui, label: str, selected: bool, cls: str = "") -> bool` — `ui.selectable` (as wide as the layout; rows touch). Type `selectable`, `:checked` while selected.
- `dsh_slider(ui: Ui, label: str, value: int, lo: int, hi: int, cls: str = "") -> int` — `ui.slider` (same keys and dragging; the label to the right). Type `slider`, parts `slider::groove`, `slider::fill`, `slider::handle`.
- `dsh_progress(ui: Ui, value: int, total: int, cls: str = "")` — `ui.progress` (no text when styled). Type `progress`, part `progress::chunk`.
- `dsh_separator(ui: Ui, cls: str = "")` — `ui.separator`. Type `separator`: its `height` (a row: `width`) and box; the default is the stock 1 px rule.
- `dsh_tooltip(ui: Ui, text: str, cls: str = "") -> bool` — `ui.tooltip`. Type `tooltip` (box, `color`, font, padding; painted above everything like the core's own).
- `dsh_tooltip_after(ui: Ui, text: str, delay_ms: int, cls: str = "") -> bool` — `ui.tooltip_after`. Type `tooltip`. The box appears where the core's would (near the pointer, kept on the surface).
- `dsh_text_edit(ui: Ui, label: str, text: str, cls: str = "") -> str` — `ui.text_edit` (same editing, keys and results). Type `text-edit` (`:hover :focus :disabled`; `width`, padding, font, `color`), parts `text-edit::selection` (`background`), `text-edit::caret` (`background`), `text-edit::placeholder` (`color`, with a hint).
- `dsh_text_edit_ex(ui: Ui, label: str, text: str, hint: str, lead_pt: int, cls: str = "") -> str` — `ui.text_edit_ex` (a hint, room for a leading icon). Type `text-edit`, as `dsh_text_edit`.
- `dsh_begin_popup(ui: Ui, name: str, cls: str = "") -> bool` — `ui.begin_popup`. Type `popup` (the panel: background, border, radius, shadow, opacity / transform / animation over the content; `padding-left` insets the content on every side). Close with `dsh_end_popup`.
- `dsh_end_popup(ui: Ui)` — Close `dsh_begin_popup` (or a styled combo list).
- `dsh_combo(ui: Ui, label: str, current: int, items: list[str], cls: str = "") -> int` — `ui.combo` (same keys, popup and result). Type `combo` (`:hover :pressed :focus :disabled`, `:on` / `:checked` while the list is open; `width`, padding, font, `color` of the value), part `combo::arrow` (`color` of the chevron), the list `combo::popup` (its panel) and `combo::item` (a row: `:hover`, `:checked` for the current item).
- `dsh_begin_scroll(ui: Ui, label: str, w_pt: int, h_pt: int, cls: str = "")` — `ui.begin_scroll` (the same area, offsets and input). Close with `dsh_end_scroll(ui, cls)`; its scroll bars are the parts `scroll-area::scroll-bar` (the track) and `scroll-area::scroll-bar::handle` (the thumb; `:hover`, `:pressed`).
- `dsh_end_scroll(ui: Ui, cls: str = "")` — `ui.end_scroll` with the bars painted by the sheet (see `dsh_begin_scroll`); the stock bars when no rule styles them.
- `dui_sheet(dark: bool = False) -> str` — A complete style sheet for the stock widgets of this module, light or `dark` (the palette of `dk_sheet_vars`); also `app-window` (the window background) and `toggle` (`dss_toggle`).
- `dui_all_sheets(dark: bool = False) -> str` — Every style sheet the toolkit ships, light or `dark`, in the order they are meant to be loaded: the core group (`dk_sheet`, `dcl_sheet`, `dui_sheet`), then `din_sheet`, `dvw_sheet`, `dct_sheet`, `ddl_sheet`, and last the core palette (`dk_sheet_vars`) again, so that the variables an application reads (`dss_var`, `dss_style_from_sheet`) or uses in a sheet of its own loaded afterwards are the palette of DESIGN.md 3.13. dss_clear() dss_load(dui_all_sheets(dark)) dss_load(my_sheet) # optional dss_style_from_sheet(ui) # ui.style follows the sheet
