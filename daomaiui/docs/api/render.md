# `daomaiui.render` API

Each heading is a dotted import path. Import a top-level function with `from <path> import <function>`. Entries written as `Class.method` use an instance of that class. [All packages](README.md)

## `daomaiui.render.animation`

- `dui_clamp(v: int, lo: int, hi: int) -> int` — Clamp an integer to the supplied minimum and maximum.
- `dui_ease(kind: int, t: int) -> int` — Eased progress, permille, for linear progress `t` (permille; clamped to 0 .. 1000). Every curve maps 0 to 0 and 1000 to 1000 and never goes backwards. An unknown `kind` is linear.
- `dui_lerp(a: int, b: int, t: int) -> int` — The value `t` permille of the way from `a` to `b`, rounded to the nearest int. `t` = 0 gives exactly `a`, 1000 exactly `b`.
- `dui_progress(elapsed_ms: int, duration_ms: int) -> int` — Linear progress, permille, of something that takes `duration_ms` and began `elapsed_ms` ago (clamped; a duration <= 0 is finished at once).
- `dui_lerp_color(c0: int, c1: int, t: int) -> int` — Blend two 0xAARRGGBB colors, channel by channel (straight alpha).
- `dui_color_alpha(c: int, alpha_permille: int) -> int` — `c` with its alpha multiplied by `alpha_permille` / 1000.

## `daomaiui.render.damage`

- `DuiDrawSeq.clear()` — Reset the recorded drawing sequence.
- `dui_seq_build(s: DuiDrawSeq, draw: UiDrawList, sw: int, sh: int)` — Flatten `draw` (for a sw x sh surface) into `s`.
- `dui_seq_equal(a: DuiDrawSeq, i: int, b: DuiDrawSeq, j: int) -> bool` — Command i of `a` and command j of `b` paint the same pixels.
- `DuiRects.clear()` — Remove all tracked rectangles.
- `DuiRects.count() -> int` — Return the number of tracked rectangles.
- `DuiRects.set_limit(n: int)` — Set the rectangle limit used when merging damage.
- `DuiRects.as_list() -> list[int]` — The rectangles as x, y, w, h each.
- `DuiRects.area() -> int` — Return the sum of tracked rectangle areas.
- `DuiRects.add(x0: int, y0: int, x1: int, y1: int)` — Add a nonempty damage rectangle to the tracked region.
- `DuiRects.reduce(limit: int)` — Merge until at most `limit` rectangles remain and no two overlap or touch with a union that costs (almost) nothing: always the pair whose union adds the fewest pixels.
- `dui_damage(prev: DuiDrawSeq, cur: DuiDrawSeq, out: DuiRects)` — Add to `out` the bounds of every command of `prev` and `cur` that the in-order alignment of the two sequences leaves unmatched.
- `UiRepaint.set_enabled(on: bool)` — Enable or disable dirty-region repaint handling.
- `UiRepaint.set_check(on: bool)` — Enable or disable comparison against a full repaint.
- `UiRepaint.invalidate()` — Forget the frame on screen: the next changed frame is repainted whole (after drawing something else into the framebuffer, or when the surface lost its contents).
- `UiRepaint.rect_count() -> int` — Return the number of dirty rectangles for the current repaint.
- `UiRepaint.prepare(draw: UiDrawList, images: UiImages, w: int, h: int) -> bool` — Stamp the image versions into `draw` and work out what the next frame must repaint on a w x h surface. False: nothing changed (the frame can be skipped entirely).
- `UiRepaint.render(fb: UiFramebuffer, draw: UiDrawList, images: UiImages, w: int, h: int)` — Rasterize what `prepare` decided into `fb`, which must hold the previous frame (it is resized, and repainted whole, when its size is not w x h). The frame then counts as the one on screen.
- `UiRepaint.commit(w: int, h: int)` — The sequence built by `prepare` is now the one on screen (`render` calls this; a caller that rasterizes by itself calls it too).

## `daomaiui.render.effects`

