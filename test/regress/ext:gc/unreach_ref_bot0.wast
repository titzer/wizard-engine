(assert_invalid
  (module (func $type-after-ref.as_non_null
    (unreachable) (ref.as_non_null) (f32.abs)))
  "type mismatch"
)
(assert_invalid
  (module (func $type-num-after-ref.as_non_null (result i32)
    (unreachable) (ref.as_non_null) (i32.eqz)))
  "type mismatch"
)
(assert_invalid
  (module (func $type-ret-after-ref.as_non_null (result i32)
    (unreachable) (ref.as_non_null)))
  "type mismatch"
)
(assert_invalid
  (module (func $type-num-after-br_on_null (result i32)
    (block (unreachable) (br_on_null 0) (i32.eqz) (return))
    (i32.const 0)))
  "type mismatch"
)
(assert_invalid
  (module (func $type-select-ref-after-ref.as_non_null
    (unreachable) (ref.as_non_null) (i32.const 0) (select) (drop)))
  "type mismatch"
)
(assert_invalid
  (module (func $type-select-ref-vs-num-after-ref.as_non_null (result i32)
    (unreachable) (ref.as_non_null) (i32.const 1) (i32.const 0) (select)))
  "type mismatch"
)
(assert_invalid
  (module (func $type-br_on_non_null-label-num (result i32)
    (block (result i32) (unreachable) (br_on_non_null 0) (i32.const 0))))
  "type mismatch"
)
(assert_invalid
  (module (func $type-br_on_null-label-arg (result i32)
    (block (result i32) (unreachable) (f32.const 0) (ref.null func) (br_on_null 0) (drop))))
  "type mismatch"
)

(module
  (type $s (struct (field i32)))
  (type $a (array i32))
  (type $f (func (result i32)))
  (func (export "as_any") (result anyref) (unreachable) (ref.as_non_null))
  (func (export "as_extern") (result (ref extern)) (unreachable) (ref.as_non_null))
  (func (export "as_func") (result (ref $f)) (unreachable) (ref.as_non_null))
  (func (export "is_null") (result i32) (unreachable) (ref.as_non_null) (ref.is_null))
  (func (export "struct_get") (result i32) (unreachable) (ref.as_non_null) (struct.get $s 0))
  (func (export "array_len") (result i32) (unreachable) (ref.as_non_null) (array.len))
  (func (export "call_ref") (result i32) (unreachable) (ref.as_non_null) (call_ref $f))
  (func (export "ref_eq") (result i32) (unreachable) (ref.as_non_null) (ref.null none) (ref.eq))
  (func (export "drop") (unreachable) (ref.as_non_null) (drop))
  (func (export "typed_select") (result anyref)
    (unreachable) (ref.as_non_null) (ref.null any) (i32.const 0) (select (result anyref)))
  (func (export "br_on_null") (result (ref $s))
    (block (unreachable) (br_on_null 0) (return))
    (unreachable))
  (func (export "br_on_non_null") (result (ref $s))
    (block (result (ref $s)) (unreachable) (br_on_non_null 0) (unreachable)))
  (func (export "local") (local $x (ref null $a))
    (unreachable) (ref.as_non_null) (local.set $x))
)
(assert_trap (invoke "as_any") "unreachable")
(assert_trap (invoke "is_null") "unreachable")
(assert_trap (invoke "br_on_null") "unreachable")
(assert_trap (invoke "br_on_non_null") "unreachable")
