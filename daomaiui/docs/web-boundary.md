# Web boundary

DaoMaiUI has three deliberately different web delivery modes:

- `server` is the default. Tigr owns the view model, business handlers and
  HTML/CSS rendering. It emits no JavaScript and remains usable with scripting
  disabled.
- `enhanced` adds only explicitly requested browser capabilities. The emitted
  JavaScript is a small host adapter for DOM replacement, `fetch` and the
  realtime event bridge; it is not the application state machine.
- `wasm` runs Tigr client code in WebAssembly, but still needs a browser host
  to bootstrap the module and connect DOM, events and WebSocket/fetch APIs.

Therefore “Tigr thuần” for a router means that state, validation, routing,
projection and mutation logic live in Tigr. It does not mean that a browser can
receive WebSocket or DOM events without a host layer. Keep that layer explicit
and bounded, and keep a server-rendered fallback for every important operation.

MCP is a debug/inspection boundary (`daomaiui-mcp` over stdio). It must not be
put in the production web path or treated as the browser transport.

For the router, the recommended deployment is:

1. Tigr HTTP agent serves the authenticated `WebDocument` projection.
2. `server` mode is the baseline and fallback.
3. The small realtime host subscribes to the DataHub change stream and dispatches
   `tigr-change`; stale revisions are rejected by the Tigr projection.
4. MCP is enabled only in a separately built debug image.