- `dfx_sin(turn: int) -> int` — Sine of an angle given in 1/65536 of a turn; 16.16.
- `dfx_cos(turn: int) -> int` — Cosine of an angle given in 1/65536 of a turn; 16.16.
- `dfx_deg_to_turn(deg: int) -> int` — 24.8 degrees -> 1/65536 of a turn (rounded).
- `dfx_ease_kind(family: int, mode: int) -> int` — The curve kind of a family (DFX_FAM_*) and mode (DFX_MODE_*).
- `dfx_bezier(x1: int, y1: int, x2: int, y2: int) -> int` — A curve kind for CSS `cubic-bezier(x1, y1, x2, y2)`; the arguments are in 1/1000 (x clamped to 0 .. 1000, y to -4000 .. 8000).
- `dfx_steps(n: int, jump_start: bool) -> int` — A curve kind for CSS `steps(n, end)` (or `start` with `jump_start`): n equal steps; `end` holds the old value during the first step, `start` jumps at once.
- `dfx_ease_css(which: int) -> int` — The CSS keywords as curve kinds: 0 `ease`, 1 `ease-in`, 2 `ease-out`, 3 `ease-in-out` (the cubic-beziers CSS defines for them).
- `dfx_ease(kind: int, t: int) -> int` — The eased value (16.16; back and elastic leave 0 .. DFX_ONE on the way) of the curve `kind` at progress t (16.16, clamped to 0 .. DFX_ONE). `kind`: a DFX_* curve constant, or what `dfx_bezier` / `dfx_steps` return. Exactly 0 at 0 and DFX_ONE at DFX_ONE for every curve.
- `dfx_lerp(a: int, b: int, e: int) -> int` — a + (b - a) * e, e in 16.16 (it may lie outside 0 .. DFX_ONE: the result then overshoots), rounded.
- `dfx_lerp_color(c0: int, c1: int, e: int) -> int` — Mix two 0xAARRGGBB colours at e (16.16, clamped), interpolating premultiplied channels, so a fade to or from transparent does not pass through grey.
- `dfx_progress(elapsed_ms: int, dur_ms: int) -> int` — Linear progress 0 .. DFX_ONE of `elapsed_ms` in `dur_ms`.
- `dfx_anim_progress(elapsed_ms: int, dur_ms: int, delay_ms: int, iterations: int, direction: int, fill: int) -> int` — Where a keyframe animation is `elapsed_ms` after it was started: progress through its keyframes, 0 .. DFX_ONE, or -1 when it has no effect then (before its delay without a backwards fill, after its end without a forwards fill). `iterations` is the count x 1000 (1500 = one and a half) or DFX_INFINITE; `direction` DFX_DIR_*, `fill` DFX_FILL_*, as CSS defines them.
- `dfx_anim_running(elapsed_ms: int, dur_ms: int, delay_ms: int, iterations: int) -> bool` — True while the animation still changes (it needs frames).
- `dfx_keyframes(offs: list[int], vals: list[int], easing: int, p: int) -> int` — Value at progress p (16.16) of the keyframes (offs[i], vals[i]), offsets ascending in 16.16; `easing` shapes every interval, as CSS `animation-timing-function` does. Before the first / after the last keyframe: that keyframe's value.
- `dfx_keyframes_color(offs: list[int], vals: list[int], easing: int, p: int) -> int` — `dfx_keyframes` for colours.
- `DfxState.reset()` — Clear animation rows, timelines and effect state.
- `DfxState.sweep()` — Forget the rows that were not used in the frame that just ended.
- `DfxState.tick(frame: int)` — Update the frame number and sweep stale animation rows when needed.
- `DfxState.find(rid: int) -> int` — Row of `rid` (marked as used this frame) or -1.
- `DfxState.add(rid: int, a: int, b: int, c: int, t0: int, dur: int, ease: int) -> int` — Append an animation row and return its storage index.
- `DfxState.trans(now: int, rid: int, target: int, dur: int, ease: int, delay: int, color: bool, first: int, use_first: bool) -> int` — One transition row: a = from, b = to, c = delay, dur 0 = at rest.
- `DfxState.spring(now: int, rid: int, target: int, stiffness: int, damping: int) -> int` — One spring row: a = position, b = velocity, c = target, t0 = time integrated up to, dur = 1 while moving.
- `DfxState.clock(now: int, rid: int, restart: bool, armed: bool) -> int` — Milliseconds since the row was (re)started; -1 while it never was (`armed` = False creates it idle).
- `DfxState.set_ab(i: int, a: int, b: int)` — Replace the first two stored values of an animation row.
- `DfxState.row_b(rid: int) -> int` — Read the row’s first stored value by ID or return zero.
- `DfxState.row_c(rid: int) -> int` — Read the row’s second stored value by ID or return zero.
- `DfxState.tl_begin()` — Start building a timeline and reset its cursor.
- `DfxState.tl_group(mode: int)` — Begin a timeline group using the requested sequence or parallel mode.
- `DfxState.tl_group_end()` — Finish the active timeline group and restore its parent.
- `DfxState.tl_add(track: int, frm: int, to: int, dur: int, ease: int)` — Add an eased segment to a track with the supplied endpoints and duration.
- `DfxState.tl_wait(ms: int)` — Add a wait to the current timeline group.
- `DfxState.tl_end() -> int` — Close open groups and return the new timeline handle.
- `DfxState.tl_value(tl: int, track: int, t: int, default: int, color: bool) -> int` — Evaluate a timeline track at the supplied time, using a fallback for missing values.
- `DfxState.tl_total(tl: int) -> int` — Return the total duration of the timeline, or zero for an invalid handle.
- `DfxState.build(ox: int, oy: int, tx: int, ty: int, sx: int, sy: int, rot: int, skx: int, sky: int)` — M = translate(o + t) . rotate . skew . scale . translate(-o).
- `DfxState.set_matrix(a: int, b: int, c: int, d: int, e: int, f: int)` — Replace the six coefficients of the active affine transform.
- `DfxState.fx_push(v: int)` — Push an integer onto the effect stack.
- `DfxState.fx_pop() -> int` — Pop an integer from the effect stack, returning zero when empty.
- `dfx_reset()` — Forget every transition, spring, clock and timeline (a test that drives several `Ui` objects calls this between them).
- `dfx_transition(ui: Ui, tid: int, target: int, dur_ms: int, easing: int, delay_ms: int) -> int` — The value of the transition `tid` this frame: it follows `target`, taking `dur_ms` (after `delay_ms`) along the curve `easing` whenever the target changes. A change while it is still moving starts the new transition from the value it has reached, not from the old target. The first time an id is seen it is at its target. Asks for frames only while moving.
- `dfx_transition_color(ui: Ui, tid: int, target: int, dur_ms: int, easing: int, delay_ms: int) -> int` — `dfx_transition` for a 0xAARRGGBB colour.
- `dfx_transition_from(ui: Ui, tid: int, first: int, target: int, dur_ms: int, easing: int, delay_ms: int) -> int` — `dfx_transition` that starts at `first` the first time the id is seen (something that animates in when it appears).
- `dfx_moving() -> bool` — True when the value returned by the last `dfx_transition*` / `dfx_spring` call had not arrived yet.
- `dfx_spring(ui: Ui, sid: int, target: int, stiffness: int, damping: int) -> int` — A damped spring pulling the value `sid` towards `target`; both in 16.16 of whatever unit the caller uses (DFX_ONE = 1.0: a progress, or pixels x 65536). `stiffness` is the spring constant per unit mass (1/s^2: 120 soft, 170 lively, 400 stiff) and `damping` the friction (1/s: 26 with 170 settles without ringing, 12 overshoots and rings). Integrated in fixed 4 ms steps (semi-implicit Euler), so the motion does not depend on the frame rate; it snaps to the target and stops asking for frames once it is within 1/1000 and nearly still.
- `dfx_clock(ui: Ui, cid: int, restart: bool) -> int` — Milliseconds since the clock `cid` was first asked for, or since the last call with `restart`. Asks for no frame by itself.
- `dfx_since(ui: Ui, cid: int, trigger: bool) -> int` — Milliseconds since `trigger` was last True for this id, or -1 if it never was (one-shot effects: shake, bounce, ripple).
- `dfx_animate(ui: Ui, cid: int, dur_ms: int, delay_ms: int, iterations: int, direction: int, fill: int) -> int` — Run a keyframe-style animation on the clock `cid` (started when the id is first seen): returns `dfx_anim_progress` for this frame and asks for frames while it runs (always, for DFX_INFINITE).
- `dfx_tl_begin()` — Start building a timeline. At the top level steps run one after another (a sequence).
- `dfx_tl_sequence()` — Open a group whose steps run one after another.
- `dfx_tl_parallel()` — Open a group whose steps all start together; the group lasts as long as its longest step.
- `dfx_tl_group_end()` — Close the group opened last.
- `dfx_tl_tween(track: int, frm: int, to: int, dur_ms: int, easing: int)` — A step: the value of `track` (any small number the caller chooses) goes from `frm` to `to` in `dur_ms` along `easing`.
- `dfx_tl_wait(ms: int)` — A step that only takes time.
- `dfx_tl_end() -> int` — Finish the timeline and return its handle (kept until `dfx_reset`).
- `dfx_tl_duration(tl: int) -> int` — Total length of the timeline, ms.
- `dfx_tl_value(tl: int, track: int, t_ms: int, default: int) -> int` — Value of `track` at time `t_ms`: inside a step the eased value, between steps the end value of the step before, before the first step its start value; `default` when the track has no step.
- `dfx_tl_color(tl: int, track: int, t_ms: int, default: int) -> int` — `dfx_tl_value` for a track of colours.
- `dfx_tl_play(ui: Ui, tl: int, cid: int, loop: bool) -> int` — The time (ms) a timeline instance `cid` has reached; it starts when the id is first seen. With `loop` it wraps around for ever, otherwise it stops at the end. Asks for frames while it runs.
- `dfx_tl_restart(ui: Ui, cid: int)` — Start the timeline instance `cid` again from 0.
- `dfx_matrix(ox: int, oy: int, tx: int, ty: int, sx: int, sy: int, rot: int, skx: int, sky: int)` — Build (without applying) the matrix of `dfx_transform_begin`; read it with `dfx_map_x` / `dfx_map_y` / `dfx_unmap_x` / `dfx_unmap_y`.
- `dfx_map_x(x: int, y: int) -> int` — x of the point (x, y) (24.8) under the matrix built last.
- `dfx_map_y(x: int, y: int) -> int` — y of the point (x, y) (24.8) under the matrix built last.
- `dfx_unmap_x(x: int, y: int) -> int` — x of the point that the matrix built last maps to (x, y).
- `dfx_unmap_y(x: int, y: int) -> int` — y of the point that the matrix built last maps to (x, y).
- `dfx_transform_begin(ui: Ui, ox: int, oy: int, tx: int, ty: int, sx: int, sy: int, rot: int, skx: int, sky: int)` — Transform everything painted and registered until `dfx_transform_end`: scale by (sx, sy) (16.16), skew by (skx, sky), rotate by `rot` (24.8 degrees, clockwise) - all about the origin (ox, oy) - then move by (tx, ty); origin and translation in 24.8 pixels of the current space. The identity costs nothing: no command is emitted and nothing is pushed.
- `dfx_matrix_begin(ui: Ui, a: int, b: int, c: int, d: int, e: int, f: int)` — `dfx_transform_begin` with a matrix given directly: x' = (a x + c y) / 65536 + e, y' = (b x + d y) / 65536 + f (e, f 24.8). It must be invertible.
- `dfx_transform_end(ui: Ui)` — End the transform begun last.
- `dfx_translate_begin(ui: Ui, tx: int, ty: int)` — Move by (tx, ty), 24.8 pixels. End with `dfx_transform_end`.
- `dfx_scale_begin(ui: Ui, ox: int, oy: int, s: int)` — Scale by `s` (16.16) about (ox, oy). End with `dfx_transform_end`.
- `dfx_rotate_begin(ui: Ui, ox: int, oy: int, deg: int)` — Rotate by `deg` (24.8 degrees, clockwise) about (ox, oy). End with `dfx_transform_end`.
- `dfx_to_device_x(ui: Ui, x: int, y: int) -> int` — Device x (24.8) of the point (x, y) of the current transformed space (where on the screen a transformed widget really is).
- `dfx_to_device_y(ui: Ui, x: int, y: int) -> int` — Device y (24.8) of the point (x, y) of the current transformed space.
- `dfx_pointer_over(ui: Ui, x: int, y: int, w: int, h: int) -> bool` — The pointer is inside the pixel rectangle (and the clip), whatever widget is under it: the hover test of a container.
- `dfx_opacity_begin(ui: Ui)` — Start an opacity group: whatever is painted until `dfx_opacity_end` (shapes, text, images, by any widget) comes out faded. Each command is faded on its own, so overlapping translucent parts show through each other (not a flattened group as CSS `opacity` gives).
- `dfx_opacity_end(ui: Ui, alpha: int)` — End the group, fading it to `alpha` (16.16; DFX_ONE = unchanged).
- `dfx_tint_range(draw: UiDrawList, start: int, end: int, tint: int, amount: int)` — Move the colour of every command in the offsets start .. end of `draw.cmds` (and the stops of their gradients) towards the RGB of `tint` by `amount` (16.16); alphas are kept.
- `dfx_colorize_begin(ui: Ui)` — Start a colourise group (see `dfx_colorize_end`).
- `dfx_colorize_end(ui: Ui, tint: int, amount: int)` — End the group: everything painted inside is moved towards the colour `tint` by `amount` (16.16; DFX_ONE = flat `tint`, shapes keep their alpha). Pictures are tinted through their tint colour.
- `dfx_drop_shadow(ui: Ui, x: int, y: int, w: int, h: int, r: int, dx: int, dy: int, blur: int, color: int)` — A soft shadow of the rounded box (x, y, w, h, r), 24.8, moved by (dx, dy) and blurred by `blur`: paint it before the item. The shadow is that of the item's box, not of the pixels it paints.
- `dfx_glow(ui: Ui, x: int, y: int, w: int, h: int, r: int, size: int, color: int)` — A glow of `size` (24.8) around the rounded box: two unshifted shadow layers, a wide soft one and a tight bright one.
- `dfx_press_begin(ui: Ui, wid: int, x: int, y: int, w: int, h: int, scale: int)` — Press-scale: the item in the pixel rectangle shrinks to `scale` (16.16, e.g. 62259 = 95 %) about its centre while widget `wid` is held down, and springs back when released. Call it BEFORE `ui.interact`, end with `dfx_press_end`.
- `dfx_press_end(ui: Ui)` — End `dfx_press_begin`.
- `dfx_lift_begin(ui: Ui, lid: int, raised: bool, lift: int) -> int` — Hover-lift: while `raised` the content moves up by `lift` (24.8 pixels), eased over 160 ms both ways. Returns the progress (16.16) so the caller can grow a shadow with it. End with `dfx_lift_end`.
- `dfx_lift_end(ui: Ui)` — End `dfx_lift_begin`.
- `dfx_pulse_begin(ui: Ui, cx: int, cy: int, period_ms: int, amount: int)` — Pulse: scale between 1 and 1 + `amount` (16.16) about (cx, cy) (24.8) along a sine, once per `period_ms`, for as long as it is called (it always asks for the next frame). End with `dfx_pulse_end`.
- `dfx_pulse_end(ui: Ui)` — End `dfx_pulse_begin`.
- `dfx_shake_offset(ui: Ui, sid: int, trigger: bool, amp: int, dur_ms: int) -> int` — Shake: the horizontal offset (24.8) of three damped swings of amplitude `amp` lasting `dur_ms`, started whenever `trigger` is True (a rejected input). 0 at rest.
- `dfx_shake_begin(ui: Ui, sid: int, trigger: bool, amp: int, dur_ms: int)` — `dfx_shake_offset` applied as a translation. End with `dfx_transform_end`.
- `dfx_bounce_offset(ui: Ui, bid: int, trigger: bool, amp: int, dur_ms: int) -> int` — Bounce: the vertical offset (24.8, negative = up) of a hop of height `amp` that lands and bounces three times, lasting `dur_ms`, started whenever `trigger` is True. 0 at rest.
- `dfx_bounce_begin(ui: Ui, bid: int, trigger: bool, amp: int, dur_ms: int)` — `dfx_bounce_offset` applied as a translation. End with `dfx_transform_end`.
- `dfx_presence(ui: Ui, pid: int, shown: bool, dur_ms: int) -> int` — Progress (16.16) of something appearing (towards DFX_ONE while `shown`) or disappearing (towards 0), eased out; it starts at 0 the first time the id is seen, so a new thing animates in.
- `dfx_enter_begin(ui: Ui, pid: int, shown: bool, how: int, x: int, y: int, w: int, h: int, dist: int, dur_ms: int) -> bool` — Fade / slide / scale something in while `shown` and out again when it no longer is. `how` is a set of DFX_ENTER_* bits; (x, y, w, h) is its pixel rectangle (the centre of the scale) and `dist` the slide distance in pixels. Returns False when it is completely gone: then paint nothing and do NOT call `dfx_enter_end`. Otherwise paint the content and call `dfx_enter_end`.
- `dfx_enter_end(ui: Ui)` — End `dfx_enter_begin` (only when it returned True).
- `dfx_shimmer(ui: Ui, x: int, y: int, w: int, h: int, r: int, base: int, shine: int, period_ms: int)` — Skeleton placeholder: the rounded box (24.8) in the colour `base` with a band of `shine` sweeping across it once per `period_ms`. Always asks for the next frame.
- `dfx_clipped_circle(ui: Ui, cx: int, cy: int, rad: int, x: int, y: int, w: int, h: int, r: int, color: int)` — A filled circle (centre and radius 24.8) clipped to the rounded box (x, y, w, h, r), anti-aliased on both outlines: the circle is flattened and cut against the flattened box.
- `dfx_ripple(ui: Ui, wid: int, x: int, y: int, w: int, h: int, r: int, color: int, dur_ms: int)` — Ripple: a disc of `color` grows from the point where widget `wid` was pressed until it covers the rounded box (pixel rectangle, radius in pixels) and fades out, in `dur_ms`. Call it AFTER `ui.interact` for the widget (it reads `ui.last`), on top of the widget's background.

