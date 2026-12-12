;; Frame variable in a function that also has a legacy exnref slot (exercises slot offsetting)
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))

  ;; count each br_if into frame var $cnt
  (func (export "wasm:opcode:br_if (fv:$cnt) -> (fv:$cnt)") (param $cnt i32) (result i32)
    (i32.add (local.get $cnt) (i32.const 1)))

  (func (export "wasm:func:exit (fv:$cnt)") (param $cnt i32)
    (call $putc (i32.const 99)) (call $putc (i32.const 58)) ;; "c:"
    (call $puti (local.get $cnt))
    (call $putc (i32.const 10))))
