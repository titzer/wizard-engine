(assert_invalid
  (module
    (type $t (func))
    (func $f (type $t))
    (table 1 (ref null $t))
    (elem (i32.const 0) func $f))
  "type mismatch"
)
(assert_invalid
  (module (func $f) (table 1 externref) (elem (i32.const 0) $f))
  "type mismatch"
)

(assert_invalid
  (module
    (type $t (func))
    (func $f (type $t))
    (table 1 funcref)
    (table 1 (ref null $t))
    (elem (table 1) (i32.const 0) func $f))
  "type mismatch"
)
(assert_invalid
  (module
    (func $f)
    (table 1 funcref)
    (table 1 externref)
    (elem (table 1) (i32.const 0) func $f))
  "type mismatch"
)

(assert_invalid
  (module
    (type $t (func))
    (func $f (type $t))
    (table 1 (ref null $t))
    (elem (i32.const 0) funcref (ref.func $f)))
  "type mismatch"
)
(assert_invalid
  (module (table 1 externref) (elem (i32.const 0) funcref (ref.null func)))
  "type mismatch"
)

(assert_invalid
  (module
    (func $f)
    (table 1 (ref func) (ref.func $f))
    (elem (i32.const 0) funcref (ref.func $f)))
  "type mismatch"
)

(assert_invalid
  (module (table 1 funcref) (elem (i32.const 0) externref (ref.null extern)))
  "type mismatch"
)
(assert_invalid
  (module
    (type $t1 (func))
    (type $t2 (func (param i32)))
    (func $f (type $t1))
    (table 1 (ref null $t2))
    (elem (i32.const 0) (ref $t1) (ref.func $f)))
  "type mismatch"
)
(assert_invalid
  (module
    (type $t (func))
    (func $f (type $t))
    (table 1 funcref)
    (table 1 (ref null $t))
    (elem (table 1) (i32.const 0) funcref (ref.func $f)))
  "type mismatch"
)

(module
  (type $t (func))
  (func $f (type $t))
  (table 1 (ref null $t))
  (elem func $f)
  (elem declare func $f)
  (elem funcref (ref.func $f))
)

(assert_invalid
  (module
    (type $t (func))
    (func $f (type $t))
    (table $tab 1 (ref null $t))
    (elem $e func $f)
    (func (table.init $tab $e (i32.const 0) (i32.const 0) (i32.const 1))))
  "type mismatch"
)
(assert_invalid
  (module
    (func $f)
    (table $t 1 externref)
    (elem $e funcref (ref.func $f))
    (func (table.init $t $e (i32.const 0) (i32.const 0) (i32.const 1))))
  "type mismatch"
)
(assert_invalid
  (module
    (table $t 1 funcref)
    (elem $e externref (ref.null extern))
    (func (table.init $t $e (i32.const 0) (i32.const 0) (i32.const 1))))
  "type mismatch"
)

(module
  (type $t (sub (func (result i32))))
  (type $u (sub $t (func (result i32))))
  (func $f (type $t) (i32.const 11))
  (func $g (type $u) (i32.const 22))
  (table $plain 4 funcref)
  (table $typed 4 (ref null $t))
  (elem (i32.const 0) func $f)
  (elem (table $plain) (i32.const 1) func $g)
  (elem (i32.const 2) funcref (ref.func $f))
  (elem (table $typed) (i32.const 0) (ref $t) (ref.func $f))
  (elem (table $typed) (i32.const 1) (ref $u) (ref.func $g))
  (elem (table $typed) (i32.const 2) (ref null $t) (ref.null $t))
  (elem $e (ref $u) (ref.func $g))
  (func (export "init") (table.init $typed $e (i32.const 3) (i32.const 0) (i32.const 1)))
  (func (export "call_plain") (param i32) (result i32)
    (call_indirect $plain (type $t) (local.get 0)))
  (func (export "call_typed") (param i32) (result i32)
    (call_ref $t (table.get $typed (local.get 0))))
)
(assert_return (invoke "call_plain" (i32.const 0)) (i32.const 11))
(assert_return (invoke "call_plain" (i32.const 1)) (i32.const 22))
(assert_return (invoke "call_plain" (i32.const 2)) (i32.const 11))
(assert_return (invoke "call_typed" (i32.const 0)) (i32.const 11))
(assert_return (invoke "call_typed" (i32.const 1)) (i32.const 22))
(assert_trap (invoke "call_typed" (i32.const 2)) "null function reference")
(assert_return (invoke "init"))
(assert_return (invoke "call_typed" (i32.const 3)) (i32.const 22))
(module
  (type $a (array (ref func)))
  (func $f (result i32) (i32.const 33))
  (func $g (result i32) (i32.const 44))
  (table $t0 2 (ref func) (ref.func $f))
  (table $t1 2 (ref func) (ref.func $f))
  (elem (i32.const 0) func $g)
  (elem (table $t1) (i32.const 1) func $g)
  (elem $p func $g $f)
  (elem declare func $f)
  (func (export "init") (table.init $t1 $p (i32.const 0) (i32.const 0) (i32.const 1)))
  (func (export "call0") (param i32) (result i32)
    (call_indirect $t0 (result i32) (local.get 0)))
  (func (export "call1") (param i32) (result i32)
    (call_indirect $t1 (result i32) (local.get 0)))
  (func (export "array_len") (result i32)
    (array.len (array.new_elem $a $p (i32.const 0) (i32.const 2))))
)
(assert_return (invoke "call0" (i32.const 0)) (i32.const 44))
(assert_return (invoke "call0" (i32.const 1)) (i32.const 33))
(assert_return (invoke "call1" (i32.const 0)) (i32.const 33))
(assert_return (invoke "call1" (i32.const 1)) (i32.const 44))
(assert_return (invoke "init"))
(assert_return (invoke "call1" (i32.const 0)) (i32.const 44))
(assert_return (invoke "array_len") (i32.const 2))
