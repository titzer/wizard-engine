;; The same frame variable bound with different types is rejected
(module
  (func (export "wasm:func:entry (fv:$x)") (param i32))
  (func (export "wasm:func:exit (fv:$x)") (param i64))
)
