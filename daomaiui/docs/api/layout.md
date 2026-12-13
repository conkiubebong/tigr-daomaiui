# `daomaiui.layout` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.layout.scroll`

- `dui_scroll_max(content: int, view: int) -> int` — Largest valid offset: 0 when the content fits.
- `dui_scroll_clamp(offset: int, content: int, view: int) -> int` — `offset` limited to 0..dui_scroll_max(content, view).
- `dui_scroll_thumb_len(track: int, content: int, view: int, min_len: int) -> int` — Length of the thumb: the visible fraction of the track, at least `min_len`, at most the track.
- `dui_scroll_thumb_pos(track: int, thumb: int, max_offset: int, offset: int) -> int` — Distance of the thumb from the start of the track for `offset`.
- `dui_scroll_offset_from_thumb(track: int, thumb: int, max_offset: int, pos: int) -> int` — Inverse of `dui_scroll_thumb_pos`: the offset that puts the thumb `pos` pixels from the start of the track (clamped).
