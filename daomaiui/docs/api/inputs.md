# `daomaiui.inputs` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.inputs.calendar`

- `din_cal_day_enabled(o: DinCalOpts, dt: int) -> bool` — Whether `dt` can be selected under `o`'s limits.
- `din_cal_grid_start(year: int, month: int, week_start: int) -> int` — The first date of the 6 x 7 grid that shows `month`.
- `din_calendar(ui: Ui, label: str, date: int, o: DinCalOpts, cls: str = "") -> int` — A month calendar (QCalendarWidget): `day = din_calendar(ui, "##c", day, o)`. A header with the month and buttons for the previous / next month and year, a weekday row (from `o.week_start`), a 6 x 7 grid of days with `o.today` marked, the selected day filled, days outside `o.lo .. o.hi`, in `o.disabled` or (with `o.disable_weekends`) on a weekend faded and not selectable, optional ISO week numbers. Mouse: click a day (one of a neighbouring month too). Keyboard while focused: arrows move a cursor by a day or a week, PageUp/PageDown by a month (with Ctrl or Shift by a year), Home/End to the month's first / last day, Enter or Space selects. With `o.range_mode` two picks set `o.range_a .. o.range_b` (shown as a band). `o.picked` is True on the frame a day was chosen; the returned date is the last day picked.

## `daomaiui.inputs.combo_edit`

- `din_combo_edit(ui: Ui, label: str, text: str, le: DinLineOpts, co: DinCompleterOpts, cls: str = "") -> str` — An editable combo box (QComboBox, editable): a line edit with a drop-down button. The button (or Down) lists every item; typing filters the list (`co.mode`, usually DIN_FILTER_CONTAINS) and completes inline; Up/Down, Enter, click and Escape as `din_completer`. Any text may be entered, not only an item.

## `daomaiui.inputs.completer`

- `din_filter(items: list[str], text: str, mode: int) -> list[int]` — Indices of the items that match `text` (ASCII letters compared without case): DIN_FILTER_PREFIX, items that start with it; DIN_FILTER_CONTAINS, items that contain it. An empty text matches every item.
- `din_completer(ui: Ui, label: str, text: str, le: DinLineOpts, co: DinCompleterOpts, cls: str = "") -> str` — A `din_line_edit` (options `le`) with completion from `co.items` (QCompleter): typing completes inline (the added part selected, so the next key replaces it and Backspace removes it) and opens a popup of the matches (`co.mode`: prefix or substring, ASCII case ignored, the matched part underlined). Up/Down move through the rows, Enter or a click takes one (`co.accepted`, `co.accepted_index`), Escape closes the popup and leaves the field focused.

## `daomaiui.inputs.date_edit`

- `din_datetime_clamp(v: int, o: DinDateOpts, has_date: bool, has_time: bool) -> int` — Clamp the enabled date and time components to the corresponding ranges in the options.
- `din_date_edit(ui: Ui, label: str, date: int, o: DinDateOpts, cls: str = "") -> int` — A date field (QDateEdit) on a packed date (yyyymmdd): `d = din_date_edit(ui, "Due", d, o)`. Format `o.fmt` (default "dd/MM/yyyy"; "yyyy-MM-dd", "d MMM yyyy", ...). The field is made of sections: click one or move with Left/Right (Home/End; typing a separator moves on); Up/Down step it (PageUp/PageDown by 10; the wheel while hovered and focused), wrapping inside the section; digits type it, moving on when it is full. The value is kept in `o.lo .. o.hi` and the day in its month. The calendar button (or Alt+Down) opens a `din_calendar` popup with `o.cal`'s options; picking a day closes it. A date of 0 shows `o.cal.today` (or 2000-01-01).
- `din_time_edit(ui: Ui, label: str, secs: int, o: DinDateOpts, cls: str = "") -> int` — A time field (QTimeEdit) on seconds since midnight; format `o.fmt` (default "HH:mm"; "HH:mm:ss", "h:mm AP"). Range `o.tlo .. o.thi`. Editing as `din_date_edit`; no popup.
- `din_datetime_edit(ui: Ui, label: str, value: int, o: DinDateOpts, cls: str = "") -> int` — A date-and-time field (QDateTimeEdit) on a packed date-time (din_datetime(date, secs)); format `o.fmt` (default "dd/MM/yyyy HH:mm"). The date is kept in `o.lo .. o.hi`, the time of day in `o.tlo .. o.thi`. Editing and the popup as `din_date_edit`.

## `daomaiui.inputs.date_time`

