;; A loop followed by a legacy try/catch, which allocates an exnref frame variable slot.
(module
  (tag $e)
  (func (export "main")
    (local $x i32)
    (local.set $x (i32.const 3))
    (loop $l
      (local.set $x (i32.sub (local.get $x) (i32.const 1)))
      (br_if $l (local.get $x)))
    (try (do (throw $e)) (catch_all))))