## `daomaiui.render.images`

- `UiImages.slot_of(image: int) -> int` — Slot of image `image`, or -1 when it is not registered.
- `UiImages.count() -> int` — Images registered now.
- `UiImages.width(image: int) -> int` — Return image width, or zero for an invalid handle.
- `UiImages.height(image: int) -> int` — Return image height, or zero for an invalid handle.
- `UiImages.version(image: int) -> int` — Current version of `image` (1 after `register`), -1 if unknown.
- `UiImages.is_opaque(image: int) -> bool` — Return whether the image is marked opaque.
- `UiImages.offset(image: int) -> int` — Where the pixels of `image` start in `pool` (row-major, `width` per row); -1 if unknown. For code that writes pixels in place, which must then call `touch`.
- `UiImages.pixel(image: int, x: int, y: int) -> int` — Read a pixel at a valid coordinate, returning zero for an invalid image handle.
- `UiImages.register(w: int, h: int, pixels: list[int]) -> int` — Add an image of w x h pixels (0xAARRGGBB, row-major; `pixels` may be shorter: the rest is transparent). Returns its id (>= 1).
- `UiImages.update(image: int, w: int, h: int, pixels: list[int]) -> bool` — New pixels for `image` (the size may change). Its version grows by one. False when the id is unknown.
- `UiImages.update_opaque(image: int, w: int, h: int, pixels: list[int]) -> bool` — `update` for pixels the caller knows to be opaque (a decoded video frame): no scan, the opaque fast paths are taken.
- `UiImages.update_bgra(image: int, w: int, h: int, data: list[u8], stride: int) -> bool` — New pixels from a packed 32-bit B, G, R, A byte buffer (what most decoders and Windows produce), `stride` bytes per row. One conversion pass; the image then draws like any other.
- `UiImages.touch(image: int, opaque: bool)` — The pixels of `image` were changed in place (through `offset`): count a new version.
- `UiImages.free(image: int)` — Forget `image`; its id may be handed out again by `register`.
- `UiImages.compact()` — Move every image to the front of a new pool, dropping the holes left by freed or grown images.
- `UiImages.stamp(draw: UiDrawList)` — Write the current version of every image an IMAGE command of `draw` refers to into its parameter block (-1 for an unknown id). Back ends call this before comparing or rendering a draw list.
- `dui_image_pixels(w: int, h: int, color: int) -> list[int]` — A w x h pixel list filled with `color` (to register a blank image).
- `dui_img_map_setup(m: DuiImgMap, images: UiImages, slot: int, dx: int, dy: int, dw: int, dh: int, sx: int, sy: int, sw: int, sh: int, tint: int, mode: int) -> bool` — Prepare `m` for drawing slot `slot` into the destination box (dx, dy, dw, dh) from the source rectangle (sx, sy, sw, sh), all 24.8 (sw <= 0: the whole image). False when there is nothing to draw.
- `dui_img_span(pix: list[int], w: int, src: list[int], m: DuiImgMap, y: int, x0: int, x1: int, cov: int)` — Draw the image into pixels [x0, x1) of row y (already clipped) with shape coverage `cov` (1..255).
- `dui_img_draw(pt: DuiPainter, pix: list[int], src: list[int], m: DuiImgMap, x: int, y: int, w: int, h: int, tl: int, tr: int, br: int, bl: int)` — Draw the image mapped by `m` into the box (x, y, w, h) (24.8) with the given corner radii, under the painter's clip. A pixel-aligned box with square corners is filled row by row; anything else goes through the painter's exact-area coverage (anti-aliased rounded corners and fractional edges).

