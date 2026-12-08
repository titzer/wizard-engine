(assert_invalid
  (module binary
    "\00\61\73\6d\01\00\00\00"
    "\01\07\01"
    "\50\01\00\60\00\00"
  )
  "forward use of type"
)

(assert_invalid
  (module binary
    "\00\61\73\6d\01\00\00\00"
    "\01\09\01"
    "\4e\01"
    "\50\01\00\60\00\00"
  )
  "forward use of type"
)

(assert_invalid
  (module
    (rec
      (type $a (sub $b (func)))
      (type $b (sub (func)))
    )
  )
  "forward use of type"
)

(assert_invalid
  (module
    (type $a (sub $b (func)))
    (type $b (sub (func)))
  )
  "unknown type"
)

(assert_invalid
  (module binary
    "\00\61\73\6d\01\00\00\00"
    "\01\0c\02"
    "\50\00\60\00\00"
    "\50\01\01\60\00\00"
  )
  "forward use of type"
)

(module
  (rec
    (type $a (sub (func)))
    (type $b (sub $a (func)))
  )
  (func $f (type $b))
  (elem declare func $f)
  (func (export "run") (result i32)
    (ref.test (ref $a) (ref.func $f))
  )
)
(assert_return (invoke "run") (i32.const 1))

(module
  (type $a (sub (func)))
  (type $b (sub $a (func)))
  (func $f (type $b))
  (elem declare func $f)
  (func (export "run") (result i32)
    (ref.test (ref $a) (ref.func $f))
  )
)
(assert_return (invoke "run") (i32.const 1))
