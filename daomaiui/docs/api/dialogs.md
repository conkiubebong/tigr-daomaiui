# `daomaiui.dialogs` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.dialogs.about`

- `ddl_about_open(ui: Ui, id: str)` — Open the About dialog with the given ID.
- `ddl_about(ui: Ui, id: str, name: str, version: str, text: str, links: list[str], icon_image: int, cls: str = "") -> int` — An about box: an icon area (image `icon_image` of the application's `UiImages`, or when 0 a painted tile with the first letter of `name`), the application `name`, its `version`, a wrapped `text`, and a link button per entry of `links` (the labels; the application opens the addresses). Returns DDL_RES_LINK + i on the frame link i is clicked (the box stays open), Close when it is closed, else 0.

## `daomaiui.dialogs.color`

- `ddl_hsv_pack(h: int, s: int, v: int) -> int` — H (0..359 degrees), S and V (0..255) in one int.
- `ddl_hsv_h(p: int) -> int` — Read the hue component from packed HSV.
- `ddl_hsv_s(p: int) -> int` — Read the saturation component from packed HSV.
- `ddl_hsv_v(p: int) -> int` — Read the value component from packed HSV.
- `ddl_rgb_to_hsv(argb: int) -> int` — The HSV of the colour's RGB (alpha ignored), packed with `ddl_hsv_pack`: hue 0..359 degrees (0 for greys), saturation and value 0..255. Pure integer arithmetic, rounded to nearest.
- `ddl_hsv_to_rgb(h: int, s: int, v: int) -> int` — The opaque colour 0xFFRRGGBB of H (degrees, any int: taken modulo 360), S and V (0..255, clamped).
- `ddl_color_hex(argb: int, with_alpha: bool) -> str` — "#RRGGBB", or "#AARRGGBB" with `with_alpha`.
- `ddl_color_parse_hex(s: str) -> int` — The colour of "#RGB", "#RRGGBB" or "#AARRGGBB" (the # is optional, case does not matter) as 0xAARRGGBB (opaque unless 8 digits), or -1.
- `ddl_color_set(st: DdlColor, argb: int)` — Make `argb` the colour; the HSV follows (the hue and the saturation stay when the colour is grey or black).
- `ddl_color_set_hsv(st: DdlColor, h: int, s: int, v: int)` — Make the colour of H, S, V (keeping the alpha); RGB follows.
- `ddl_color_set_alpha(st: DdlColor, a: int)` — Replace the alpha channel, clamped to 0–255.
- `ddl_color_remember(st: DdlColor, argb: int)` — Put `argb` first in the recent colours (at most 10, no duplicates).
- `ddl_color_open(ui: Ui, id: str, st: DdlColor, initial: int)` — Open the colour dialog `id` on `initial` (0xAARRGGBB).
- `ddl_color_basic(i: int) -> int` — The i-th colour of the basic row.
- `ddl_color_picker_width(ui: Ui) -> int` — Pixels `ddl_color_picker` takes in its natural layout (`w_pt` 0) at the current scale and spacing, alpha bar or not.
- `ddl_color_picker(ui: Ui, label: str, st: DdlColor, show_alpha: bool, cls: str = "", w_pt: int = 0) -> bool` — The embeddable colour picker (no dialog chrome): a saturation / value square with a hue bar, optionally an alpha bar over a checker pattern, old / new preview, fields for R, G, B, H, S, V (A) and hex, a row of basic colours and a row of recent colours. All of them edit `st` and keep each other consistent. Mouse (drag in the square and the bars), keyboard (Tab to a square or bar and the arrow keys, Shift for bigger steps). `label` scopes the ids. Returns True on the frames the colour changed. [ONO-0479] Width: `w_pt` 0 is the natural layout (about 450 pt at the stock spacing; `ddl_color_picker_width(ui)` gives it in pixels). A `w_pt` > 0 is the most the picker may take: when the natural layout is wider, the square shrinks first (down to 120 pt, the fields staying at its right); below that the preview and the fields go under the square, which takes the width less its hue bar (176 pt at most), and the fields narrow. The swatch rows wrap to as many swatches as fit. Down to `DDL_COLOR_PICKER_MIN_PT` (180 pt) everything fits in `w_pt`; a smaller value lays out as that minimum. A `w_pt` at least the natural width gives the natural layout, pixel for pixel.
- `ddl_color(ui: Ui, id: str, st: DdlColor, title: str, show_alpha: bool, cls: str = "") -> int` — The colour dialog (QColorDialog): `ddl_color_picker` with OK and Cancel. OK keeps `st.argb` (and puts it first in `st.recent`); Cancel, Escape and the header button restore the colour the dialog was opened with. Returns OK, Cancel or 0.

## `daomaiui.dialogs.error_log`

- `ddl_error_log_hidden(st: DdlErrorLog, message: str) -> bool` — True when `message` was dismissed with "show this message again" switched off.
- `ddl_error_log_post(ui: Ui, id: str, st: DdlErrorLog, message: str) -> bool` — Report `message` (QErrorMessage::showMessage): shown at once, or queued behind the one on screen; ignored (False) when the user switched it off before. Returns True when it will be shown.
- `ddl_error_log(ui: Ui, id: str, st: DdlErrorLog, title: str, cls: str = "") -> int` — The error message dialog: shows `st.current` (an error icon, a Close button and the check box "Show this message again", ticked at first). Closing with the box cleared remembers the message in `st.hidden`; then the next queued message follows. Returns Close on the frame a message is closed, else 0. Call every frame.

## `daomaiui.dialogs.files`

- `ddl_files_join(path: str, sep: str, name: str) -> str` — `name` inside the folder `path`.
- `ddl_files_is_root(path: str, sep: str) -> bool` — Return whether the path represents a filesystem root for the supplied separator.
- `ddl_files_parent(path: str, sep: str) -> str` — The folder that contains `path` (a root is its own parent).
- `ddl_files_parts(path: str, sep: str) -> list[str]` — The non-empty names between the separators of `path`.
- `ddl_files_segments(path: str, sep: str) -> list[str]` — The labels of the clickable segments of the path bar: "/" for a root of a posix path, "C:" for a drive, then one per folder.
- `ddl_files_segment_path(path: str, sep: str, i: int) -> str` — The folder that segment `i` of `ddl_files_segments` stands for.
- `ddl_files_size_text(n: int) -> str` — A file size for the details view: "812 B", "1.5 KB", "3.2 MB".
- `ddl_files_ext_match(name: str, exts: str) -> bool` — Whether the file `name` is in the extension list `exts` ("png;jpg"; "" or "*" is every file; the match ignores case).
- `ddl_files_first_ext(exts: str) -> str` — The first extension of `exts` ("png;jpg" gives "png"); "" for all.
- `ddl_files_add_place(st: DdlFiles, label: str, path: str)` — A shortcut of the places column (Home, Documents, a drive...).
- `ddl_files_add_filter(st: DdlFiles, label: str, exts: str)` — A file type of the filter box: `label` ("Images") and the extension list `exts` ("png;jpg;gif"; "" for every file).
- `ddl_files_begin_entries(st: DdlFiles, path: str)` — The application starts giving the entries of the folder `path` (the answer to a request, or an update of the current folder: the selection is kept when the folder is the same).
- `ddl_files_add(st: DdlFiles, name: str, is_dir: bool, size: int, modified: str)` — One entry of the folder (between begin and end).
- `ddl_files_end_entries(st: DdlFiles)` — All the entries were given.
- `ddl_files_take_request(st: DdlFiles) -> int` — The request the dialog made this frame (DDL_FREQ_*; 0 for none); it is cleared. Read `st.req_path` / `st.req_name` for its details.
- `ddl_files_open(ui: Ui, id: str, st: DdlFiles, mode: int, folder: str, name: str, multi: bool)` — Open the file dialog `id` (the same id as the `ddl_file_open` / `ddl_file_save` / `ddl_folder` call): `mode` is DDL_FMODE_*, `folder` the folder to start in, `name` the initial file name (save), `multi` allows several files (open). The dialog asks for the entries of `folder` with a GO request.
- `ddl_files_count(st: DdlFiles) -> int` — Return the number of accepted file-dialog results.
- `ddl_files_update_order(st: DdlFiles)` — Make `st.order` the entry numbers shown, in the order shown: the folders first, then the files that match the type filter, sorted by the chosen column (cached until the entries, the sorting or the filter change).
- `ddl_files_selected_names(st: DdlFiles) -> list[str]` — Return names for the currently selected rows that are still valid.
- `ddl_file_open(ui: Ui, id: str, st: DdlFiles, title: str, cls: str = "") -> int` — The Open File dialog (QFileDialog::getOpenFileName / getOpenFileNames): places, a path bar, the entries as a list or with details (click a header to sort), a name field, a type filter. Folders open on a double click or Enter; `st.multi` allows Ctrl / Shift selection. Returns OK (the full paths are `st.results`), Cancel or 0.
- `ddl_file_save(ui: Ui, id: str, st: DdlFiles, title: str, cls: str = "") -> int` — The Save File dialog: as `ddl_file_open`, with a name to type, New folder, the first extension of the chosen type added to a name that has none, and a confirmation when the file exists. Returns OK, Cancel or 0.
- `ddl_folder(ui: Ui, id: str, st: DdlFiles, title: str, cls: str = "") -> int` — The Choose Folder dialog: only folders are listed; OK chooses the selected folder (or the current one when none is selected), a double click enters a folder. Returns OK, Cancel or 0.
- `ddl_fakefs_add(fs: DdlFakeFs, parent: str, name: str, is_dir: bool, size: int, modified: str)` — Add a file or directory record to the in-memory filesystem fixture.
- `ddl_fakefs_has_folder(fs: DdlFakeFs, path: str) -> bool` — Return whether a directory exists in the in-memory filesystem fixture.
- `ddl_fakefs_populate(fs: DdlFakeFs, st: DdlFiles, path: str)` — Give the dialog the entries of `path`.
- `ddl_fakefs_serve(fs: DdlFakeFs, st: DdlFiles) -> int` — Take the dialog's request and carry it out; returns the request.
- `ddl_fakefs_demo() -> DdlFakeFs` — A small tree: /home/user with Documents, Pictures (40 images, to scroll) and Music, a few files, and a mix of upper and lower case.
- `ddl_files_demo_setup(st: DdlFiles)` — Places and filters that go with `ddl_fakefs_demo`.

## `daomaiui.dialogs.font`

- `ddl_font_clear(st: DdlFont)` — Forget the families.
- `ddl_font_add_family(st: DdlFont, name: str, regular_id: int, bold_id: int, italic_id: int)` — Offer a family: `regular_id`, `bold_id`, `italic_id` are font registry ids (0: the built-in font), -1 where there is no such face.
- `ddl_font_from_registry(st: DdlFont, names: list[str])` — Offer the built-in bitmap font and every face of the font registry (`dui_fonts`) as a family with a regular style only; `names[i]` names registry id i + 1 ("Font N" where `names` is shorter).
- `ddl_font_face(st: DdlFont) -> int` — The registry id of the chosen face (0: built-in; -1: none).
- `ddl_font_handle(st: DdlFont, scale_permille: int) -> int` — Font handle for the chosen face and size at the DPI scale.
- `ddl_font_open(ui: Ui, id: str, st: DdlFont, family: int, style: int, size: int)` — Open the font dialog `id` with the given family index, style and size chosen.
- `ddl_font(ui: Ui, id: str, st: DdlFont, title: str, sample: str, cls: str = "") -> int` — The font dialog (QFontDialog): a list of families, the styles the family has, a size field with a list of sizes, and a preview line `sample` in the chosen font. OK is disabled while the size is not a number from 1 to 400. The choice is `st.family`, `st.style`, `st.size` (use `ddl_font_handle`). Returns OK, Cancel or 0.

## `daomaiui.dialogs.input`

- `ddl_text_valid(text: str, required: bool, max_len: int) -> bool` — The simple rule of the text dialog: not empty when `required`, at most `max_len` characters when `max_len` > 0.
- `ddl_number_valid(s: str, decimals: int) -> bool` — `s` is a number: optional sign, digits, and when `decimals` > 0 an optional point with at most `decimals` digits after it.
- `ddl_number_value(s: str, decimals: int) -> int` — The value of a valid number text, scaled by 10^decimals ("2.5", 2 gives 250). 0 for an invalid text.
- `ddl_number_text(v: int, decimals: int) -> str` — `v` (scaled by 10^decimals) as text with `decimals` digits after the point.
- `ddl_input_text_open(ui: Ui, id: str, st: DdlInput, initial: str)` — Open the text dialog `id` editing `st.text`, starting from `initial`.
- `ddl_input_text(ui: Ui, id: str, st: DdlInput, title: str, prompt: str, hint: str, password: bool, required: bool, max_len: int, cls: str = "") -> int` — A text input dialog (QInputDialog::getText): `prompt`, a field with a `hint` while empty, optionally in password mode (bullets). The rule: `required` (not empty) and `max_len` (0: unlimited; typing stops there). OK is disabled while the text breaks the rule. The text is `st.text` after OK. Returns OK, Cancel (also Escape and the header close button) or 0.
- `ddl_input_number_open(ui: Ui, id: str, st: DdlInput, initial: int, decimals: int)` — Open the number dialog `id` (`ddl_input_int` / `ddl_input_float`) starting from `initial` (scaled by 10^decimals).
- `ddl_input_int_open(ui: Ui, id: str, st: DdlInput, initial: int)` — Open a numeric input dialog with zero decimal places.
- `ddl_input_float_open(ui: Ui, id: str, st: DdlInput, initial: int, decimals: int)` — Open a numeric input dialog with a fixed-point initial value and the supplied decimal precision.
- `ddl_input_int(ui: Ui, id: str, st: DdlInput, title: str, prompt: str, lo: int, hi: int, step: int, cls: str = "") -> int` — A whole-number input dialog: a field plus minus / plus buttons (Up / Down in the field too), range `lo`..`hi`, `step`. OK is disabled while the text is not a number in range. The value is `st.ival` after OK.
- `ddl_input_float(ui: Ui, id: str, st: DdlInput, title: str, prompt: str, lo: int, hi: int, step: int, decimals: int, cls: str = "") -> int` — A decimal-number input dialog; `lo`, `hi`, `step` and the value (`st.ival`) are fixed point scaled by 10^`decimals` (2 decimals: 150 is 1.50). The text takes at most `decimals` digits after the point.
- `ddl_input_item_open(ui: Ui, id: str, st: DdlInput, index: int)` — Open the item dialog `id` with item `index` chosen (-1: none).
- `ddl_input_item(ui: Ui, id: str, st: DdlInput, title: str, prompt: str, items: list[str], cls: str = "") -> int` — A choose-from-a-list dialog: `prompt` over a scrolling list; click, Up / Down / Home / End choose (`st.index`), a double click or Enter is OK. OK is disabled while nothing is chosen.

## `daomaiui.dialogs.message`

- `ddl_message_open(ui: Ui, id: str)` — Open the message box `id`.
- `ddl_message_set_details(ui: Ui, id: str, shown: bool)` — Expand or collapse the details area of the message `id`.
- `ddl_message_set_checked(ui: Ui, id: str, ticked: bool)` — Set the check box of the message `id` (before it is shown).
- `ddl_message_checked(ui: Ui, id: str) -> bool` — The "do not show again" box of the message `id` as it was when the dialog closed (valid until it is opened again).
- `ddl_message(ui: Ui, id: str, kind: int, title: str, text: str, details: str, buttons: int, default_btn: int, check_label: str, cls: str = "") -> int` — A message box: icon of `kind`, `title` in the header, `text` wrapped, an optional `details` area ("" for none) that expands under a "Show details" button, an optional check box `check_label` ("" for none; read it with `ddl_message_checked`) and the standard `buttons` (a DDL_BTN_* set) with `default_btn` the one Enter activates. Escape is the cancel button. Returns the code of the button that closed it (0 while open).
- `ddl_info(ui: Ui, id: str, title: str, text: str) -> int` — An information message with an OK button.
- `ddl_warning(ui: Ui, id: str, title: str, text: str) -> int` — A warning with an OK button.
- `ddl_error(ui: Ui, id: str, title: str, text: str) -> int` — An error with a Close button.
- `ddl_question(ui: Ui, id: str, title: str, text: str) -> int` — A question with Yes and No buttons (No is the default).

## `daomaiui.dialogs.modal`

- `ddl_is_open(ui: Ui, id: str) -> bool` — True while the dialog `id` is open.
- `ddl_open(ui: Ui, id: str)` — Open the dialog `id` (all dialogs: the `<dialog>_open` functions call this and set up their own values first).
- `ddl_close(ui: Ui, id: str)` — Close the dialog `id` from the application (nothing is reported).
- `ddl_icon(ui: Ui, kind: int, x: int, y: int, size: int)` — The painted icon of a message of `kind` (DDL_KIND_*) in the pixel square (x, y, size, size).

## `daomaiui.dialogs.notifications`

- `ddl_notify(st: DdlNotes, kind: int, text: str, action: str, duration_ms: int) -> int` — Post a notification of `kind` (DDL_KIND_*, DDL_KIND_SUCCESS) with an optional `action` button label ("" for none) that stays `duration_ms` (0: 4 s, 8 s for an error). Returns its id (1, 2, ...).
- `ddl_notify_count(st: DdlNotes) -> int` — Return the number of active notifications.
- `ddl_notify_dismiss(st: DdlNotes, id: int)` — Remove the notification `id` (nothing when it is gone already).
- `ddl_notify_clear(st: DdlNotes)` — Clear active notifications.
- `ddl_notifications(ui: Ui, st: DdlNotes, cls: str = "") -> int` — The notification centre; call it every frame (it draws above everything, bottom right, the newest at the bottom). A notification leaves when its time is up, when its X is clicked, or after its action button; while the pointer is over one its time stands still. Returns the id of the notification whose action button was clicked this frame (0 otherwise; `st.dismiss_id` is the one the X removed). It asks for a frame only for the next expiry: nothing while none is posted, nothing while the pointer holds them.

## `daomaiui.dialogs.palette`

- `ddl_palette_clear(st: DdlPalette)` — Clear commands and shortcut labels and update the palette revision.
- `ddl_palette_add(st: DdlPalette, code: int, name: str, shortcut: str)` — A command: `code` (1 to 65535) is returned when it is run.
- `ddl_fuzzy_score(query: str, text: str) -> int` — How well `query` matches `text` as a fuzzy (subsequence) search; -1 for no match; an empty query matches everything with 0.
- `ddl_palette_update(st: DdlPalette)` — Recompute `st.shown` (indexes of the matching commands, best first; equal scores keep the order they were added in) when the query or the commands changed.
- `ddl_palette_open(ui: Ui, id: str, st: DdlPalette)` — Open the palette `id` with an empty search.
- `ddl_command_palette(ui: Ui, id: str, st: DdlPalette, placeholder: str, cls: str = "") -> int` — A command palette (Ctrl+Shift+P style): a search field over the commands, fuzzy matching with the matched letters highlighted, the shortcut of each command on the right, Up / Down / Page Up / Page Down move, Enter or a click runs the chosen command, Escape or a click outside closes it. Returns the code of the command run, or DDL_RES_DISMISSED when it was closed without one, or 0.

## `daomaiui.dialogs.progress`

- `ddl_progress_open(ui: Ui, id: str, min_ms: int)` — Start the progress dialog `id`. It appears only when `min_ms` milliseconds have passed without `ddl_progress_finish` (a short job never shows it); 0 shows it at once. Keep calling `ddl_progress` every frame.
- `ddl_progress_active(ui: Ui, id: str) -> bool` — True from `ddl_progress_open` until the job is finished or cancelled (also while the dialog is still waiting for its minimum duration).
- `ddl_progress_shown(ui: Ui, id: str) -> bool` — True while the dialog is on screen.
- `ddl_progress_finish(ui: Ui, id: str)` — The job is done: the dialog goes away (nothing is reported).
- `ddl_progress(ui: Ui, id: str, title: str, label: str, permille: int, cancelable: bool, indeterminate: bool, cls: str = "") -> int` — A progress dialog (QProgressDialog): `label`, a bar at `permille` (0..1000) with the percentage, or a moving bar when `indeterminate`, and a Cancel button when `cancelable` (Escape and the header button too; a dialog that is not cancelable ignores them). Returns Cancel on the frame the user cancels, else 0. Call `ddl_progress_finish` when the job is done. It asks for frames only while it is shown and moving.

## `daomaiui.dialogs.sheet`

- `ddl_sheet(dark: bool = False) -> str` — The style sheet of the dialogs and notifications, light or `dark` (load with `dss_load`).
- `ddl_sheet_dark() -> str` — The dark variant: the same rules over dark `:root` colours (`ddl_sheet(True)`, kept for older callers).

## `daomaiui.dialogs.wizard`

- `ddl_wizard_clear(st: DdlWizard)` — Clear all wizard steps and return to page zero.
- `ddl_wizard_add_page(st: DdlWizard, step: str, title: str, subtitle: str)` — A page: `step` is its short name in the step indicator, `title` and `subtitle` head the page.
- `ddl_wizard_open(ui: Ui, id: str, st: DdlWizard)` — Open the wizard `id` on its first page.
- `ddl_wizard_go(st: DdlWizard, page: int)` — Go to page `page` (the application may skip pages).
- `ddl_wizard_begin(ui: Ui, id: str, st: DdlWizard, title: str, body_h_pt: int, cls: str = "") -> int` — Start the wizard `id` (`title` in its header). Returns 0 while it is closed, 1 while it is open (then draw the body of page `st.page` and call `ddl_wizard_end`; the body is kept at least `body_h_pt` points high so the dialog does not change size from page to page), 2 on the one frame it was closed with Escape or the header button (treat as Cancel).
- `ddl_wizard_end(ui: Ui, id: str, st: DdlWizard, valid: bool, cls: str = "") -> int` — Finish the body and draw the buttons: Back (disabled on the first page), Next (Finish on the last page; disabled while `valid` is False) and Cancel. Returns OK on Finish, Cancel on Cancel (also Escape and the header button), else 0; Back and Next change `st.page`.