- `din_is_leap(y: int) -> bool` — Return whether the year is a Gregorian leap year.
- `din_days_in_month(y: int, m: int) -> int` — Return the length of the given month, accounting for leap years.
- `din_date(y: int, m: int, d: int) -> int` — Encode year, month and day as `YYYYMMDD`.
- `din_date_y(dt: int) -> int` — Extract the year from a packed date.
- `din_date_m(dt: int) -> int` — Extract the month from a packed date.
- `din_date_d(dt: int) -> int` — Extract the day of the month from a packed date.
- `din_date_valid(dt: int) -> bool` — Check that the packed date is a valid calendar date in years 1–9999.
- `din_days_from_civil(y: int, m: int, d: int) -> int` — Days from 1970-01-01 to the date (y >= 1).
- `din_date_to_days(dt: int) -> int` — Convert a packed date to the civil day counter.
- `din_days_to_date(n: int) -> int` — The packed date `n` days after 1970-01-01.
- `din_weekday(dt: int) -> int` — 0 = Monday .. 6 = Sunday.
- `din_iso_week(dt: int) -> int` — ISO 8601 week number (1..53): the week of the year that holds its Thursday.
- `din_add_days(dt: int, k: int) -> int` — Return the date offset by the given number of days.
- `din_add_months(dt: int, k: int) -> int` — `k` months later (earlier for k < 0); the day is clamped to the length of the month (31 Jan + 1 month = 28/29 Feb).
- `din_add_years(dt: int, k: int) -> int` — Return the date offset by the given number of years using month arithmetic.
- `din_date_clamp(dt: int, lo: int, hi: int) -> int` — `dt` limited to lo..hi (0 for an open end).
- `din_days_between(a: int, b: int) -> int` — Return the signed number of days from `a` to `b`.
- `din_time(h: int, m: int, s: int) -> int` — Convert hours, minutes and seconds to seconds since midnight.
- `din_datetime(dt: int, secs: int) -> int` — Combine the packed date and seconds since midnight into one integer.
- `din_datetime_date(v: int) -> int` — Extract the packed date from a date-time integer.
- `din_datetime_secs(v: int) -> int` — Extract seconds since midnight from a date-time integer.
- `din_month_name(m: int) -> str` — Return the English month name, or an empty string for an out-of-range month.
- `din_month_short(m: int) -> str` — Return the first three letters of the month name.
- `din_weekday_short(wd: int) -> str` — Return the abbreviated weekday, wrapping the index modulo seven.
- `DinDateFmt.parse(fmt: str)` — Replace the current format with parsed date and time sections.
- `DinDateFmt.count() -> int` — Return how many sections the format contains.
- `DinDateFmt.sections() -> list[int]` — Token indices of the editable sections, in order.
- `din_section_value(kind: int, dt: int, secs: int) -> int` — The number a section shows (AM/PM: 0 or 1).
- `din_section_text(kind: int, pad: int, lit: str, dt: int, secs: int) -> str` — Render one literal, calendar or clock section of a format.
- `din_format_datetime(fmt: str, dt: int, secs: int) -> str` — `dt` (packed date) and `secs` (time of day) written with `fmt`.
- `din_format_date(fmt: str, dt: int) -> str` — Format a packed date using the supplied pattern.
- `din_format_time(fmt: str, secs: int) -> str` — Format seconds since midnight using the supplied pattern.
- `din_section_set(kind: int, v: int, dt: int, secs: int) -> int` — The date-time (packed, din_datetime) with the section `kind` set to `v`; the day is clamped to the month. `v` must be in the section's range (din_section_range).
- `din_section_range(kind: int, dt: int) -> int` — lo * 10000 + hi of a section's values (the day: of dt's month).
- `din_parse_datetime(fmt: str, text: str) -> int` — `text` read with `fmt`: the packed date-time (din_datetime; a format without a date gives 1970-01-01), or -1 when it does not match or is not a real date.
- `din_parse_date(fmt: str, text: str) -> int` — The packed date of `text` read with `fmt`, or -1.

## `daomaiui.inputs.font_combo`

- `din_font_combo(ui: Ui, label: str, current: int, names: list[str], font_ids: list[int], cls: str = "") -> int` — A font chooser (QFontComboBox): a drop-down of `names`, each drawn in its own face when `font_ids[i]` is registered (dui_fonts; 0 or an unknown id: the current font). Returns the selected index. Click (or Enter/Space, Alt+Down) opens the list; Up/Down step through the fonts while closed and move the highlight while open; Enter or a click selects; Escape or a press outside closes.

