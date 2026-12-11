;; "fv:" with no name is rejected
(module
  (func (export "wasm:opcode:br_if (fv:)") (param i32))
)
