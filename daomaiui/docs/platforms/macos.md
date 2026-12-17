# macOS window backend

`daomaiui.platform.macos.UiWindow` is a small Cocoa adapter for macOS x64 and
Apple Silicon. It has the same scalar event-record and framebuffer contract as
the Linux adapter; Cocoa objects stay inside `native/macos`.

Build the shim as a dynamic library and place it beside the application:

```sh
clang -fobjc-arc -dynamiclib -framework Cocoa -framework CoreGraphics \
  native/macos/daomaiui_macos.m -o libdaomaiui_macos.dylib
```

The adapter is intentionally not a second renderer. DaoMaiUI still rasterizes
the shared framebuffer; Cocoa only owns the window, event queue and presentation
surface. The native macOS helper's virtualization lifecycle is independent from
this UI library.
