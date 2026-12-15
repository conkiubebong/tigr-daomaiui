# Building and testing

Run these from a checkout of the repository. `--path .` is required for
submodule imports.

## Core

```sh
daomai build tests/test_dui_core.tg --path . --release -o module-test
./module-test
```

On Windows use `module-test.exe`.

## Image crop and rotation

```sh
daomai run --path . tests/test_image_rotation.tg
```

Checks each clockwise quarter turn with both filters, including rendering
the cropped image one dirty column at a time. Also checks that translated
images preserve sampling at integer and fractional positions, including
when the framebuffer or dirty region clips the destination.

## Fonts and icons

```sh
daomai run --path . tests/test_icon_font.tg
daomai run --path . tests/test_font_family.tg
```

## PNG (needs `tigr_image` and its dependencies checked out beside this repo)

```sh
daomai run --path . --path ../tigr_image --path ../tigr_checksums \
  --path ../tigr_deflate --path ../tigr_bytesutil \
  --path ../tigr_bytesutil/bytes_utils/exports tests/test_png_image.tg
```

## Debug inspector (needs `tigr_net` beside this repo)

```sh
daomai build tests/test_debug_state.tg --path . --release -o debug-state.exe
daomai build tests/test_debug_server.tg --path . --path ../tigr_net --release -o debug-server.exe
```

## Demos

Gallery, kit preview and font fixtures are in `tests/demo/`.
