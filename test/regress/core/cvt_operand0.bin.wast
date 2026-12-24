(module definition binary
  "\00\61\73\6d\01\00\00\00\01\a2\80\80\80\00\06\60"
  "\01\7e\01\7e\60\01\7e\02\7e\7d\60\01\7e\02\7e\7c"
  "\60\01\7d\01\7d\60\01\7c\01\7c\60\01\7c\02\7e\7c"
  "\03\89\80\80\80\00\08\00\00\01\02\03\04\04\05\07"
  "\a9\81\80\80\00\08\11\66\33\32\5f\63\6f\6e\76\65"
  "\72\74\5f\69\36\34\5f\75\00\00\11\66\36\34\5f\63"
  "\6f\6e\76\65\72\74\5f\69\36\34\5f\75\00\01\15\66"
  "\33\32\5f\63\6f\6e\76\65\72\74\5f\69\36\34\5f\75"
  "\5f\74\65\65\00\02\15\66\36\34\5f\63\6f\6e\76\65"
  "\72\74\5f\69\36\34\5f\75\5f\74\65\65\00\03\0f\69"
  "\36\34\5f\74\72\75\6e\63\5f\66\33\32\5f\75\00\04"
  "\0f\69\36\34\5f\74\72\75\6e\63\5f\66\36\34\5f\75"
  "\00\05\13\69\36\34\5f\74\72\75\6e\63\5f\73\61\74"
  "\5f\66\36\34\5f\75\00\06\13\69\36\34\5f\74\72\75"
  "\6e\63\5f\66\36\34\5f\75\5f\74\65\65\00\07\0a\95"
  "\81\80\80\00\08\88\80\80\80\00\00\20\00\b5\1a\20"
  "\00\0b\88\80\80\80\00\00\20\00\ba\1a\20\00\0b\94"
  "\80\80\80\00\02\01\7e\01\7d\20\00\42\00\7c\22\01"
  "\b5\21\02\20\01\20\02\0b\94\80\80\80\00\02\01\7e"
  "\01\7c\20\00\42\00\7c\22\01\ba\21\02\20\01\20\02"
  "\0b\88\80\80\80\00\00\20\00\af\1a\20\00\0b\88\80"
  "\80\80\00\00\20\00\b1\1a\20\00\0b\89\80\80\80\00"
  "\00\20\00\fc\07\1a\20\00\0b\9b\80\80\80\00\02\01"
  "\7c\01\7e\20\00\44\00\00\00\00\00\00\00\00\a0\22"
  "\01\b1\21\02\20\02\20\01\0b"
)
(module instance)
(assert_return (invoke "f32_convert_i64_u" (i64.const 0x7)) (i64.const 0x7))
(assert_return
  (invoke "f32_convert_i64_u" (i64.const 0x8000_0000_0000_0403))
  (i64.const 0x8000_0000_0000_0403)
)
(assert_return (invoke "f64_convert_i64_u" (i64.const 0x7)) (i64.const 0x7))
(assert_return
  (invoke "f64_convert_i64_u" (i64.const 0x8000_0000_0000_0403))
  (i64.const 0x8000_0000_0000_0403)
)
(assert_return
  (invoke "f64_convert_i64_u" (i64.const 0xffff_ffff_ffff_ffff))
  (i64.const 0xffff_ffff_ffff_ffff)
)
(assert_return
  (invoke "f32_convert_i64_u_tee" (i64.const 0xffff_ffff_ffff_ffff))
  (i64.const 0xffff_ffff_ffff_ffff)
  (f32.const 0x1p+64)
)
(assert_return
  (invoke "f64_convert_i64_u_tee" (i64.const 0xffff_ffff_ffff_ffff))
  (i64.const 0xffff_ffff_ffff_ffff)
  (f64.const 0x1p+64)
)
(assert_return
  (invoke "f64_convert_i64_u_tee" (i64.const 0x8000_0000_0000_0400))
  (i64.const 0x8000_0000_0000_0400)
  (f64.const 0x1p+63)
)
(assert_return
  (invoke "f64_convert_i64_u_tee" (i64.const 0x8000_0000_0000_0401))
  (i64.const 0x8000_0000_0000_0401)
  (f64.const 0x1.0000_0000_0000_1p+63)
)
(assert_return
  (invoke "f32_convert_i64_u_tee" (i64.const 0x8000_0080_0000_0000))
  (i64.const 0x8000_0080_0000_0000)
  (f32.const 0x1p+63)
)
(assert_return
  (invoke "f32_convert_i64_u_tee" (i64.const 0x8000_0080_0000_0001))
  (i64.const 0x8000_0080_0000_0001)
  (f32.const 0x1.0000_02p+63)
)
(assert_return
  (invoke "i64_trunc_f32_u" (f32.const 0x1.8p+0))
  (f32.const 0x1.8p+0)
)
(assert_return
  (invoke "i64_trunc_f32_u" (f32.const 0x1.8p+63))
  (f32.const 0x1.8p+63)
)
(assert_return
  (invoke "i64_trunc_f64_u" (f64.const 0x1.8p+0))
  (f64.const 0x1.8p+0)
)
(assert_return
  (invoke "i64_trunc_f64_u" (f64.const 0x1.8p+63))
  (f64.const 0x1.8p+63)
)
(assert_return
  (invoke "i64_trunc_sat_f64_u" (f64.const 0x1.8p+63))
  (f64.const 0x1.8p+63)
)
(assert_return
  (invoke "i64_trunc_f64_u_tee" (f64.const 0x1.8p+63))
  (i64.const 0xc000_0000_0000_0000)
  (f64.const 0x1.8p+63)
)
