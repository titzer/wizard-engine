;; Increment counter on each loop iteration
(module
  (import "wizeng" "puti" (func $puti (param i32)))
  (import "wizeng" "putc" (func $putc (param i32)))
  (global $first (mut i32) (i32.const 1))

  ;; target the `br_if $l`
  (func $pred (export "$pred") (param $fid i32) (param $pc i32) (result i32)
    (i32.and
      (i32.eq (local.get $fid) (i32.const 4))
      (i32.eq (local.get $pc)  (i32.const 26))
    )
  )

  (func $fid_pred (export "$fid_pred") (param $fid i32) (result i32)
    (i32.eq (local.get $fid) (i32.const 4))
  )

  ;; Request a frame variable for this probe, gets the value and returns its new value
  (func $probe0 (export "wasm:opcode:br_if / $pred(fid, pc) / (fv:$cnt) -> (fv:$cnt)") (param $cnt i32) (result i32)
    (i32.add
        (local.get $cnt)
        (i32.const 1)
    )
  )

  ;; NOTE: frame variables can be shared between probes (slot lives on the active function frame)
  ;;       to share a frame variable, the name must match, e.g.:
  (func $probe1 (export "wasm:opcode:loop / $fid_pred(fid) / (fv:$cnt) -> (fv:$cnt)") (param $cnt i32) (result i32)
    ;; $cnt is the same frame var as $probe0's above
    ;; (if (i32.eq (local.get $cnt) (i32.const 1))
    ;;     (then
    ;;         (i32.mul
    ;;             (local.get $cnt)
    ;;             (i32.const 100)
    ;;         )
    ;;         return
    ;;     )
    ;; )
    local.get $cnt
    return
  )
  (func $probe2 (export "wasm:opcode:br_if (fv:$other)") (param $other i32)
    ;; ... do nothing, just declare the other frame var!
  )

  (func $func_exit (export "wasm:func:exit / $fid_pred(fid) / (fv:$cnt, fv:$other)") (param $cnt i32) (param $other i32)
    (if (global.get $first)
        (then
            (call $putc (i32.const 99))   ;; 'c'
            (call $putc (i32.const 58))   ;; ':'
            (call $puti (local.get $cnt)) ;; $cnt
            (call $putc (i32.const 10))   ;; '\n'

            (call $putc (i32.const 111))    ;; 'o'
            (call $putc (i32.const 58))     ;; ':'
            (call $puti (local.get $other)) ;; $other
            (call $putc (i32.const 10))     ;; '\n'
            (global.set $first (i32.const 0))
        )
    )
  )
)