## `daomaiui.inputs.key_sequence`

- `din_key_name(key: int) -> str` — Name of a DUI_KEY_* / letter / digit key as shortcuts write it.
- `din_key_text(key: int, mods: int) -> str` — "Ctrl+Shift+K": the modifiers (Ctrl, Alt, Shift, Meta) then the key.
- `din_key_parse(s: str) -> int` — A shortcut text back to key * 16 + modifiers (-1 if unknown).
- `din_key_sequence(ui: Ui, label: str, seq: str, cls: str = "") -> str` — A shortcut recorder (QKeySequenceEdit): while focused it shows "Press a shortcut" and the next key pressed, with its modifiers, becomes the value ("Ctrl+Shift+K", see din_key_text); Backspace or Delete without modifiers clears it, Escape leaves without a change, Tab moves on. The clear button empties it.

## `daomaiui.inputs.line_edit`

- `DinPattern.compile(p: str)` — Compile pattern text for subsequent matching.
- `DinPattern.matches(t: int, cp: int) -> bool` — Code point `cp` is in the class of token `t`.
- `DinPattern.state_of(text: str) -> int` — DIN_STATE_* of `text` against the compiled pattern.
- `din_pattern_state(pattern: str, text: str) -> int` — DIN_STATE_* of `text` for `pattern` (see the pattern engine above): `din_pattern_state("[A-Z]{2}\\d{3,4}", "AB12")` is intermediate, "AB123" acceptable, "A1" invalid. A character-class validator is the pattern `[...]*` (or `[...]{0,n}`).
- `din_line_validate(o: DinLineOpts, text: str) -> int` — DIN_STATE_* of `text` under the validator chosen in `o`.
- `DinMask.parse(mask: str, blank: str)` — Parse the mask and select its placeholder character.
- `DinMask.size() -> int` — Return the number of positions in the parsed mask.
- `DinMask.required(i: int) -> bool` — Return whether mask position `i` requires a character.
- `DinMask.fits(i: int, cp: int) -> bool` — Test whether a Unicode code point fits mask position `i`.
- `DinMask.blank_text() -> str` — Generate the initial mask text with literals and placeholders.
- `DinMask.is_shaped(text: str) -> bool` — `text` already has the mask's shape (one code point per position, literals in place, each input position blank or fitting).
- `DinMask.type_char(text: str, pos: int, cp: int) -> bool` — Type `cp` with the caret at `pos`: it fills the next input position if it fits there; a separator character jumps past the next literal equal to it (typing "." in an address moves on to the next group); anything else is refused (returns False, nothing changes). Result in `r_text`, `r_pos`.
- `DinMask.type_text(text: str, pos: int, s: str) -> int` — `type_char` for every code point of `s` (a paste); characters that fit nowhere are dropped. Returns how many were taken.
- `DinMask.erase(text: str, a: int, b: int) -> str` — Blank every input position in [a, b).
- `DinMask.back(text: str, pos: int)` — Backspace at `pos`: blank the input position before the caret (literals are stepped over) and put the caret there.
- `DinMask.forward(text: str, pos: int)` — Delete at `pos`: blank the next input position; the caret stays.
- `DinMask.complete(text: str) -> bool` — Every required position is filled.
- `DinMask.stripped(text: str) -> str` — The text without blanks (Qt's `text()`), literals kept.
- `DinMask.normalize(text: str) -> str` — `text` in the mask's shape: as is when it has it already, else typed into an empty mask character by character ("192.168.1.1" becomes "192.168.1__.1__" for "000.000.000.000").
- `din_mask_normalize(mask: str, text: str) -> str` — `text` shaped by `mask` (see DinMask.normalize).
- `din_mask_text(mask: str, value: str) -> str` — The value of a masked field without its blank characters.
- `din_mask_complete(mask: str, value: str) -> bool` — Validate that the value fills all required positions of the supplied mask.
- `din_icon(ui: Ui, kind: int, cx: int, cy: int, size: int, color: int, bg: int)` — Icon `kind` centred on (cx, cy), `size` across, all 24.8: the DK_ICON_* of dui_kit plus DIN_ICON_*; `bg` is the colour under it (the eye is cut out of it).
- `din_line_edit(ui: Ui, label: str, text: str, o: DinLineOpts, cls: str = "") -> str` — Render and process a single-line text field. Set `o.centered = True` to center text and placeholders that fit inside the field. Longer text scrolls horizontally.

## `daomaiui.inputs.numbers`

- `din_strip_sep(s: str, sep: str) -> str` — `s` without the thousands separator `sep` (one code point).
- `din_format_int(v: int, thousands: bool) -> str` — `v` in decimal; with `thousands`, groups of three digits separated by ",".
- `din_format_fixed(scaled: int, decimals: int, thousands: bool) -> str` — A fixed-point number (`scaled` = value * 10^decimals) as text with exactly `decimals` digits after the point.
- `din_float_to_fixed(x: float, decimals: int) -> int` — `x` * 10^decimals rounded half away from zero.
- `din_fixed_to_float(scaled: int, decimals: int) -> float` — Convert a scaled integer to a floating-point value using the specified number of decimal places.
- `din_parse_int(s: str) -> int` — The whole number in `s` (optional sign, digits); 0 when there are no digits. Use the validators to know whether the text is a number.
- `din_parse_fixed(s: str, decimals: int) -> int` — The number in `s` ("-12.5") as value * 10^decimals; extra decimals are cut.
- `din_validate_int(text: str, lo: int, hi: int) -> int` — DIN_STATE_* of `text` as a whole number in [lo, hi]: empty or a lone sign is intermediate; anything but an optional sign and digits is invalid; a number out of range is intermediate when more digits could bring it into range (10..99 and "5"), invalid when they cannot (0..255 and "300").
- `din_validate_real(text: str, lo: float, hi: float, decimals: int) -> int` — DIN_STATE_* of `text` as a number in [lo, hi] with at most `decimals` digits after the point ("." is the decimal point). Same range rules as `din_validate_int`; more decimals than allowed is invalid.

## `daomaiui.inputs.pin_input`

- `din_pin_input(ui: Ui, label: str, code: str, n: int, secret: bool, cls: str = "") -> str` — `n` boxes for a one-time code or PIN: `pin = din_pin_input(ui, "PIN", pin, 6, True)`. Digits fill the boxes left to right (the focus marks the next box); Backspace empties the last filled one; a paste fills from the start with the digits it holds. `secret` shows dots. `ui.last.submitted` is True on the frame the last box was filled.

## `daomaiui.inputs.sheet`

- `din_sheet(dark: bool = False) -> str` — The style sheet of the input widgets of this module (every type and part listed in docs/css_types_inputs.md), light or `dark`. `dss_load(din_sheet())`; the colours are `--din-*` variables, so an application can load its own `:root` after it.
- `din_sheet_dark() -> str` — The same sheet in dark colours: `din_sheet(True)` (kept for older callers).

## `daomaiui.inputs.spin`

- `din_hold_steps(ui: Ui, bid: int, flags: int, accel: bool) -> int` — Press-and-hold auto-repeat of the button `bid` whose `_din_btn_hit` flags are given: 1 step on the press, then after `_DIN_HOLD_DELAY_MS` one step every `_DIN_HOLD_MS` while held. With `accel` the interval shrinks to 20 ms over the first 15 repeats and, after 40 repeats, every repeat is 10 steps. Asks for the frame of the next repeat.
- `din_spin_int(ui: Ui, label: str, value: int, o: DinSpinOpts, cls: str = "") -> int` — A whole-number spin box (QSpinBox): `n = din_spin_int(ui, "Count", n, o)`. Type a number (it is validated as typed: refused when it cannot be in `o.lo .. o.hi`, amber while it is not yet; Enter clamps what was typed), or step it: Up/Down by `o.step`, PageUp/PageDown by `o.page_step`, the wheel while hovered (and focused, unless `o.wheel_needs_focus` is False), and the two arrow buttons, which repeat while held (faster with `o.accel`). `o.wrap` goes from one end to the other. `o.prefix` / `o.suffix` are shown around the number, `o.thousands` groups its digits, `o.special_text` stands for the minimum. The label is drawn to the right.
- `din_spin_float(ui: Ui, label: str, value: float, o: DinSpinOpts, cls: str = "") -> float` — A real-number spin box (QDoubleSpinBox) with `o.decimals` digits after the point, range `o.flo .. o.fhi` and step `o.fstep`; otherwise as `din_spin_int`. Values are handled in fixed point, so stepping 0.1 ten times gives exactly 1.0 and the value returned is unchanged (the same float) until the user changes it.

## `daomaiui.inputs.tag_input`

- `din_tag_input(ui: Ui, label: str, tags: list[str], o: DinTagOpts, cls: str = "") -> list[str]` — Tags as chips followed by a text entry: `tags = din_tag_input(ui, "Labels", tags, o)`. Typing goes to the entry; Enter or a comma makes it a tag (trimmed, not empty, not a duplicate with `o.unique`, at most `o.max_tags`); Backspace on an empty entry removes the last tag; a chip's x removes it; a paste with commas adds several. The field grows to as many rows as the chips need. Returns the tags as a new list (a borrowed list cannot be handed back); `o.changed` tells whether they changed.

## `daomaiui.inputs.text_area`

- `DinTextDoc.set_text(s: str)` — Replace the whole text (caret at the start, no undo history).
- `DinTextDoc.append_line(s: str)` — Add a line at the end (building a large document; no undo).
- `DinTextDoc.text() -> str` — Return the document as newline-separated text.
- `DinTextDoc.line_count() -> int` — Return the number of document lines.
- `DinTextDoc.line(i: int) -> str` — Read the text of line `i`.
- `DinTextDoc.begin_batch()` — Clear change and movement flags before handling a new input batch.
- `DinTextDoc.has_selection() -> bool` — Return whether the selection endpoints differ.
- `DinTextDoc.sel_l0() -> int` — Return the starting line of the ordered selection.
- `DinTextDoc.sel_c0() -> int` — Return the starting column of the ordered selection.
- `DinTextDoc.sel_l1() -> int` — Return the ending line of the ordered selection.
- `DinTextDoc.sel_c1() -> int` — Return the ending column of the ordered selection.
- `DinTextDoc.range_text(l0: int, c0: int, l1: int, c1: int) -> str` — Return text between the supplied line and column endpoints.
- `DinTextDoc.selected_text() -> str` — Return the selected text.
- `DinTextDoc.move_to(l: int, c: int, extend: bool)` — Caret to (l, c), clamped; `extend` keeps the anchor.
- `DinTextDoc.select_all()` — Select the entire document.
- `DinTextDoc.select_word(l: int, c: int)` — Double click: the word at (l, c) (words as for Ctrl+Left/Right).
- `DinTextDoc.select_line(l: int)` — Triple click: the whole line, with its line break.
- `DinTextDoc.insert_text(s: str, typing: bool)` — Insert `s` at the caret, replacing the selection; one undo step (consecutive typing merges into one). Tabs become four spaces, other control characters are dropped.
- `DinTextDoc.delete_selection() -> bool` — Delete the current selection and return whether anything was selected.
- `DinTextDoc.backspace(word: bool)` — Delete the selection or the preceding character or word.
- `DinTextDoc.delete_forward(word: bool)` — Delete the selection or the following character or word.
- `DinTextDoc.indent(back: bool)` — Tab / Shift+Tab: without a selection Tab inserts spaces to the next multiple of four; Shift+Tab, or Tab with a selection, (un)indents every line touched by four spaces. One undo step.
- `DinTextDoc.undo()` — Undo the latest edit group.
- `DinTextDoc.redo()` — Redo the most recent undone edit group.
- `DinTextDoc.can_undo() -> bool` — Return whether the undo history has an entry.
- `DinTextDoc.can_redo() -> bool` — Return whether the redo history has an entry.
- `din_wrap_starts(s: str, font: int, w: int) -> list[int]` — Start index of every row of line `s` wrapped to `w` pixels: after a run of spaces when the row has one (the spaces stay at the end of the row), else between code points. Always starts with 0.
- `din_text_area(ui: Ui, label: str, doc: DinTextDoc, o: DinAreaOpts, cls: str = "") -> bool` — A multi-line text editor over `doc` (see DinTextDoc for the storage and its costs). Returns True on the frames the text changed (also `o.changed`, `ui.last.changed`). Mouse: click places the caret, drag selects (the view scrolls while the pointer is held above or below it), double click selects a word, triple click a line, Shift+click extends. Keys: arrows (Ctrl: by word), Home/End (of the visual row; Ctrl: of the document), PageUp/PageDown, Shift extends; Backspace/Delete (Ctrl: a word), Enter, Ctrl+A/C/X/V, Ctrl+Z, Ctrl+Y / Ctrl+Shift+Z; Tab indents when `o.tab_indent`, else moves the focus; Escape leaves. The wheel scrolls; the bar at the right can be dragged. `o.wrap` wraps at the view width, else the view scrolls horizontally; the caret is kept visible after every key and click. `ui.last` is the whole area.

Set `DinAreaOpts.pad_x_pt` and `pad_y_pt` independently to set the text insets in points. Use `-1` (the default) on either axis to keep the existing style inset. The text, caret and scrolling use the same insets. The focus halo follows `UiStyle` or the stylesheet's `text-area:focus` outline.
