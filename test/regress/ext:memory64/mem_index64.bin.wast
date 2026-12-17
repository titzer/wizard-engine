(module definition binary
  "\00\61\73\6d\01\00\00\00\01\a9\80\80\80\00\08\60"
  "\01\7e\01\7f\60\01\7e\01\7e\60\01\7e\01\7d\60\01"
  "\7e\01\7c\60\01\7f\01\7f\60\02\7e\7f\00\60\02\7e"
  "\7e\00\60\02\7e\7c\00\03\91\80\80\80\00\10\00\00"
  "\00\00\01\01\02\03\01\04\05\05\05\06\07\06\05\8a"
  "\80\80\80\00\03\01\01\01\05\01\01\05\02\02\07\c0"
  "\81\80\80\00\10\09\6c\6f\61\64\38\5f\75\5f\31\00"
  "\00\09\6c\6f\61\64\38\5f\73\5f\31\00\01\0a\6c\6f"
  "\61\64\31\36\5f\75\5f\31\00\02\08\6c\6f\61\64\33"
  "\32\5f\31\00\03\08\6c\6f\61\64\36\34\5f\31\00\04"
  "\0a\6c\6f\61\64\33\32\5f\75\5f\31\00\05\09\6c\6f"
  "\61\64\66\33\32\5f\31\00\06\09\6c\6f\61\64\66\36"
  "\34\5f\31\00\07\08\6c\6f\61\64\36\34\5f\32\00\08"
  "\09\6c\6f\61\64\38\5f\75\5f\30\00\09\08\73\74\6f"
  "\72\65\38\5f\31\00\0a\09\73\74\6f\72\65\31\36\5f"
  "\31\00\0b\09\73\74\6f\72\65\33\32\5f\31\00\0c\09"
  "\73\74\6f\72\65\36\34\5f\31\00\0d\0a\73\74\6f\72"
  "\65\66\36\34\5f\31\00\0e\09\73\74\6f\72\65\36\34"
  "\5f\32\00\0f\0a\e0\81\80\80\00\10\88\80\80\80\00"
  "\00\20\00\2d\40\01\00\0b\88\80\80\80\00\00\20\00"
  "\2c\40\01\01\0b\88\80\80\80\00\00\20\00\2f\41\01"
  "\02\0b\88\80\80\80\00\00\20\00\28\42\01\00\0b\88"
  "\80\80\80\00\00\20\00\29\43\01\00\0b\88\80\80\80"
  "\00\00\20\00\35\42\01\04\0b\88\80\80\80\00\00\20"
  "\00\2a\42\01\00\0b\88\80\80\80\00\00\20\00\2b\43"
  "\01\00\0b\8a\80\80\80\00\00\20\00\29\43\02\80\80"
  "\04\0b\87\80\80\80\00\00\20\00\2d\00\00\0b\8a\80"
  "\80\80\00\00\20\00\20\01\3a\40\01\00\0b\8a\80\80"
  "\80\00\00\20\00\20\01\3b\41\01\02\0b\8a\80\80\80"
  "\00\00\20\00\20\01\36\42\01\00\0b\8a\80\80\80\00"
  "\00\20\00\20\01\37\43\01\00\0b\8a\80\80\80\00\00"
  "\20\00\20\01\39\43\01\00\0b\8c\80\80\80\00\00\20"
  "\00\20\01\37\43\02\80\80\04\0b\0b\ac\80\80\80\00"
  "\03\00\41\00\0b\08\01\02\03\04\05\06\07\08\02\01"
  "\42\00\0b\08\a1\a2\a3\a4\a5\a6\a7\a8\02\02\42\80"
  "\80\04\0b\08\b1\b2\b3\b4\b5\b6\b7\b8"
)
(module instance)
(assert_return (invoke "load8_u_1" (i64.const 0x0)) (i32.const 0xa1))
(assert_return (invoke "load8_u_1" (i64.const 0x7)) (i32.const 0xa8))
(assert_return (invoke "load8_u_1" (i64.const 0x8)) (i32.const 0x0))
(assert_return (invoke "load8_s_1" (i64.const 0x0)) (i32.const 0xffff_ffa2))
(assert_return (invoke "load16_u_1" (i64.const 0x0)) (i32.const 0xa4a3))
(assert_return (invoke "load32_1" (i64.const 0x0)) (i32.const 0xa4a3_a2a1))
(assert_return
  (invoke "load64_1" (i64.const 0x0))
  (i64.const 0xa8a7_a6a5_a4a3_a2a1)
)
(assert_return (invoke "load32_u_1" (i64.const 0x0)) (i64.const 0xa8a7_a6a5))
(assert_return (invoke "loadf32_1" (i64.const 0x8)) (f32.const 0x0p+0))
(assert_return (invoke "loadf64_1" (i64.const 0x8)) (f64.const 0x0p+0))
(assert_return
  (invoke "load64_2" (i64.const 0x0))
  (i64.const 0xb8b7_b6b5_b4b3_b2b1)
)
(assert_return (invoke "load8_u_0" (i32.const 0x0)) (i32.const 0x1))
(assert_return (invoke "store8_1" (i64.const 0x100) (i32.const 0x1234)))
(assert_return (invoke "load8_u_1" (i64.const 0x100)) (i32.const 0x34))
(assert_return (invoke "store16_1" (i64.const 0x100) (i32.const 0x5678)))
(assert_return (invoke "load16_u_1" (i64.const 0x100)) (i32.const 0x5678))
(assert_return (invoke "store32_1" (i64.const 0x200) (i32.const 0xdead_beef)))
(assert_return (invoke "load32_1" (i64.const 0x200)) (i32.const 0xdead_beef))
(assert_return
  (invoke "store64_1" (i64.const 0xfff8) (i64.const 0x102_0304_0506_0708))
)
(assert_return
  (invoke "load64_1" (i64.const 0xfff8))
  (i64.const 0x102_0304_0506_0708)
)
(assert_return (invoke "storef64_1" (i64.const 0x300) (f64.const 0x1.8p+0)))
(assert_return (invoke "loadf64_1" (i64.const 0x300)) (f64.const 0x1.8p+0))
(assert_return
  (invoke "store64_2" (i64.const 0x8) (i64.const 0x1122_3344_5566_7788))
)
(assert_return
  (invoke "load64_2" (i64.const 0x8))
  (i64.const 0x1122_3344_5566_7788)
)
(assert_return (invoke "load8_u_0" (i32.const 0x100)) (i32.const 0x0))
(assert_return (invoke "load8_u_0" (i32.const 0x0)) (i32.const 0x1))
(assert_trap
  (invoke "load8_u_1" (i64.const 0x1_0000))
  "out of bounds memory access"
)
(assert_trap
  (invoke "load64_1" (i64.const 0xfff9))
  "out of bounds memory access"
)
(assert_trap
  (invoke "load8_u_1" (i64.const 0x1_0000_0000))
  "out of bounds memory access"
)
(assert_trap
  (invoke "load8_u_1" (i64.const 0xffff_ffff_ffff_ffff))
  "out of bounds memory access"
)
(assert_trap
  (invoke "load64_2" (i64.const 0x1_0000))
  "out of bounds memory access"
)
(assert_trap
  (invoke "store8_1" (i64.const 0x1_0000) (i32.const 0x0))
  "out of bounds memory access"
)
(assert_trap
  (invoke "store64_1" (i64.const 0xfff9) (i64.const 0x0))
  "out of bounds memory access"
)
(assert_trap
  (invoke "store64_2" (i64.const 0xffff_ffff_ffff_ffff) (i64.const 0x0))
  "out of bounds memory access"
)
