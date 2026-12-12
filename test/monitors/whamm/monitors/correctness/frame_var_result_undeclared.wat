;; A probe that returns a value without declaring results in the rule spec rejected
(module
  (func (export "wasm:opcode:br_if") (result i32)
    (i32.const 0)
  )
)
