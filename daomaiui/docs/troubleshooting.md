# Troubleshooting

| Symptom | Cause and fix |
| --- | --- |
| Building from a source checkout fails on a submodule import with "not supported yet" | Add `--path .` to the `daomai build` command. Installed modules need no `--path`. |
| A window program does not run with `daomai run` | It needs the Windows API. Use `daomai build`. |
| Import of `daomaiui.render.images_png` or `daomaiui.debug.server` fails | Install the optional package: `tigr_image`, or `tigr_net` (and `tigr_json` for the MCP server). |
| Text in Thai, emoji or CJK shows as empty boxes | Those fonts are not bundled. See [fonts](fonts-icons-images.md). |
| Two widgets react together | Same label, same id. Add `push_id_str` / `push_id_int` around them. `ui.id_clashes` counts clashes. |
| `cannot open file` when loading a PNG | The file is missing. Check `fs.exists(path)` first. |
| Springs have no width on the first frame | A row measures the previous frame and asks for one more. |

## Debug inspector

| Symptom | Cause and fix |
| --- | --- |
| Requests hang while the app is idle | The window waits for input. Pass a finite wait to `UiWindow.poll`, such as 50 ms. |
| `dbg.ok` is `False` | The port is taken. Use another one. |
| 401 | Wrong or missing `Authorization: Bearer <token>`. |
| 403 | The `Host` header must be `127.0.0.1:<port>` or `localhost:<port>`. |
| `kind` is `unknown`, `state` is empty | The first request can arrive before details are recorded; ask again. A custom widget must name its kind. |
| MCP tool says no app is listening | Start the app first and check the port in the client settings. |