## `daomaiui.render.paint`

- `dui_rgb(r: int, g: int, b: int) -> int` — Opaque colour from 0..255 channels.
- `dui_rgba(r: int, g: int, b: int, a: int) -> int` — Colour from 0..255 channels and a 0..255 alpha (straight alpha).
- `dui_color_with_alpha(color: int, a: int) -> int` — `color` with its alpha replaced by `a` (0..255).
- `dui_color_tint(color: int, permille: int) -> int` — `color` at alpha `permille` / 1000, rounded: the app's `alpha(c, a)` and `tint(a)`. 80 -> 0x14, 100 -> 0x1A, 140 -> 0x24, 160 -> 0x29, 240 -> 0x3D, 280 -> 0x47, 320 -> 0x52. The alpha `color` already has is ignored.
- `dui_color_fade(color: int, permille: int) -> int` — `color` with its alpha multiplied by `permille` / 1000 (a disabled control is its normal colour faded to 500, a disabled menu row to 400).
- `dui_color_mix(c0: int, c1: int, t: int) -> int` — Per-channel interpolation from `c0` (t = 0) to `c1` (t = 256), alpha included, on the stored values (animated colour changes).
- `dui_color_over(dst: int, src: int) -> int` — Straight-alpha source-over of `src` on `dst`, both 0xAARRGGBB.
- `dui_paint_isqrt(n: int) -> int` — floor(sqrt(n)) for n >= 0.
- `dui_paint_sin(pt: DuiPainter, a: int) -> int` — sin(a) * 65536 for `a` in 24.8 degrees (any range). Exact at multiples of 90 degrees; elsewhere a whole-degree table with linear interpolation (error below 3 / 65536).
- `dui_paint_cos(pt: DuiPainter, a: int) -> int` — cos(a) * 65536 for `a` in 24.8 degrees.
- `dui_paint_pixels(w: int, h: int, color: int) -> list[int]` — A new w x h pixel list filled with `color`.
- `dui_paint_target(pt: DuiPainter, w: int, h: int)` — Describe the pixel list the next calls draw into (w x h pixels) and reset the clip rectangle to all of it.
- `dui_paint_clip(pt: DuiPainter, x: int, y: int, w: int, h: int)` — Set the clip rectangle (whole pixels), intersected with the target.
- `dui_paint_clip_reset(pt: DuiPainter)` — Reset the painter clip to its full drawing area.
- `dui_paint_clear(pt: DuiPainter, pix: list[int], color: int)` — Store `color` in every pixel of the clip rectangle (no blending).
- `dui_paint_gradient(pt: DuiPainter, bx: int, by: int, bw: int, bh: int, deg: int, pos: list[int], cols: list[int])` — Arm a CSS `linear-gradient(deg, stops)` for the NEXT shape drawn; after that shape the painter is back to solid colours. (bx, by, bw, bh) is the gradient box in 24.8, normally the rectangle of the element; the shape itself may be anything and may extend beyond the box (the end colours continue). `deg` is the CSS angle in 24.8 degrees: 0 points up, 90 right, 180 down. As in CSS the gradient line passes through the centre of the box and is long enough for the first and last colours to reach the corners. `pos` are the stop positions, 0..65536 along that line, in non-decreasing order; `cols` the stop colours. Colours are interpolated premultiplied, on the stored sRGB values. The `color` argument of the shape supplies only an opacity (its alpha) while a gradient is armed; pass 0xFFFFFFFF for none. The colours come from a table of 256 entries along the line (1024 when the line is longer than 384 px), so a hard stop is placed to within one table step.
- `dui_paint_xform(pt: DuiPainter, a: int, b: int, c: int, d: int, e: int, f: int, ia: int, ib: int, ic: int, jd: int, ie: int, jf: int)` — Map every outline drawn from now on through the affine matrix x' = (a x + c y) / 65536 + e, y' = (b x + d y) / 65536 + f (a..d 16.16, e, f and the coordinates 24.8), until `dui_paint_xform_reset`. The second six values are the inverse matrix in the same layout (the caller has it; gradients need it). What follows the matrix: every shape that is built as an outline (rectangles, rounded rectangles, strokes, ellipses, arcs, sweeps, lines, polylines, polygons) and linear / radial gradients. Shadows are blurred masks and are NOT mapped here: the rasterizer (dui_raster) re-derives or resamples them.
- `dui_paint_xform_reset(pt: DuiPainter)` — Back to drawing in device coordinates.
- `dui_paint_xform_enable(pt: DuiPainter, on: bool)` — Suspend (False) or resume (True) the matrix set by `dui_paint_xform` without forgetting it.
- `dui_paint_gradient_radial(pt: DuiPainter, bx: int, by: int, bw: int, bh: int, pos: list[int], cols: list[int])` — Arm a radial gradient for the NEXT shape: the first stop at the centre of the box (bx, by, bw, bh), the last on the ellipse through its corners (CSS `radial-gradient(ellipse farthest-corner, ...)`; a square box gives a circle). Stops and opacity as for `dui_paint_gradient`. One integer square root per pixel (seeded from the previous pixel), so it costs several times a linear gradient.
- `dui_paint_gradient2(pt: DuiPainter, bx: int, by: int, bw: int, bh: int, deg: int, c0: int, c1: int)` — `dui_paint_gradient` with two stops: `c0` at the start of the line, `c1` at its end.
- `dui_paint_solid(pt: DuiPainter)` — Disarm a gradient that was armed and not used.
- `dui_paint_rrect4(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, tl: int, tr: int, br: int, bl: int, color: int)` — Fill a rounded rectangle with one radius per corner (top-left, top-right, bottom-right, bottom-left). Edges may be fractional.
- `dui_paint_rrect(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, r: int, color: int)` — Fill a rounded rectangle, the same radius on all corners.
- `dui_paint_rect(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, color: int)` — Fill a rectangle. Fractional edges cover their pixels in proportion.
- `dui_paint_rrect4_stroke(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, tl: int, tr: int, br: int, bl: int, width: int, align: int, color: int)` — Stroke the outline of a rounded rectangle `width` wide. `align` is DUI_STROKE_INSIDE (a CSS border), _CENTER or _OUTSIDE (a ring around the rectangle). The inner corner radius is the outer one minus the width. A whole-pixel width on a pixel-aligned rectangle gives hard edges.
- `dui_paint_rrect_stroke(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, r: int, width: int, align: int, color: int)` — `dui_paint_rrect4_stroke` with the same radius on all corners.
- `dui_paint_ellipse(pt: DuiPainter, pix: list[int], cx: int, cy: int, rx: int, ry: int, color: int)` — Fill an ellipse with centre (cx, cy) and radii rx, ry.
- `dui_paint_circle(pt: DuiPainter, pix: list[int], cx: int, cy: int, r: int, color: int)` — Fill a circle.
- `dui_paint_ellipse_stroke(pt: DuiPainter, pix: list[int], cx: int, cy: int, rx: int, ry: int, width: int, color: int)` — Stroke an ellipse, `width` wide, centred on the outline (the edges are the ellipses with radii +- width / 2, exact for a circle).
- `dui_paint_circle_stroke(pt: DuiPainter, pix: list[int], cx: int, cy: int, r: int, width: int, color: int)` — Stroke a circle, `width` wide, centred on radius `r`.
- `dui_paint_arc(pt: DuiPainter, pix: list[int], cx: int, cy: int, r: int, width: int, a0: int, a1: int, cap: int, color: int)` — Stroke the part of a circle of radius `r` between the angles a0 and a1 (24.8 degrees, clockwise on screen from the +x axis; 270 degrees is straight up): a ring segment `width` wide. `cap` is DUI_CAP_BUTT or DUI_CAP_ROUND. A sweep of 360 degrees or more is the whole ring.
- `dui_paint_line(pt: DuiPainter, pix: list[int], x0: int, y0: int, x1: int, y1: int, width: int, cap: int, color: int)` — A straight line `width` wide from (x0, y0) to (x1, y1), with butt or round caps. The coordinates are the centre line: a 1 px horizontal line that fills pixel row y exactly runs along y + 0.5.
- `dui_paint_polyline(pt: DuiPainter, pix: list[int], xs: list[int], ys: list[int], width: int, closed: bool, color: int)` — A connected run of thick lines through the points (xs[i], ys[i]) with round joins and round caps; `closed` joins the last point to the first. The segments are combined as a union (the maximum of their coverages), so a translucent colour is not doubled where they overlap.
- `dui_paint_polygon(pt: DuiPainter, pix: list[int], xs: list[int], ys: list[int], color: int)` — Fill the closed polygon through the points (xs[i], ys[i]). Exact for convex and other simple polygons, either orientation. For a polygon that crosses itself the rule is |winding| clamped to 1: lobes of either orientation are filled, a region wound twice the same way is filled once.
- `dui_paint_triangle(pt: DuiPainter, pix: list[int], x0: int, y0: int, x1: int, y1: int, x2: int, y2: int, color: int)` — Fill a triangle (arrow heads, chevron wedges).
- `dui_paint_rrect_sweep(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, r: int, width: int, t0: int, t1: int, cap: int, color: int)` — Stroke a PART of the outline of a rounded rectangle (radius `r` on all corners), `width` wide and centred on the outline: the moving highlight of a state ring. `t0` and `t1` are positions along the perimeter in 1/65536 of a turn, clockwise from the left end of the top edge; t1 may exceed 65536 to run through the start point, and a difference of 65536 or more is the whole ring. `cap` is DUI_CAP_BUTT or DUI_CAP_ROUND.
- `dui_paint_shadow4(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, tl: int, tr: int, br: int, bl: int, dx: int, dy: int, blur: int, spread: int, color: int, occluded: bool)` — One layer of a CSS `box-shadow` for the rounded rectangle (x, y, w, h, radii): offset (dx, dy), blur radius `blur`, spread distance `spread`, colour `color`. Call it once per layer, first layer of the CSS list LAST, then draw the box itself. The shadow's shape is the box grown by `spread` (radii as CSS defines), moved by the offset and blurred with a Gaussian of standard deviation blur / 2, approximated by three box blurs. `blur` is limited to DUI_PAINT_BLUR_MAX. A solid colour only; an armed gradient is ignored and stays armed. `occluded` = True promises that an opaque box will be painted over (x, y, w, h) afterwards: the pixels it is sure to cover are skipped. That changes the result only if the promise is broken. (CSS itself never shows an outer shadow under its box; with `occluded` = False the whole shadow is painted, as egui does.)
- `dui_paint_shadow(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, r: int, dx: int, dy: int, blur: int, spread: int, color: int, occluded: bool)` — `dui_paint_shadow4` with the same radius on all corners.
- `dui_paint_shadow_layers(pt: DuiPainter, pix: list[int], x: int, y: int, w: int, h: int, r: int, layers: list[int], occluded: bool)` — A multi-layer box shadow: `layers` holds five ints per layer (dx, dy, blur, spread in 24.8, then the colour); they are painted in list order, the first one underneath (the layout of the theme's shadow presets).

## `daomaiui.render.raster`

- `UiFramebuffer.resize(w: int, h: int)` — Allocate w x h pixels, all 0 (transparent black), and load the font.
- `UiFramebuffer.add_skipped()` — Increment the count of skipped drawing operations.
- `UiFramebuffer.set_clip(x: int, y: int, w: int, h: int)` — Set the clip rectangle subject to the active raster bounds.
- `UiFramebuffer.pixel(x: int, y: int) -> int` — Read the framebuffer pixel at the supplied coordinate.
- `UiFramebuffer.span(y: int, x0: int, x1: int, color: int)` — Blend `color` over the pixels [x0, x1) of row y, clipped.
- `UiFramebuffer.fill_rect(x: int, y: int, w: int, h: int, color: int)` — Fill the part of the rectangle inside the clip region.
- `UiFramebuffer.round_rect(x: int, y: int, w: int, h: int, color: int, radius: int, stroke: int)` — Filled (stroke == 0) or outlined rounded rectangle. The outline is `stroke` pixels wide and lies inside the rectangle.
- `UiFramebuffer.line(x0: int, y0: int, x1: int, y1: int, color: int, thickness: int)` — Bresenham line stamped with a thickness x thickness square.
- `UiFramebuffer.aa_round_rect(x: int, y: int, w: int, h: int, color: int, radius: int, stroke: int)` — A rounded RECT command through the painter: anti-aliased corners, hard straight edges (they are pixel-aligned). Same geometry as `round_rect`: the outline lies inside the rectangle.
- `UiFramebuffer.aa_line(x0: int, y0: int, x1: int, y1: int, color: int, thickness: int)` — A LINE command. Axis-aligned: the pixels `line` stamps, as one rectangle. Otherwise an anti-aliased capsule through the centres of the squares `line` would stamp, round caps.
- `UiFramebuffer.paint_cmd(draw: UiDrawList, kind: int, x: int, y: int, w: int, h: int, color: int, p1: int, p2: int)` — Draw one painter command (DUI_CMD_RRECT .. DUI_CMD_PATH); 24.8 geometry, parameter blocks in `draw.ext`.
- `UiFramebuffer.image_cmd(draw: UiDrawList, images: UiImages, x: int, y: int, w: int, h: int, tint: int, p1: int)` — [ONO-0407] Draw one IMAGE command (24.8 box, parameter block at `draw.ext[p1]`) from `images`. An unknown image id draws nothing and is counted in `skipped`.
- `UiFramebuffer.text(x: int, y: int, s: str, color: int, font: int)` — Draw a single-line run whose box has its top-left at (x, y). Font id 0 (handle < 65536): the built-in font at pixel scale k; code points outside ASCII 32..126 are drawn as a hollow box. Font id >= 1: the TrueType face of that id in the registry (dui_fonts), anti-aliased, with the baseline `ascent` below y. A handle whose font is not registered draws nothing and is counted in `skipped`.
- `UiFramebuffer.set_xform(draw: UiDrawList, at: int, x: int, y: int, w: int, h: int)` — Make the matrix at `draw.ext[at]` (an XFORM command's `p1`: twelve ints, the matrix then its inverse) the transform in force; `at` = 0 ends it. (x, y, w, h) is the device clip rectangle that was in force where the outermost transform began: every CLIP inside is a rectangle of the transformed space and is intersected with it.
- `UiFramebuffer.xf_clip(x: int, y: int, w: int, h: int)` — A CLIP command under a transform: the bounding box of the transformed rectangle (exact for translation and scaling, conservative under rotation or skew), never larger than the clip the transform began in.
- `UiFramebuffer.xf_text(x: int, y: int, s: str, color: int, font: int)` — A TEXT command under a transform that is not a whole-pixel translation. Built-in font: every lit run of a glyph column is a transformed rectangle (exact edges). TrueType: the run is rendered at the size nearest to its size times the transform's scale into the scratch surface and resampled through the transform (smooth; slightly softer than upright text).
- `UiFramebuffer.xf_shadow(draw: UiDrawList, x: int, y: int, w: int, h: int, color: int, p1: int, p2: int)` — A SHADOW command under a transform. Translation and scaling: the shadow of the transformed box (exact when the scale is uniform). Rotation or skew: the whole local shadow is painted into the scratch surface and resampled through the transform.
- `UiFramebuffer.xf_image(draw: UiDrawList, images: UiImages, x: int, y: int, w: int, h: int, tint: int, p1: int)` — An IMAGE command under a transform: the picture follows translation and scaling exactly; under rotation or skew it is drawn upright, scaled, centred where its centre lands (images are not rotated).
- `UiFramebuffer.xf_cmd(draw: UiDrawList, images: UiImages, with_images: bool, kind: int, x: int, y: int, w: int, h: int, color: int, p1: int, p2: int)` — Draw one command under the transform in force.
- `dui_render(fb: UiFramebuffer, draw: UiDrawList)` — Paint every command of `draw` into `fb`, in order. IMAGE commands need a registry (`dui_render_images`); here they are counted in `fb.skipped`.
- `dui_render_images(fb: UiFramebuffer, draw: UiDrawList, images: UiImages)` — [ONO-0407] `dui_render` with the images of `images`.
- `dui_render_region(fb: UiFramebuffer, draw: UiDrawList, images: UiImages, x: int, y: int, w: int, h: int)` — [ONO-0407] Repaint only the pixels of the rectangle (x, y, w, h): every clip is intersected with it and commands whose painted bounds (`dui_cmd_bounds`) miss it are not even started. Inside the rectangle the pixels are exactly those of a full render, provided the frame's first command fills the surface opaquely (it does: the window background), because every pixel there is then rebuilt from scratch.
- `DuiBox.set(x0: int, y0: int, x1: int, y1: int)` — Set the box from the supplied corner coordinates.
- `dui_cmd_bounds(draw: UiDrawList, i: int, b: DuiBox)` — [ONO-0407] Pixels the command at offset `i` of `draw.cmds` may touch, before clipping, into `b` (empty for CLIP). Generous where the exact extent is costly to know (text: half a line on every side for glyph overhang; shadows: twice the blur), never too small: the dirty-rectangle repaint relies on it.
- `dui_xform_bounds(draw: UiDrawList, at: int, b: DuiBox)` — Replace the pixel box `b` (what a command touches in its own coordinates, `dui_cmd_bounds`) by the box of its image under the matrix stored at `draw.ext[at]` (the `p1` of the XFORM command in force; 0 or an offset outside `ext` leaves `b` alone). One pixel generous on every side.
- `dui_fb_to_ppm(fb: UiFramebuffer) -> str` — The framebuffer as a plain-text PPM (P3) image, alpha dropped. For looking at headless test output; write it with `fs.write_text`.

## `daomaiui.render.images_png`

- `dui_image_load_png(images: UiImages, path: str) -> int` — decode a PNG file (via `tigr_image`) and register it in the image store; returns the image id (>= 1), or 0 when it cannot be decoded. A file that cannot be opened stops the program.
- `dui_image_load_png_bytes(images: UiImages, data: list[int]) -> int` — the same from raw bytes. `dui_image_register_png(images, img)` registers an already-decoded `PngImage`.
