	.section	__TEXT,__text,regular,pure_instructions
	.build_version macos, 14, 0	sdk_version 14, 4
	.globl	__Z8evaluateR5ModelRKNSt3__16vectorINS2_IdNS1_9allocatorIdEEEENS3_IS5_EEEES9_ ; -- Begin function _Z8evaluateR5ModelRKNSt3__16vectorINS2_IdNS1_9allocatorIdEEEENS3_IS5_EEEES9_
	.p2align	2
__Z8evaluateR5ModelRKNSt3__16vectorINS2_IdNS1_9allocatorIdEEEENS3_IS5_EEEES9_: ; @_Z8evaluateR5ModelRKNSt3__16vectorINS2_IdNS1_9allocatorIdEEEENS3_IS5_EEEES9_
Lfunc_begin0:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception0
; %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	ldp	x8, x9, [x1]
	cmp	x8, x9
	b.eq	LBB0_14
; %bb.1:
	mov	x19, x2
	ldp	x10, x11, [x2]
	cmp	x10, x11
	b.eq	LBB0_14
; %bb.2:
	sub	x9, x9, x8
	sub	x10, x11, x10
	cmp	x9, x10
	b.ne	LBB0_14
; %bb.3:
	mov	x20, x1
	mov	x21, x0
	mov	x22, #0
	mov	x23, #0
	mov	w24, #24
	mov	x25, #-6148914691236517206
	movk	x25, #43691
	b	LBB0_5
LBB0_4:                                 ;   in Loop: Header=BB0_5 Depth=1
	add	x23, x23, #1
	ldp	x8, x9, [x20]
	sub	x9, x9, x8
	asr	x9, x9, #3
	mul	x9, x9, x25
	cmp	x23, x9
	b.hs	LBB0_13
LBB0_5:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB0_7 Depth 2
                                        ;     Child Loop BB0_10 Depth 2
	madd	x1, x23, x24, x8
	add	x8, sp, #8
	mov	x0, x21
	bl	__ZN5Model7predictERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	ldp	x0, x8, [sp, #8]
	add	x10, x0, #8
	cmp	x0, x8
	ccmp	x10, x8, #4, ne
	mov	x9, x0
	b.eq	LBB0_8
; %bb.6:                                ;   in Loop: Header=BB0_5 Depth=1
	ldr	d0, [x0]
	mov	x9, x0
	mov	x11, x10
LBB0_7:                                 ;   Parent Loop BB0_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	d1, [x11], #8
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
	csel	x9, x10, x9, mi
	mov	x10, x11
	cmp	x11, x8
	b.ne	LBB0_7
LBB0_8:                                 ;   in Loop: Header=BB0_5 Depth=1
	sub	x8, x9, x0
	ldr	x9, [x19]
	madd	x10, x23, x24, x9
	ldp	x9, x10, [x10]
	add	x12, x9, #8
	cmp	x9, x10
	ccmp	x12, x10, #4, ne
	mov	x11, x9
	b.eq	LBB0_11
; %bb.9:                                ;   in Loop: Header=BB0_5 Depth=1
	ldr	d0, [x9]
	mov	x11, x9
	mov	x13, x12
LBB0_10:                                ;   Parent Loop BB0_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	d1, [x13], #8
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
	csel	x11, x12, x11, mi
	mov	x12, x13
	cmp	x13, x10
	b.ne	LBB0_10
LBB0_11:                                ;   in Loop: Header=BB0_5 Depth=1
	sub	x9, x11, x9
	cmp	x8, x9
	cinc	x22, x22, eq
	cbz	x0, LBB0_4
; %bb.12:                               ;   in Loop: Header=BB0_5 Depth=1
	str	x0, [sp, #16]
	bl	__ZdlPv
	b	LBB0_4
LBB0_13:
	ucvtf	d0, x22
	ucvtf	d1, x9
	fdiv	d0, d0, d1
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB0_14:
	mov	w0, #16
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp0:
Lloh0:
	adrp	x1, l_.str@PAGE
Lloh1:
	add	x1, x1, l_.str@PAGEOFF
	bl	__ZNSt16invalid_argumentC1B8ue170006EPKc
Ltmp1:
; %bb.15:
Lloh2:
	adrp	x1, __ZTISt16invalid_argument@GOTPAGE
Lloh3:
	ldr	x1, [x1, __ZTISt16invalid_argument@GOTPAGEOFF]
Lloh4:
	adrp	x2, __ZNSt16invalid_argumentD1Ev@GOTPAGE
Lloh5:
	ldr	x2, [x2, __ZNSt16invalid_argumentD1Ev@GOTPAGEOFF]
	mov	x0, x19
	bl	___cxa_throw
LBB0_16:
Ltmp2:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpAdd	Lloh0, Lloh1
	.loh AdrpLdrGot	Lloh4, Lloh5
	.loh AdrpLdrGot	Lloh2, Lloh3
Lfunc_end0:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table0:
Lexception0:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end0-Lcst_begin0
Lcst_begin0:
	.uleb128 Lfunc_begin0-Lfunc_begin0      ; >> Call Site 1 <<
	.uleb128 Ltmp0-Lfunc_begin0             ;   Call between Lfunc_begin0 and Ltmp0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp0-Lfunc_begin0             ; >> Call Site 2 <<
	.uleb128 Ltmp1-Ltmp0                    ;   Call between Ltmp0 and Ltmp1
	.uleb128 Ltmp2-Lfunc_begin0             ;     jumps to Ltmp2
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp1-Lfunc_begin0             ; >> Call Site 3 <<
	.uleb128 Lfunc_end0-Ltmp1               ;   Call between Ltmp1 and Lfunc_end0
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt16invalid_argumentC1B8ue170006EPKc ; -- Begin function _ZNSt16invalid_argumentC1B8ue170006EPKc
	.globl	__ZNSt16invalid_argumentC1B8ue170006EPKc
	.weak_def_can_be_hidden	__ZNSt16invalid_argumentC1B8ue170006EPKc
	.p2align	2
__ZNSt16invalid_argumentC1B8ue170006EPKc: ; @_ZNSt16invalid_argumentC1B8ue170006EPKc
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	__ZNSt11logic_errorC2EPKc
Lloh6:
	adrp	x8, __ZTVSt16invalid_argument@GOTPAGE
Lloh7:
	ldr	x8, [x8, __ZTVSt16invalid_argument@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh6, Lloh7
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN5Model7predictERKNSt3__16vectorIdNS0_9allocatorIdEEEE ; -- Begin function _ZN5Model7predictERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.weak_def_can_be_hidden	__ZN5Model7predictERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.p2align	2
__ZN5Model7predictERKNSt3__16vectorIdNS0_9allocatorIdEEEE: ; @_ZN5Model7predictERKNSt3__16vectorIdNS0_9allocatorIdEEEE
Lfunc_begin1:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception1
; %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x0
	mov	x19, x8
	stp	xzr, xzr, [x8]
	str	xzr, [x8, #16]
	ldp	x21, x8, [x1]
	subs	x22, x8, x21
	b.eq	LBB2_4
; %bb.1:
	tbnz	x22, #63, LBB2_11
; %bb.2:
Ltmp3:
	mov	x0, x22
	bl	__Znwm
Ltmp4:
; %bb.3:
	asr	x8, x22, #3
	str	x0, [x19]
	add	x23, x0, x8, lsl #3
	str	x23, [x19, #16]
	mov	x1, x21
	mov	x2, x22
	bl	_memcpy
	str	x23, [x19, #8]
LBB2_4:
	ldp	x21, x20, [x20]
	b	LBB2_6
LBB2_5:                                 ;   in Loop: Header=BB2_6 Depth=1
	ldur	q0, [sp, #8]
	str	q0, [x19]
	ldr	x8, [sp, #24]
	str	x8, [x19, #16]
	add	x21, x21, #8
LBB2_6:                                 ; =>This Inner Loop Header: Depth=1
	cmp	x21, x20
	b.eq	LBB2_10
; %bb.7:                                ;   in Loop: Header=BB2_6 Depth=1
	ldr	x0, [x21]
	ldr	x8, [x0]
	ldr	x9, [x8, #16]
Ltmp8:
	add	x8, sp, #8
	mov	x1, x19
	blr	x9
Ltmp9:
; %bb.8:                                ;   in Loop: Header=BB2_6 Depth=1
	ldr	x0, [x19]
	cbz	x0, LBB2_5
; %bb.9:                                ;   in Loop: Header=BB2_6 Depth=1
	str	x0, [x19, #8]
	bl	__ZdlPv
	stp	xzr, xzr, [x19]
	str	xzr, [x19, #16]
	b	LBB2_5
LBB2_10:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
LBB2_11:
Ltmp5:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp6:
; %bb.12:
	brk	#0x1
LBB2_13:
Ltmp7:
	b	LBB2_15
LBB2_14:
Ltmp10:
LBB2_15:
	mov	x20, x0
	ldr	x0, [x19]
	cbz	x0, LBB2_17
; %bb.16:
	str	x0, [x19, #8]
	bl	__ZdlPv
LBB2_17:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end1:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table2:
Lexception1:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end1-Lcst_begin1
Lcst_begin1:
	.uleb128 Ltmp3-Lfunc_begin1             ; >> Call Site 1 <<
	.uleb128 Ltmp4-Ltmp3                    ;   Call between Ltmp3 and Ltmp4
	.uleb128 Ltmp7-Lfunc_begin1             ;     jumps to Ltmp7
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp4-Lfunc_begin1             ; >> Call Site 2 <<
	.uleb128 Ltmp8-Ltmp4                    ;   Call between Ltmp4 and Ltmp8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp8-Lfunc_begin1             ; >> Call Site 3 <<
	.uleb128 Ltmp9-Ltmp8                    ;   Call between Ltmp8 and Ltmp9
	.uleb128 Ltmp10-Lfunc_begin1            ;     jumps to Ltmp10
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp5-Lfunc_begin1             ; >> Call Site 4 <<
	.uleb128 Ltmp6-Ltmp5                    ;   Call between Ltmp5 and Ltmp6
	.uleb128 Ltmp7-Lfunc_begin1             ;     jumps to Ltmp7
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp6-Lfunc_begin1             ; >> Call Site 5 <<
	.uleb128 Lfunc_end1-Ltmp6               ;   Call between Ltmp6 and Lfunc_end1
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__literal16,16byte_literals
	.p2align	4, 0x0                          ; -- Begin function main
lCPI3_0:
	.quad	1                               ; 0x1
	.quad	3                               ; 0x3
lCPI3_1:
	.quad	16                              ; 0x10
	.quad	1                               ; 0x1
lCPI3_2:
	.quad	16                              ; 0x10
	.quad	2                               ; 0x2
lCPI3_3:
	.quad	16                              ; 0x10
	.quad	3                               ; 0x3
lCPI3_4:
	.quad	32                              ; 0x20
	.quad	1                               ; 0x1
lCPI3_5:
	.quad	32                              ; 0x20
	.quad	2                               ; 0x2
	.section	__TEXT,__text,regular,pure_instructions
	.globl	_main
	.p2align	2
_main:                                  ; @main
Lfunc_begin2:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception2
; %bb.0:
	sub	sp, sp, #448
	.cfi_def_cfa_offset 448
	stp	d9, d8, [sp, #352]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #368]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #384]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #400]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #416]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #432]            ; 16-byte Folded Spill
	add	x29, sp, #432
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w27, -72
	.cfi_offset w28, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x19, x1
	cmp	w0, #1
	b.gt	LBB3_4
; %bb.1:
Lloh8:
	adrp	x0, __ZNSt3__14cerrE@GOTPAGE
Lloh9:
	ldr	x0, [x0, __ZNSt3__14cerrE@GOTPAGEOFF]
Lloh10:
	adrp	x1, l_.str.1@PAGE
Lloh11:
	add	x1, x1, l_.str.1@PAGEOFF
	mov	w2, #7
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
	mov	x20, x0
	ldr	x19, [x19]
	mov	x0, x19
	bl	_strlen
	mov	x2, x0
	mov	x0, x20
	mov	x1, x19
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Lloh12:
	adrp	x1, l_.str.2@PAGE
Lloh13:
	add	x1, x1, l_.str.2@PAGEOFF
	mov	w2, #20
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
	mov	x19, x0
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
	sub	x8, x29, #160
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp222:
Lloh14:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh15:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	sub	x0, x29, #160
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp223:
; %bb.2:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp224:
	mov	w1, #10
	blr	x8
Ltmp225:
; %bb.3:
	mov	x20, x0
	sub	x0, x29, #160
	bl	__ZNSt3__16localeD1Ev
	mov	x0, x19
	mov	x1, x20
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
	mov	w19, #1
	b	LBB3_215
LBB3_4:
	ldr	x20, [x19, #8]
	mov	x0, x20
	bl	_strlen
	mov	x8, #9223372036854775792
	cmp	x0, x8
	b.hs	LBB3_216
; %bb.5:
	mov	x19, x0
	cmp	x0, #23
	b.hs	LBB3_7
; %bb.6:
	sturb	w19, [x29, #-89]
	sub	x21, x29, #112
	cbnz	x19, LBB3_8
	b	LBB3_9
LBB3_7:
	orr	x8, x19, #0xf
	add	x22, x8, #1
	mov	x0, x22
	bl	__Znwm
	mov	x21, x0
	orr	x8, x22, #0x8000000000000000
	stp	x19, x8, [x29, #-104]
	stur	x0, [x29, #-112]
LBB3_8:
	mov	x0, x21
	mov	x1, x20
	mov	x2, x19
	bl	_memmove
LBB3_9:
	strb	wzr, [x21, x19]
Ltmp11:
Lloh16:
	adrp	x0, __ZNSt3__14coutE@GOTPAGE
Lloh17:
	ldr	x0, [x0, __ZNSt3__14coutE@GOTPAGEOFF]
Lloh18:
	adrp	x1, l_.str.3@PAGE
Lloh19:
	add	x1, x1, l_.str.3@PAGEOFF
	mov	w2, #22
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp12:
; %bb.10:
	ldurb	w8, [x29, #-89]
	sxtb	w9, w8
	ldp	x10, x11, [x29, #-112]
	cmp	w9, #0
	sub	x9, x29, #112
	csel	x1, x10, x9, lt
	csel	x2, x11, x8, lt
Ltmp13:
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp14:
; %bb.11:
	mov	x19, x0
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
Ltmp15:
	sub	x8, x29, #160
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp16:
; %bb.12:
Ltmp17:
Lloh20:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh21:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	sub	x0, x29, #160
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp18:
; %bb.13:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp19:
	mov	w1, #10
	blr	x8
Ltmp20:
; %bb.14:
	mov	x20, x0
	sub	x0, x29, #160
	bl	__ZNSt3__16localeD1Ev
Ltmp22:
	mov	x0, x19
	mov	x1, x20
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
Ltmp23:
; %bb.15:
Ltmp24:
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
Ltmp25:
; %bb.16:
Ltmp27:
	mov	x8, #-7378697629483820647
	movk	x8, #39322
	movk	x8, #16361, lsl #48
	fmov	d0, x8
	sub	x22, x29, #160
	sub	x8, x29, #160
	sub	x0, x29, #112
	mov	w1, #1
	mov	w2, #1
	bl	__ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb
Ltmp28:
; %bb.17:
Ltmp30:
Lloh22:
	adrp	x0, __ZNSt3__14coutE@GOTPAGE
Lloh23:
	ldr	x0, [x0, __ZNSt3__14coutE@GOTPAGEOFF]
Lloh24:
	adrp	x1, l_.str.4@PAGE
Lloh25:
	add	x1, x1, l_.str.4@PAGEOFF
	mov	w2, #7
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp31:
; %bb.18:
	ldp	x9, x8, [x29, #-160]
	sub	x8, x8, x9
	asr	x8, x8, #3
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	mul	x1, x8, x9
Ltmp32:
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEm
Ltmp33:
; %bb.19:
Ltmp34:
Lloh26:
	adrp	x1, l_.str.5@PAGE
Lloh27:
	add	x1, x1, l_.str.5@PAGEOFF
	mov	w2, #17
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp35:
; %bb.20:
	mov	x19, x0
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
Ltmp36:
	sub	x8, x29, #208
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp37:
; %bb.21:
Ltmp38:
Lloh28:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh29:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	sub	x0, x29, #208
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp39:
; %bb.22:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp40:
	mov	w1, #10
	blr	x8
Ltmp41:
; %bb.23:
	mov	x20, x0
	sub	x0, x29, #208
	bl	__ZNSt3__16localeD1Ev
Ltmp43:
	mov	x0, x19
	mov	x1, x20
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
Ltmp44:
; %bb.24:
Ltmp45:
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
Ltmp46:
; %bb.25:
Ltmp48:
	mov	x8, #-7378697629483820647
	movk	x8, #39322
	movk	x8, #16361, lsl #48
	fmov	d0, x8
	sub	x21, x29, #208
	sub	x8, x29, #208
	sub	x0, x29, #112
	mov	w1, #0
	mov	w2, #1
	bl	__ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb
Ltmp49:
; %bb.26:
Ltmp51:
Lloh30:
	adrp	x0, __ZNSt3__14coutE@GOTPAGE
Lloh31:
	ldr	x0, [x0, __ZNSt3__14coutE@GOTPAGEOFF]
Lloh32:
	adrp	x1, l_.str.4@PAGE
Lloh33:
	add	x1, x1, l_.str.4@PAGEOFF
	mov	w2, #7
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp52:
; %bb.27:
	ldp	x9, x8, [x29, #-208]
	sub	x8, x8, x9
	asr	x8, x8, #3
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	mul	x1, x8, x9
Ltmp53:
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEm
Ltmp54:
; %bb.28:
Ltmp55:
Lloh34:
	adrp	x1, l_.str.6@PAGE
Lloh35:
	add	x1, x1, l_.str.6@PAGEOFF
	mov	w2, #13
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp56:
; %bb.29:
	mov	x19, x0
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
Ltmp57:
	add	x8, sp, #96
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp58:
; %bb.30:
Ltmp59:
Lloh36:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh37:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	add	x0, sp, #96
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp60:
; %bb.31:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp61:
	mov	w1, #10
	blr	x8
Ltmp62:
; %bb.32:
	mov	x20, x0
	add	x0, sp, #96
	bl	__ZNSt3__16localeD1Ev
Ltmp64:
	mov	x0, x19
	mov	x1, x20
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
Ltmp65:
; %bb.33:
Ltmp66:
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
Ltmp67:
; %bb.34:
Ltmp69:
	add	x8, sp, #200
	sub	x0, x29, #160
	mov	w1, #28
	mov	w2, #28
	bl	__ZN10DataLoader17reshape_to_imagesERKNSt3__16vectorINS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEEmm
Ltmp70:
; %bb.35:
Ltmp72:
	add	x8, sp, #176
	sub	x0, x29, #208
	mov	w1, #28
	mov	w2, #28
	bl	__ZN10DataLoader17reshape_to_imagesERKNSt3__16vectorINS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEEmm
Ltmp73:
; %bb.36:
Ltmp75:
	add	x8, sp, #152
	add	x0, sp, #200
	mov	w1, #28
	mov	w2, #28
	mov	w3, #1
	bl	__ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm
Ltmp76:
; %bb.37:
Ltmp78:
	add	x8, sp, #128
	add	x0, sp, #176
	mov	w1, #28
	mov	w2, #28
	mov	w3, #1
	bl	__ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm
Ltmp79:
; %bb.38:
	stp	xzr, xzr, [sp, #96]
	mov	x8, #43516
	movk	x8, #54001, lsl #16
	movk	x8, #25165, lsl #32
	movk	x8, #16208, lsl #48
	stp	xzr, x8, [sp, #112]
Ltmp81:
	mov	w0, #152
	bl	__Znwm
Ltmp82:
; %bb.39:
	mov	x19, x0
Lloh38:
	adrp	x23, __ZTV6Conv2D@GOTPAGE
Lloh39:
	ldr	x23, [x23, __ZTV6Conv2D@GOTPAGEOFF]
	add	x8, x23, #16
	str	x8, [x0]
	mov	w8, #28
	dup.2d	v0, x8
Lloh40:
	adrp	x8, lCPI3_0@PAGE
Lloh41:
	ldr	q1, [x8, lCPI3_0@PAGEOFF]
	stur	q1, [x0, #24]
Lloh42:
	adrp	x8, lCPI3_1@PAGE
Lloh43:
	ldr	q1, [x8, lCPI3_1@PAGEOFF]
	stur	q1, [x0, #40]
	mov	w8, #1
	str	x8, [x0, #56]
	movi.2d	v1, #0000000000000000
	mov	x24, x0
	str	q1, [x24, #64]!
	stur	q0, [x0, #8]
	stp	q1, q1, [x0, #80]
	str	q1, [x0, #112]
	str	xzr, [x0, #128]
	stur	q0, [x0, #136]
Ltmp84:
	bl	__ZN6Conv2D18initialize_filtersEv
Ltmp85:
; %bb.40:
	str	x19, [sp, #88]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_42
; %bb.41:
	str	xzr, [sp, #88]
	str	x19, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_43
LBB3_42:
Ltmp87:
	add	x0, sp, #96
	add	x1, sp, #88
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp88:
LBB3_43:
	ldr	x0, [sp, #88]
	str	xzr, [sp, #88]
	cbz	x0, LBB3_45
; %bb.44:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_45:
Ltmp90:
	mov	w0, #32
	bl	__Znwm
Ltmp91:
; %bb.46:
Lloh44:
	adrp	x20, __ZTV4ReLU@GOTPAGE
Lloh45:
	ldr	x20, [x20, __ZTV4ReLU@GOTPAGEOFF]
	add	x8, x20, #16
	stp	x8, xzr, [x0]
	stp	xzr, xzr, [x0, #16]
	str	x0, [sp, #80]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_48
; %bb.47:
	str	xzr, [sp, #80]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_49
LBB3_48:
Ltmp93:
	add	x0, sp, #96
	add	x1, sp, #80
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp94:
LBB3_49:
	ldr	x0, [sp, #80]
	str	xzr, [sp, #80]
	cbz	x0, LBB3_51
; %bb.50:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_51:
Ltmp96:
	mov	w0, #112
	bl	__Znwm
Ltmp97:
; %bb.52:
Lloh46:
	adrp	x24, __ZTV9MaxPool2D@GOTPAGE
Lloh47:
	ldr	x24, [x24, __ZTV9MaxPool2D@GOTPAGEOFF]
	add	x8, x24, #16
	str	x8, [x0]
	mov	w8, #28
	dup.2d	v0, x8
	stur	q0, [x0, #8]
Lloh48:
	adrp	x8, lCPI3_2@PAGE
Lloh49:
	ldr	q0, [x8, lCPI3_2@PAGEOFF]
	stur	q0, [x0, #24]
	mov	w8, #2
	str	x8, [x0, #40]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #48]
	mov	w8, #14
	dup.2d	v1, x8
	stp	q0, q1, [x0, #80]
	str	x0, [sp, #72]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_54
; %bb.53:
	str	xzr, [sp, #72]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_55
LBB3_54:
Ltmp99:
	add	x0, sp, #96
	add	x1, sp, #72
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp100:
LBB3_55:
	ldr	x0, [sp, #72]
	str	xzr, [sp, #72]
	cbz	x0, LBB3_57
; %bb.56:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_57:
Ltmp102:
	mov	w0, #152
	bl	__Znwm
Ltmp103:
; %bb.58:
	mov	x19, x0
	add	x8, x23, #16
	str	x8, [x0]
	mov	w8, #14
	dup.2d	v0, x8
Lloh50:
	adrp	x8, lCPI3_3@PAGE
Lloh51:
	ldr	q1, [x8, lCPI3_3@PAGEOFF]
	stur	q1, [x0, #24]
Lloh52:
	adrp	x8, lCPI3_4@PAGE
Lloh53:
	ldr	q1, [x8, lCPI3_4@PAGEOFF]
	stur	q1, [x0, #40]
	mov	w8, #1
	str	x8, [x0, #56]
	movi.2d	v1, #0000000000000000
	mov	x23, x0
	str	q1, [x23, #64]!
	stur	q0, [x0, #8]
	stp	q1, q1, [x0, #80]
	str	q1, [x0, #112]
	str	xzr, [x0, #128]
	stur	q0, [x0, #136]
Ltmp105:
	bl	__ZN6Conv2D18initialize_filtersEv
Ltmp106:
; %bb.59:
	str	x19, [sp, #64]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_61
; %bb.60:
	str	xzr, [sp, #64]
	str	x19, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_62
LBB3_61:
Ltmp108:
	add	x0, sp, #96
	add	x1, sp, #64
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp109:
LBB3_62:
	ldr	x0, [sp, #64]
	str	xzr, [sp, #64]
	cbz	x0, LBB3_64
; %bb.63:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_64:
Ltmp111:
	mov	w0, #32
	bl	__Znwm
Ltmp112:
; %bb.65:
	add	x8, x20, #16
	stp	x8, xzr, [x0]
	stp	xzr, xzr, [x0, #16]
	str	x0, [sp, #56]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_67
; %bb.66:
	str	xzr, [sp, #56]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_68
LBB3_67:
Ltmp114:
	add	x0, sp, #96
	add	x1, sp, #56
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp115:
LBB3_68:
	ldr	x0, [sp, #56]
	str	xzr, [sp, #56]
	cbz	x0, LBB3_70
; %bb.69:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_70:
Ltmp117:
	mov	w0, #112
	bl	__Znwm
Ltmp118:
; %bb.71:
	add	x8, x24, #16
	str	x8, [x0]
	mov	w8, #14
	dup.2d	v0, x8
	stur	q0, [x0, #8]
Lloh54:
	adrp	x8, lCPI3_5@PAGE
Lloh55:
	ldr	q0, [x8, lCPI3_5@PAGEOFF]
	stur	q0, [x0, #24]
	mov	w8, #2
	str	x8, [x0, #40]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0, #48]
	mov	w8, #7
	dup.2d	v1, x8
	stp	q0, q1, [x0, #80]
	str	x0, [sp, #48]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_73
; %bb.72:
	str	xzr, [sp, #48]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_74
LBB3_73:
Ltmp120:
	add	x0, sp, #96
	add	x1, sp, #48
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp121:
LBB3_74:
	ldr	x0, [sp, #48]
	str	xzr, [sp, #48]
	cbz	x0, LBB3_76
; %bb.75:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_76:
Ltmp123:
	mov	w0, #32
	bl	__Znwm
Ltmp124:
; %bb.77:
Lloh56:
	adrp	x8, __ZTV7Flatten@GOTPAGE
Lloh57:
	ldr	x8, [x8, __ZTV7Flatten@GOTPAGEOFF]
	add	x8, x8, #16
	stp	x8, xzr, [x0]
	stp	xzr, xzr, [x0, #16]
	str	x0, [sp, #40]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_79
; %bb.78:
	str	xzr, [sp, #40]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_80
LBB3_79:
Ltmp126:
	add	x0, sp, #96
	add	x1, sp, #40
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp127:
LBB3_80:
	ldr	x0, [sp, #40]
	str	xzr, [sp, #40]
	cbz	x0, LBB3_82
; %bb.81:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_82:
Ltmp129:
	mov	w0, #96
	bl	__Znwm
Ltmp130:
; %bb.83:
Lloh58:
	adrp	x19, __ZTV5Dense@GOTPAGE
Lloh59:
	ldr	x19, [x19, __ZTV5Dense@GOTPAGEOFF]
	add	x8, x19, #16
	str	x8, [x0]
	movi.2d	v0, #0000000000000000
	stur	q0, [x0, #8]
	stur	q0, [x0, #24]
	stur	q0, [x0, #40]
	stur	q0, [x0, #56]
	str	xzr, [x0, #72]
	mov	w8, #128
	str	x8, [x0, #88]
	str	x0, [sp, #32]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_85
; %bb.84:
	str	xzr, [sp, #32]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_86
LBB3_85:
Ltmp132:
	add	x0, sp, #96
	add	x1, sp, #32
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp133:
LBB3_86:
	ldr	x0, [sp, #32]
	str	xzr, [sp, #32]
	cbz	x0, LBB3_88
; %bb.87:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_88:
Ltmp135:
	mov	w0, #32
	bl	__Znwm
Ltmp136:
; %bb.89:
	add	x8, x20, #16
	stp	x8, xzr, [x0]
	stp	xzr, xzr, [x0, #16]
	str	x0, [sp, #24]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_91
; %bb.90:
	str	xzr, [sp, #24]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_92
LBB3_91:
Ltmp138:
	add	x0, sp, #96
	add	x1, sp, #24
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp139:
LBB3_92:
	ldr	x0, [sp, #24]
	str	xzr, [sp, #24]
	cbz	x0, LBB3_94
; %bb.93:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_94:
Ltmp141:
	mov	w0, #96
	bl	__Znwm
Ltmp142:
; %bb.95:
	add	x8, x19, #16
	str	x8, [x0]
	movi.2d	v0, #0000000000000000
	stur	q0, [x0, #8]
	stur	q0, [x0, #24]
	stur	q0, [x0, #40]
	stur	q0, [x0, #56]
	str	xzr, [x0, #72]
	mov	w8, #10
	str	x8, [x0, #88]
	str	x0, [sp, #16]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_97
; %bb.96:
	str	xzr, [sp, #16]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_98
LBB3_97:
Ltmp144:
	add	x0, sp, #96
	add	x1, sp, #16
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp145:
LBB3_98:
	ldr	x0, [sp, #16]
	str	xzr, [sp, #16]
	cbz	x0, LBB3_100
; %bb.99:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_100:
Ltmp147:
	mov	w0, #32
	bl	__Znwm
Ltmp148:
; %bb.101:
Lloh60:
	adrp	x8, __ZTV7Softmax@GOTPAGE
Lloh61:
	ldr	x8, [x8, __ZTV7Softmax@GOTPAGEOFF]
	add	x8, x8, #16
	stp	x8, xzr, [x0]
	stp	xzr, xzr, [x0, #16]
	str	x0, [sp, #8]
	ldp	x8, x9, [sp, #104]
	cmp	x8, x9
	b.hs	LBB3_103
; %bb.102:
	str	xzr, [sp, #8]
	str	x0, [x8], #8
	str	x8, [sp, #104]
	b	LBB3_104
LBB3_103:
Ltmp150:
	add	x0, sp, #96
	add	x1, sp, #8
	bl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
Ltmp151:
LBB3_104:
	ldr	x0, [sp, #8]
	str	xzr, [sp, #8]
	cbz	x0, LBB3_106
; %bb.105:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
LBB3_106:
Ltmp153:
Lloh62:
	adrp	x0, __ZNSt3__14coutE@GOTPAGE
Lloh63:
	ldr	x0, [x0, __ZNSt3__14coutE@GOTPAGEOFF]
Lloh64:
	adrp	x1, l_.str.7@PAGE
Lloh65:
	add	x1, x1, l_.str.7@PAGEOFF
	mov	w2, #26
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp154:
; %bb.107:
	mov	x19, x0
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
Ltmp155:
	sub	x8, x29, #88
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp156:
; %bb.108:
Ltmp157:
Lloh66:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh67:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	sub	x0, x29, #88
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp158:
; %bb.109:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp159:
	mov	w1, #10
	blr	x8
Ltmp160:
; %bb.110:
	mov	x20, x0
	sub	x0, x29, #88
	bl	__ZNSt3__16localeD1Ev
Ltmp162:
	mov	x0, x19
	mov	x1, x20
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
Ltmp163:
; %bb.111:
Ltmp164:
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
Ltmp165:
; %bb.112:
	add	x20, x22, #24
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x19, x0
Ltmp167:
	add	x0, sp, #96
	add	x1, sp, #152
	mov	x2, x20
	mov	w3, #5
	mov	w4, #32
	bl	__ZN5Model5trainERKNSt3__16vectorINS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEES8_ii
Ltmp168:
; %bb.113:
	bl	__ZNSt3__16chrono12steady_clock3nowEv
	mov	x20, x0
Ltmp170:
Lloh68:
	adrp	x0, __ZNSt3__14coutE@GOTPAGE
Lloh69:
	ldr	x0, [x0, __ZNSt3__14coutE@GOTPAGEOFF]
Lloh70:
	adrp	x1, l_.str.8@PAGE
Lloh71:
	add	x1, x1, l_.str.8@PAGEOFF
	mov	w2, #22
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp171:
; %bb.114:
	sub	x8, x20, x19
	mov	x9, #38067
	movk	x9, #9942, lsl #16
	movk	x9, #3048, lsl #32
	movk	x9, #4398, lsl #48
	smulh	x8, x8, x9
	asr	x9, x8, #26
	add	x1, x9, x8, lsr #63
Ltmp172:
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEx
Ltmp173:
; %bb.115:
Ltmp174:
Lloh72:
	adrp	x1, l_.str.9@PAGE
Lloh73:
	add	x1, x1, l_.str.9@PAGEOFF
	mov	w2, #8
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp175:
; %bb.116:
	mov	x19, x0
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
Ltmp176:
	sub	x8, x29, #88
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp177:
; %bb.117:
Ltmp178:
Lloh74:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh75:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	sub	x0, x29, #88
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp179:
; %bb.118:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp180:
	mov	w1, #10
	blr	x8
Ltmp181:
; %bb.119:
	mov	x20, x0
	sub	x0, x29, #88
	bl	__ZNSt3__16localeD1Ev
Ltmp183:
	mov	x0, x19
	mov	x1, x20
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
Ltmp184:
; %bb.120:
Ltmp185:
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
Ltmp186:
; %bb.121:
Ltmp188:
	add	x2, x21, #24
	add	x0, sp, #96
	add	x1, sp, #128
	bl	__Z8evaluateR5ModelRKNSt3__16vectorINS2_IdNS1_9allocatorIdEEEENS3_IS5_EEEES9_
Ltmp189:
; %bb.122:
Ltmp190:
	fmov	d8, d0
Lloh76:
	adrp	x0, __ZNSt3__14coutE@GOTPAGE
Lloh77:
	ldr	x0, [x0, __ZNSt3__14coutE@GOTPAGEOFF]
Lloh78:
	adrp	x1, l_.str.10@PAGE
Lloh79:
	add	x1, x1, l_.str.10@PAGEOFF
	mov	w2, #15
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp191:
; %bb.123:
	ldr	x8, [x0]
	ldur	x9, [x8, #-24]
	add	x9, x0, x9
	ldr	w10, [x9, #8]
	and	w10, w10, #0xfffffeff
	orr	w10, w10, #0x4
	str	w10, [x9, #8]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	mov	w9, #4
	str	x9, [x8, #16]
	mov	x8, #4636737291354636288
	fmov	d0, x8
	fmul	d0, d8, d0
Ltmp193:
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEElsEd
Ltmp194:
; %bb.124:
Ltmp195:
Lloh80:
	adrp	x1, l_.str.11@PAGE
Lloh81:
	add	x1, x1, l_.str.11@PAGEOFF
	mov	w2, #1
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp196:
; %bb.125:
	mov	x19, x0
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
Ltmp197:
	sub	x8, x29, #88
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp198:
; %bb.126:
Ltmp199:
Lloh82:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh83:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	sub	x0, x29, #88
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp200:
; %bb.127:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp201:
	mov	w1, #10
	blr	x8
Ltmp202:
; %bb.128:
	mov	x20, x0
	sub	x0, x29, #88
	bl	__ZNSt3__16localeD1Ev
Ltmp204:
	mov	x0, x19
	mov	x1, x20
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
Ltmp205:
; %bb.129:
Ltmp206:
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
Ltmp207:
; %bb.130:
	ldr	x19, [sp, #96]
	cbz	x19, LBB3_137
; %bb.131:
	ldr	x20, [sp, #104]
	mov	x0, x19
	cmp	x20, x19
	b.ne	LBB3_133
	b	LBB3_136
LBB3_132:                               ;   in Loop: Header=BB3_133 Depth=1
	cmp	x20, x19
	b.eq	LBB3_135
LBB3_133:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-8]!
	str	xzr, [x20]
	cbz	x0, LBB3_132
; %bb.134:                              ;   in Loop: Header=BB3_133 Depth=1
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
	b	LBB3_132
LBB3_135:
	ldr	x0, [sp, #96]
LBB3_136:
	str	x19, [sp, #104]
	bl	__ZdlPv
LBB3_137:
	ldr	x19, [sp, #128]
	cbz	x19, LBB3_145
; %bb.138:
	ldr	x8, [sp, #136]
	mov	x0, x19
	cmp	x8, x19
	b.eq	LBB3_144
; %bb.139:
	mov	x20, x8
	b	LBB3_141
LBB3_140:                               ;   in Loop: Header=BB3_141 Depth=1
	mov	x8, x20
	cmp	x20, x19
	b.eq	LBB3_143
LBB3_141:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB3_140
; %bb.142:                              ;   in Loop: Header=BB3_141 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB3_140
LBB3_143:
	ldr	x0, [sp, #128]
LBB3_144:
	str	x19, [sp, #136]
	bl	__ZdlPv
LBB3_145:
	ldr	x19, [sp, #152]
	cbz	x19, LBB3_153
; %bb.146:
	ldr	x8, [sp, #160]
	mov	x0, x19
	cmp	x8, x19
	b.eq	LBB3_152
; %bb.147:
	mov	x20, x8
	b	LBB3_149
LBB3_148:                               ;   in Loop: Header=BB3_149 Depth=1
	mov	x8, x20
	cmp	x20, x19
	b.eq	LBB3_151
LBB3_149:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB3_148
; %bb.150:                              ;   in Loop: Header=BB3_149 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB3_148
LBB3_151:
	ldr	x0, [sp, #152]
LBB3_152:
	str	x19, [sp, #160]
	bl	__ZdlPv
LBB3_153:
	ldr	x19, [sp, #176]
	cbz	x19, LBB3_167
; %bb.154:
	ldr	x21, [sp, #184]
	mov	x0, x19
	cmp	x21, x19
	b.eq	LBB3_166
; %bb.155:
	mov	x20, x21
	b	LBB3_159
LBB3_156:                               ;   in Loop: Header=BB3_159 Depth=1
	ldr	x0, [x20]
LBB3_157:                               ;   in Loop: Header=BB3_159 Depth=1
	stur	x22, [x21, #-16]
	bl	__ZdlPv
LBB3_158:                               ;   in Loop: Header=BB3_159 Depth=1
	mov	x21, x20
	cmp	x20, x19
	b.eq	LBB3_165
LBB3_159:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_163 Depth 2
	ldr	x22, [x20, #-24]!
	cbz	x22, LBB3_158
; %bb.160:                              ;   in Loop: Header=BB3_159 Depth=1
	ldur	x8, [x21, #-16]
	mov	x0, x22
	cmp	x8, x22
	b.eq	LBB3_157
; %bb.161:                              ;   in Loop: Header=BB3_159 Depth=1
	mov	x23, x8
	b	LBB3_163
LBB3_162:                               ;   in Loop: Header=BB3_163 Depth=2
	mov	x8, x23
	cmp	x23, x22
	b.eq	LBB3_156
LBB3_163:                               ;   Parent Loop BB3_159 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x23, #-24]!
	cbz	x0, LBB3_162
; %bb.164:                              ;   in Loop: Header=BB3_163 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB3_162
LBB3_165:
	ldr	x0, [sp, #176]
LBB3_166:
	str	x19, [sp, #184]
	bl	__ZdlPv
LBB3_167:
	ldr	x19, [sp, #200]
	cbz	x19, LBB3_181
; %bb.168:
	ldr	x21, [sp, #208]
	mov	x0, x19
	cmp	x21, x19
	b.eq	LBB3_180
; %bb.169:
	mov	x20, x21
	b	LBB3_173
LBB3_170:                               ;   in Loop: Header=BB3_173 Depth=1
	ldr	x0, [x20]
LBB3_171:                               ;   in Loop: Header=BB3_173 Depth=1
	stur	x22, [x21, #-16]
	bl	__ZdlPv
LBB3_172:                               ;   in Loop: Header=BB3_173 Depth=1
	mov	x21, x20
	cmp	x20, x19
	b.eq	LBB3_179
LBB3_173:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB3_177 Depth 2
	ldr	x22, [x20, #-24]!
	cbz	x22, LBB3_172
; %bb.174:                              ;   in Loop: Header=BB3_173 Depth=1
	ldur	x8, [x21, #-16]
	mov	x0, x22
	cmp	x8, x22
	b.eq	LBB3_171
; %bb.175:                              ;   in Loop: Header=BB3_173 Depth=1
	mov	x23, x8
	b	LBB3_177
LBB3_176:                               ;   in Loop: Header=BB3_177 Depth=2
	mov	x8, x23
	cmp	x23, x22
	b.eq	LBB3_170
LBB3_177:                               ;   Parent Loop BB3_173 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x23, #-24]!
	cbz	x0, LBB3_176
; %bb.178:                              ;   in Loop: Header=BB3_177 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB3_176
LBB3_179:
	ldr	x0, [sp, #200]
LBB3_180:
	str	x19, [sp, #208]
	bl	__ZdlPv
LBB3_181:
	ldur	x19, [x29, #-184]
	cbz	x19, LBB3_189
; %bb.182:
	ldur	x8, [x29, #-176]
	mov	x0, x19
	cmp	x8, x19
	b.eq	LBB3_188
; %bb.183:
	mov	x20, x8
	b	LBB3_185
LBB3_184:                               ;   in Loop: Header=BB3_185 Depth=1
	mov	x8, x20
	cmp	x20, x19
	b.eq	LBB3_187
LBB3_185:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB3_184
; %bb.186:                              ;   in Loop: Header=BB3_185 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB3_184
LBB3_187:
	ldur	x0, [x29, #-184]
LBB3_188:
	stur	x19, [x29, #-176]
	bl	__ZdlPv
LBB3_189:
	ldur	x19, [x29, #-208]
	cbz	x19, LBB3_197
; %bb.190:
	ldur	x8, [x29, #-200]
	mov	x0, x19
	cmp	x8, x19
	b.eq	LBB3_196
; %bb.191:
	mov	x20, x8
	b	LBB3_193
LBB3_192:                               ;   in Loop: Header=BB3_193 Depth=1
	mov	x8, x20
	cmp	x20, x19
	b.eq	LBB3_195
LBB3_193:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB3_192
; %bb.194:                              ;   in Loop: Header=BB3_193 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB3_192
LBB3_195:
	ldur	x0, [x29, #-208]
LBB3_196:
	stur	x19, [x29, #-200]
	bl	__ZdlPv
LBB3_197:
	ldur	x19, [x29, #-136]
	cbz	x19, LBB3_205
; %bb.198:
	ldur	x8, [x29, #-128]
	mov	x0, x19
	cmp	x8, x19
	b.eq	LBB3_204
; %bb.199:
	mov	x20, x8
	b	LBB3_201
LBB3_200:                               ;   in Loop: Header=BB3_201 Depth=1
	mov	x8, x20
	cmp	x20, x19
	b.eq	LBB3_203
LBB3_201:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB3_200
; %bb.202:                              ;   in Loop: Header=BB3_201 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB3_200
LBB3_203:
	ldur	x0, [x29, #-136]
LBB3_204:
	stur	x19, [x29, #-128]
	bl	__ZdlPv
LBB3_205:
	ldur	x19, [x29, #-160]
	cbz	x19, LBB3_213
; %bb.206:
	ldur	x8, [x29, #-152]
	mov	x0, x19
	cmp	x8, x19
	b.eq	LBB3_212
; %bb.207:
	mov	x20, x8
	b	LBB3_209
LBB3_208:                               ;   in Loop: Header=BB3_209 Depth=1
	mov	x8, x20
	cmp	x20, x19
	b.eq	LBB3_211
LBB3_209:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB3_208
; %bb.210:                              ;   in Loop: Header=BB3_209 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB3_208
LBB3_211:
	ldur	x0, [x29, #-160]
LBB3_212:
	stur	x19, [x29, #-152]
	bl	__ZdlPv
LBB3_213:
	mov	w19, #0
	ldursb	w8, [x29, #-89]
	tbz	w8, #31, LBB3_215
LBB3_214:
	ldur	x0, [x29, #-112]
	bl	__ZdlPv
LBB3_215:
	mov	x0, x19
	ldp	x29, x30, [sp, #432]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #416]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #400]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #384]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #368]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #352]              ; 16-byte Folded Reload
	add	sp, sp, #448
	ret
LBB3_216:
	sub	x0, x29, #112
	bl	__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ue170006Ev
LBB3_217:
Ltmp152:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #8]
	str	xzr, [sp, #8]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_218:
Ltmp146:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #16]
	str	xzr, [sp, #16]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_219:
Ltmp140:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #24]
	str	xzr, [sp, #24]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_220:
Ltmp134:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #32]
	str	xzr, [sp, #32]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_221:
Ltmp128:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #40]
	str	xzr, [sp, #40]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_222:
Ltmp122:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #48]
	str	xzr, [sp, #48]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_223:
Ltmp116:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #56]
	str	xzr, [sp, #56]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_224:
Ltmp110:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #64]
	str	xzr, [sp, #64]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_225:
Ltmp101:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #72]
	str	xzr, [sp, #72]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_226:
Ltmp95:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #80]
	str	xzr, [sp, #80]
	cbnz	x0, LBB3_228
	b	LBB3_276
LBB3_227:
Ltmp89:
	mov	x20, x1
	mov	x19, x0
	ldr	x0, [sp, #88]
	str	xzr, [sp, #88]
	cbz	x0, LBB3_276
LBB3_228:
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
	b	LBB3_276
LBB3_229:
Ltmp169:
	b	LBB3_275
LBB3_230:
Ltmp149:
	b	LBB3_275
LBB3_231:
Ltmp143:
	b	LBB3_275
LBB3_232:
Ltmp137:
	b	LBB3_275
LBB3_233:
Ltmp131:
	b	LBB3_275
LBB3_234:
Ltmp125:
	b	LBB3_275
LBB3_235:
Ltmp119:
	b	LBB3_275
LBB3_236:
Ltmp113:
	b	LBB3_275
LBB3_237:
Ltmp107:
	mov	x20, x1
	mov	x8, x19
	mov	x19, x0
	str	x8, [sp]                        ; 8-byte Folded Spill
	ldr	x0, [x8, #112]
	cbz	x0, LBB3_239
; %bb.238:
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	str	x0, [x8, #120]
	bl	__ZdlPv
LBB3_239:
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x0, [x8, #88]
	cbz	x0, LBB3_241
; %bb.240:
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	str	x0, [x8, #96]
	bl	__ZdlPv
LBB3_241:
	stur	x23, [x29, #-88]
	b	LBB3_250
LBB3_242:
Ltmp104:
	b	LBB3_275
LBB3_243:
Ltmp98:
	b	LBB3_275
LBB3_244:
Ltmp92:
	b	LBB3_275
LBB3_245:
Ltmp86:
	mov	x20, x1
	mov	x8, x19
	mov	x19, x0
	str	x8, [sp]                        ; 8-byte Folded Spill
	ldr	x0, [x8, #112]
	cbz	x0, LBB3_247
; %bb.246:
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	str	x0, [x8, #120]
	bl	__ZdlPv
LBB3_247:
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x0, [x8, #88]
	cbz	x0, LBB3_249
; %bb.248:
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	str	x0, [x8, #96]
	bl	__ZdlPv
LBB3_249:
	stur	x24, [x29, #-88]
LBB3_250:
	sub	x0, x29, #88
	bl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	ldr	x0, [sp]                        ; 8-byte Folded Reload
	bl	__ZdlPv
	b	LBB3_276
LBB3_251:
Ltmp83:
	b	LBB3_275
LBB3_252:
Ltmp80:
	mov	x20, x1
	mov	x19, x0
	b	LBB3_277
LBB3_253:
Ltmp77:
	mov	x20, x1
	mov	x19, x0
	b	LBB3_278
LBB3_254:
Ltmp74:
	mov	x20, x1
	mov	x19, x0
	b	LBB3_279
LBB3_255:
Ltmp71:
	b	LBB3_292
LBB3_256:
Ltmp50:
	b	LBB3_294
LBB3_257:
Ltmp29:
	mov	x20, x1
	mov	x19, x0
	b	LBB3_282
LBB3_258:
Ltmp203:
	b	LBB3_262
LBB3_259:
Ltmp192:
	b	LBB3_275
LBB3_260:
Ltmp182:
	b	LBB3_262
LBB3_261:
Ltmp161:
LBB3_262:
	mov	x20, x1
	mov	x19, x0
	sub	x0, x29, #88
	bl	__ZNSt3__16localeD1Ev
	b	LBB3_276
LBB3_263:
Ltmp63:
	mov	x20, x1
	mov	x19, x0
	add	x0, sp, #96
	bl	__ZNSt3__16localeD1Ev
	b	LBB3_280
LBB3_264:
Ltmp42:
	mov	x20, x1
	mov	x19, x0
	sub	x0, x29, #208
	bl	__ZNSt3__16localeD1Ev
	b	LBB3_281
LBB3_265:
Ltmp21:
	mov	x19, x0
	sub	x0, x29, #160
	bl	__ZNSt3__16localeD1Ev
	b	LBB3_271
LBB3_266:
Ltmp226:
	mov	x19, x0
	sub	x0, x29, #160
	bl	__ZNSt3__16localeD1Ev
	mov	x0, x19
	bl	__Unwind_Resume
LBB3_267:
Ltmp166:
	b	LBB3_275
LBB3_268:
Ltmp208:
	b	LBB3_275
LBB3_269:
Ltmp26:
LBB3_270:
	mov	x19, x0
LBB3_271:
	ldursb	w8, [x29, #-89]
	tbz	w8, #31, LBB3_273
; %bb.272:
	ldur	x0, [x29, #-112]
	bl	__ZdlPv
LBB3_273:
	mov	x0, x19
	bl	__Unwind_Resume
LBB3_274:
Ltmp187:
LBB3_275:
	mov	x20, x1
	mov	x19, x0
LBB3_276:
	add	x0, sp, #96
	bl	__ZN5ModelD1Ev
	add	x0, sp, #128
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
LBB3_277:
	add	x0, sp, #152
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
LBB3_278:
	add	x0, sp, #176
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev
LBB3_279:
	add	x0, sp, #200
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev
LBB3_280:
	sub	x0, x29, #208
	bl	__ZNSt3__14pairINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEES6_ED1Ev
LBB3_281:
	sub	x0, x29, #160
	bl	__ZNSt3__14pairINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEES6_ED1Ev
LBB3_282:
	cmp	w20, #1
	b.ne	LBB3_271
; %bb.283:
	mov	x0, x19
	bl	___cxa_begin_catch
	mov	x19, x0
Ltmp209:
Lloh84:
	adrp	x0, __ZNSt3__14cerrE@GOTPAGE
Lloh85:
	ldr	x0, [x0, __ZNSt3__14cerrE@GOTPAGEOFF]
Lloh86:
	adrp	x1, l_.str.12@PAGE
Lloh87:
	add	x1, x1, l_.str.12@PAGEOFF
	mov	w2, #7
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp210:
; %bb.284:
	mov	x20, x0
	ldr	x8, [x19]
	ldr	x8, [x8, #16]
	mov	x0, x19
	blr	x8
	mov	x19, x0
	bl	_strlen
	mov	x2, x0
Ltmp211:
	mov	x0, x20
	mov	x1, x19
	bl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Ltmp212:
; %bb.285:
Ltmp213:
	bl	__ZNSt3__14endlB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_
Ltmp214:
; %bb.286:
Ltmp219:
	bl	___cxa_end_catch
Ltmp220:
; %bb.287:
	mov	w19, #1
	ldursb	w8, [x29, #-89]
	tbz	w8, #31, LBB3_215
	b	LBB3_214
LBB3_288:
Ltmp221:
	b	LBB3_270
LBB3_289:
Ltmp215:
	mov	x19, x0
Ltmp216:
	bl	___cxa_end_catch
Ltmp217:
	b	LBB3_271
LBB3_290:
Ltmp218:
	bl	___clang_call_terminate
LBB3_291:
Ltmp68:
LBB3_292:
	mov	x20, x1
	mov	x19, x0
	b	LBB3_280
LBB3_293:
Ltmp47:
LBB3_294:
	mov	x20, x1
	mov	x19, x0
	b	LBB3_281
	.loh AdrpLdrGot	Lloh14, Lloh15
	.loh AdrpAdd	Lloh12, Lloh13
	.loh AdrpAdd	Lloh10, Lloh11
	.loh AdrpLdrGot	Lloh8, Lloh9
	.loh AdrpAdd	Lloh18, Lloh19
	.loh AdrpLdrGot	Lloh16, Lloh17
	.loh AdrpLdrGot	Lloh20, Lloh21
	.loh AdrpAdd	Lloh24, Lloh25
	.loh AdrpLdrGot	Lloh22, Lloh23
	.loh AdrpAdd	Lloh26, Lloh27
	.loh AdrpLdrGot	Lloh28, Lloh29
	.loh AdrpAdd	Lloh32, Lloh33
	.loh AdrpLdrGot	Lloh30, Lloh31
	.loh AdrpAdd	Lloh34, Lloh35
	.loh AdrpLdrGot	Lloh36, Lloh37
	.loh AdrpLdr	Lloh42, Lloh43
	.loh AdrpAdrp	Lloh40, Lloh42
	.loh AdrpLdr	Lloh40, Lloh41
	.loh AdrpLdrGot	Lloh38, Lloh39
	.loh AdrpLdrGot	Lloh44, Lloh45
	.loh AdrpLdr	Lloh48, Lloh49
	.loh AdrpLdrGot	Lloh46, Lloh47
	.loh AdrpLdr	Lloh52, Lloh53
	.loh AdrpAdrp	Lloh50, Lloh52
	.loh AdrpLdr	Lloh50, Lloh51
	.loh AdrpLdr	Lloh54, Lloh55
	.loh AdrpLdrGot	Lloh56, Lloh57
	.loh AdrpLdrGot	Lloh58, Lloh59
	.loh AdrpLdrGot	Lloh60, Lloh61
	.loh AdrpAdd	Lloh64, Lloh65
	.loh AdrpLdrGot	Lloh62, Lloh63
	.loh AdrpLdrGot	Lloh66, Lloh67
	.loh AdrpAdd	Lloh70, Lloh71
	.loh AdrpLdrGot	Lloh68, Lloh69
	.loh AdrpAdd	Lloh72, Lloh73
	.loh AdrpLdrGot	Lloh74, Lloh75
	.loh AdrpAdd	Lloh78, Lloh79
	.loh AdrpLdrGot	Lloh76, Lloh77
	.loh AdrpAdd	Lloh80, Lloh81
	.loh AdrpLdrGot	Lloh82, Lloh83
	.loh AdrpAdd	Lloh86, Lloh87
	.loh AdrpLdrGot	Lloh84, Lloh85
Lfunc_end2:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table3:
Lexception2:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase0-Lttbaseref0
Lttbaseref0:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end2-Lcst_begin2
Lcst_begin2:
	.uleb128 Lfunc_begin2-Lfunc_begin2      ; >> Call Site 1 <<
	.uleb128 Ltmp222-Lfunc_begin2           ;   Call between Lfunc_begin2 and Ltmp222
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp222-Lfunc_begin2           ; >> Call Site 2 <<
	.uleb128 Ltmp225-Ltmp222                ;   Call between Ltmp222 and Ltmp225
	.uleb128 Ltmp226-Lfunc_begin2           ;     jumps to Ltmp226
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp225-Lfunc_begin2           ; >> Call Site 3 <<
	.uleb128 Ltmp11-Ltmp225                 ;   Call between Ltmp225 and Ltmp11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp11-Lfunc_begin2            ; >> Call Site 4 <<
	.uleb128 Ltmp16-Ltmp11                  ;   Call between Ltmp11 and Ltmp16
	.uleb128 Ltmp26-Lfunc_begin2            ;     jumps to Ltmp26
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp17-Lfunc_begin2            ; >> Call Site 5 <<
	.uleb128 Ltmp20-Ltmp17                  ;   Call between Ltmp17 and Ltmp20
	.uleb128 Ltmp21-Lfunc_begin2            ;     jumps to Ltmp21
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp22-Lfunc_begin2            ; >> Call Site 6 <<
	.uleb128 Ltmp25-Ltmp22                  ;   Call between Ltmp22 and Ltmp25
	.uleb128 Ltmp26-Lfunc_begin2            ;     jumps to Ltmp26
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp27-Lfunc_begin2            ; >> Call Site 7 <<
	.uleb128 Ltmp28-Ltmp27                  ;   Call between Ltmp27 and Ltmp28
	.uleb128 Ltmp29-Lfunc_begin2            ;     jumps to Ltmp29
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp30-Lfunc_begin2            ; >> Call Site 8 <<
	.uleb128 Ltmp37-Ltmp30                  ;   Call between Ltmp30 and Ltmp37
	.uleb128 Ltmp47-Lfunc_begin2            ;     jumps to Ltmp47
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp38-Lfunc_begin2            ; >> Call Site 9 <<
	.uleb128 Ltmp41-Ltmp38                  ;   Call between Ltmp38 and Ltmp41
	.uleb128 Ltmp42-Lfunc_begin2            ;     jumps to Ltmp42
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp43-Lfunc_begin2            ; >> Call Site 10 <<
	.uleb128 Ltmp46-Ltmp43                  ;   Call between Ltmp43 and Ltmp46
	.uleb128 Ltmp47-Lfunc_begin2            ;     jumps to Ltmp47
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp48-Lfunc_begin2            ; >> Call Site 11 <<
	.uleb128 Ltmp49-Ltmp48                  ;   Call between Ltmp48 and Ltmp49
	.uleb128 Ltmp50-Lfunc_begin2            ;     jumps to Ltmp50
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp51-Lfunc_begin2            ; >> Call Site 12 <<
	.uleb128 Ltmp58-Ltmp51                  ;   Call between Ltmp51 and Ltmp58
	.uleb128 Ltmp68-Lfunc_begin2            ;     jumps to Ltmp68
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp59-Lfunc_begin2            ; >> Call Site 13 <<
	.uleb128 Ltmp62-Ltmp59                  ;   Call between Ltmp59 and Ltmp62
	.uleb128 Ltmp63-Lfunc_begin2            ;     jumps to Ltmp63
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp64-Lfunc_begin2            ; >> Call Site 14 <<
	.uleb128 Ltmp67-Ltmp64                  ;   Call between Ltmp64 and Ltmp67
	.uleb128 Ltmp68-Lfunc_begin2            ;     jumps to Ltmp68
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp69-Lfunc_begin2            ; >> Call Site 15 <<
	.uleb128 Ltmp70-Ltmp69                  ;   Call between Ltmp69 and Ltmp70
	.uleb128 Ltmp71-Lfunc_begin2            ;     jumps to Ltmp71
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp72-Lfunc_begin2            ; >> Call Site 16 <<
	.uleb128 Ltmp73-Ltmp72                  ;   Call between Ltmp72 and Ltmp73
	.uleb128 Ltmp74-Lfunc_begin2            ;     jumps to Ltmp74
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp75-Lfunc_begin2            ; >> Call Site 17 <<
	.uleb128 Ltmp76-Ltmp75                  ;   Call between Ltmp75 and Ltmp76
	.uleb128 Ltmp77-Lfunc_begin2            ;     jumps to Ltmp77
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp78-Lfunc_begin2            ; >> Call Site 18 <<
	.uleb128 Ltmp79-Ltmp78                  ;   Call between Ltmp78 and Ltmp79
	.uleb128 Ltmp80-Lfunc_begin2            ;     jumps to Ltmp80
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp81-Lfunc_begin2            ; >> Call Site 19 <<
	.uleb128 Ltmp82-Ltmp81                  ;   Call between Ltmp81 and Ltmp82
	.uleb128 Ltmp83-Lfunc_begin2            ;     jumps to Ltmp83
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp84-Lfunc_begin2            ; >> Call Site 20 <<
	.uleb128 Ltmp85-Ltmp84                  ;   Call between Ltmp84 and Ltmp85
	.uleb128 Ltmp86-Lfunc_begin2            ;     jumps to Ltmp86
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp87-Lfunc_begin2            ; >> Call Site 21 <<
	.uleb128 Ltmp88-Ltmp87                  ;   Call between Ltmp87 and Ltmp88
	.uleb128 Ltmp89-Lfunc_begin2            ;     jumps to Ltmp89
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp88-Lfunc_begin2            ; >> Call Site 22 <<
	.uleb128 Ltmp90-Ltmp88                  ;   Call between Ltmp88 and Ltmp90
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp90-Lfunc_begin2            ; >> Call Site 23 <<
	.uleb128 Ltmp91-Ltmp90                  ;   Call between Ltmp90 and Ltmp91
	.uleb128 Ltmp92-Lfunc_begin2            ;     jumps to Ltmp92
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp93-Lfunc_begin2            ; >> Call Site 24 <<
	.uleb128 Ltmp94-Ltmp93                  ;   Call between Ltmp93 and Ltmp94
	.uleb128 Ltmp95-Lfunc_begin2            ;     jumps to Ltmp95
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp94-Lfunc_begin2            ; >> Call Site 25 <<
	.uleb128 Ltmp96-Ltmp94                  ;   Call between Ltmp94 and Ltmp96
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp96-Lfunc_begin2            ; >> Call Site 26 <<
	.uleb128 Ltmp97-Ltmp96                  ;   Call between Ltmp96 and Ltmp97
	.uleb128 Ltmp98-Lfunc_begin2            ;     jumps to Ltmp98
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp99-Lfunc_begin2            ; >> Call Site 27 <<
	.uleb128 Ltmp100-Ltmp99                 ;   Call between Ltmp99 and Ltmp100
	.uleb128 Ltmp101-Lfunc_begin2           ;     jumps to Ltmp101
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp100-Lfunc_begin2           ; >> Call Site 28 <<
	.uleb128 Ltmp102-Ltmp100                ;   Call between Ltmp100 and Ltmp102
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp102-Lfunc_begin2           ; >> Call Site 29 <<
	.uleb128 Ltmp103-Ltmp102                ;   Call between Ltmp102 and Ltmp103
	.uleb128 Ltmp104-Lfunc_begin2           ;     jumps to Ltmp104
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp105-Lfunc_begin2           ; >> Call Site 30 <<
	.uleb128 Ltmp106-Ltmp105                ;   Call between Ltmp105 and Ltmp106
	.uleb128 Ltmp107-Lfunc_begin2           ;     jumps to Ltmp107
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp108-Lfunc_begin2           ; >> Call Site 31 <<
	.uleb128 Ltmp109-Ltmp108                ;   Call between Ltmp108 and Ltmp109
	.uleb128 Ltmp110-Lfunc_begin2           ;     jumps to Ltmp110
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp109-Lfunc_begin2           ; >> Call Site 32 <<
	.uleb128 Ltmp111-Ltmp109                ;   Call between Ltmp109 and Ltmp111
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp111-Lfunc_begin2           ; >> Call Site 33 <<
	.uleb128 Ltmp112-Ltmp111                ;   Call between Ltmp111 and Ltmp112
	.uleb128 Ltmp113-Lfunc_begin2           ;     jumps to Ltmp113
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp114-Lfunc_begin2           ; >> Call Site 34 <<
	.uleb128 Ltmp115-Ltmp114                ;   Call between Ltmp114 and Ltmp115
	.uleb128 Ltmp116-Lfunc_begin2           ;     jumps to Ltmp116
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp115-Lfunc_begin2           ; >> Call Site 35 <<
	.uleb128 Ltmp117-Ltmp115                ;   Call between Ltmp115 and Ltmp117
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp117-Lfunc_begin2           ; >> Call Site 36 <<
	.uleb128 Ltmp118-Ltmp117                ;   Call between Ltmp117 and Ltmp118
	.uleb128 Ltmp119-Lfunc_begin2           ;     jumps to Ltmp119
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp120-Lfunc_begin2           ; >> Call Site 37 <<
	.uleb128 Ltmp121-Ltmp120                ;   Call between Ltmp120 and Ltmp121
	.uleb128 Ltmp122-Lfunc_begin2           ;     jumps to Ltmp122
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp121-Lfunc_begin2           ; >> Call Site 38 <<
	.uleb128 Ltmp123-Ltmp121                ;   Call between Ltmp121 and Ltmp123
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp123-Lfunc_begin2           ; >> Call Site 39 <<
	.uleb128 Ltmp124-Ltmp123                ;   Call between Ltmp123 and Ltmp124
	.uleb128 Ltmp125-Lfunc_begin2           ;     jumps to Ltmp125
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp126-Lfunc_begin2           ; >> Call Site 40 <<
	.uleb128 Ltmp127-Ltmp126                ;   Call between Ltmp126 and Ltmp127
	.uleb128 Ltmp128-Lfunc_begin2           ;     jumps to Ltmp128
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp127-Lfunc_begin2           ; >> Call Site 41 <<
	.uleb128 Ltmp129-Ltmp127                ;   Call between Ltmp127 and Ltmp129
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp129-Lfunc_begin2           ; >> Call Site 42 <<
	.uleb128 Ltmp130-Ltmp129                ;   Call between Ltmp129 and Ltmp130
	.uleb128 Ltmp131-Lfunc_begin2           ;     jumps to Ltmp131
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp132-Lfunc_begin2           ; >> Call Site 43 <<
	.uleb128 Ltmp133-Ltmp132                ;   Call between Ltmp132 and Ltmp133
	.uleb128 Ltmp134-Lfunc_begin2           ;     jumps to Ltmp134
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp133-Lfunc_begin2           ; >> Call Site 44 <<
	.uleb128 Ltmp135-Ltmp133                ;   Call between Ltmp133 and Ltmp135
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp135-Lfunc_begin2           ; >> Call Site 45 <<
	.uleb128 Ltmp136-Ltmp135                ;   Call between Ltmp135 and Ltmp136
	.uleb128 Ltmp137-Lfunc_begin2           ;     jumps to Ltmp137
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp138-Lfunc_begin2           ; >> Call Site 46 <<
	.uleb128 Ltmp139-Ltmp138                ;   Call between Ltmp138 and Ltmp139
	.uleb128 Ltmp140-Lfunc_begin2           ;     jumps to Ltmp140
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp139-Lfunc_begin2           ; >> Call Site 47 <<
	.uleb128 Ltmp141-Ltmp139                ;   Call between Ltmp139 and Ltmp141
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp141-Lfunc_begin2           ; >> Call Site 48 <<
	.uleb128 Ltmp142-Ltmp141                ;   Call between Ltmp141 and Ltmp142
	.uleb128 Ltmp143-Lfunc_begin2           ;     jumps to Ltmp143
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp144-Lfunc_begin2           ; >> Call Site 49 <<
	.uleb128 Ltmp145-Ltmp144                ;   Call between Ltmp144 and Ltmp145
	.uleb128 Ltmp146-Lfunc_begin2           ;     jumps to Ltmp146
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp145-Lfunc_begin2           ; >> Call Site 50 <<
	.uleb128 Ltmp147-Ltmp145                ;   Call between Ltmp145 and Ltmp147
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp147-Lfunc_begin2           ; >> Call Site 51 <<
	.uleb128 Ltmp148-Ltmp147                ;   Call between Ltmp147 and Ltmp148
	.uleb128 Ltmp149-Lfunc_begin2           ;     jumps to Ltmp149
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp150-Lfunc_begin2           ; >> Call Site 52 <<
	.uleb128 Ltmp151-Ltmp150                ;   Call between Ltmp150 and Ltmp151
	.uleb128 Ltmp152-Lfunc_begin2           ;     jumps to Ltmp152
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp151-Lfunc_begin2           ; >> Call Site 53 <<
	.uleb128 Ltmp153-Ltmp151                ;   Call between Ltmp151 and Ltmp153
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp153-Lfunc_begin2           ; >> Call Site 54 <<
	.uleb128 Ltmp156-Ltmp153                ;   Call between Ltmp153 and Ltmp156
	.uleb128 Ltmp166-Lfunc_begin2           ;     jumps to Ltmp166
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp157-Lfunc_begin2           ; >> Call Site 55 <<
	.uleb128 Ltmp160-Ltmp157                ;   Call between Ltmp157 and Ltmp160
	.uleb128 Ltmp161-Lfunc_begin2           ;     jumps to Ltmp161
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp162-Lfunc_begin2           ; >> Call Site 56 <<
	.uleb128 Ltmp165-Ltmp162                ;   Call between Ltmp162 and Ltmp165
	.uleb128 Ltmp166-Lfunc_begin2           ;     jumps to Ltmp166
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp167-Lfunc_begin2           ; >> Call Site 57 <<
	.uleb128 Ltmp168-Ltmp167                ;   Call between Ltmp167 and Ltmp168
	.uleb128 Ltmp169-Lfunc_begin2           ;     jumps to Ltmp169
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp170-Lfunc_begin2           ; >> Call Site 58 <<
	.uleb128 Ltmp177-Ltmp170                ;   Call between Ltmp170 and Ltmp177
	.uleb128 Ltmp187-Lfunc_begin2           ;     jumps to Ltmp187
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp178-Lfunc_begin2           ; >> Call Site 59 <<
	.uleb128 Ltmp181-Ltmp178                ;   Call between Ltmp178 and Ltmp181
	.uleb128 Ltmp182-Lfunc_begin2           ;     jumps to Ltmp182
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp183-Lfunc_begin2           ; >> Call Site 60 <<
	.uleb128 Ltmp186-Ltmp183                ;   Call between Ltmp183 and Ltmp186
	.uleb128 Ltmp187-Lfunc_begin2           ;     jumps to Ltmp187
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp188-Lfunc_begin2           ; >> Call Site 61 <<
	.uleb128 Ltmp191-Ltmp188                ;   Call between Ltmp188 and Ltmp191
	.uleb128 Ltmp192-Lfunc_begin2           ;     jumps to Ltmp192
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp193-Lfunc_begin2           ; >> Call Site 62 <<
	.uleb128 Ltmp198-Ltmp193                ;   Call between Ltmp193 and Ltmp198
	.uleb128 Ltmp208-Lfunc_begin2           ;     jumps to Ltmp208
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp199-Lfunc_begin2           ; >> Call Site 63 <<
	.uleb128 Ltmp202-Ltmp199                ;   Call between Ltmp199 and Ltmp202
	.uleb128 Ltmp203-Lfunc_begin2           ;     jumps to Ltmp203
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp204-Lfunc_begin2           ; >> Call Site 64 <<
	.uleb128 Ltmp207-Ltmp204                ;   Call between Ltmp204 and Ltmp207
	.uleb128 Ltmp208-Lfunc_begin2           ;     jumps to Ltmp208
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp207-Lfunc_begin2           ; >> Call Site 65 <<
	.uleb128 Ltmp209-Ltmp207                ;   Call between Ltmp207 and Ltmp209
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp209-Lfunc_begin2           ; >> Call Site 66 <<
	.uleb128 Ltmp210-Ltmp209                ;   Call between Ltmp209 and Ltmp210
	.uleb128 Ltmp215-Lfunc_begin2           ;     jumps to Ltmp215
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp210-Lfunc_begin2           ; >> Call Site 67 <<
	.uleb128 Ltmp211-Ltmp210                ;   Call between Ltmp210 and Ltmp211
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp211-Lfunc_begin2           ; >> Call Site 68 <<
	.uleb128 Ltmp214-Ltmp211                ;   Call between Ltmp211 and Ltmp214
	.uleb128 Ltmp215-Lfunc_begin2           ;     jumps to Ltmp215
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp219-Lfunc_begin2           ; >> Call Site 69 <<
	.uleb128 Ltmp220-Ltmp219                ;   Call between Ltmp219 and Ltmp220
	.uleb128 Ltmp221-Lfunc_begin2           ;     jumps to Ltmp221
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp216-Lfunc_begin2           ; >> Call Site 70 <<
	.uleb128 Ltmp217-Ltmp216                ;   Call between Ltmp216 and Ltmp217
	.uleb128 Ltmp218-Lfunc_begin2           ;     jumps to Ltmp218
	.byte	5                               ;   On action: 3
Lcst_end2:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	1                               ; >> Action Record 2 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 1
	.byte	2                               ; >> Action Record 3 <<
                                        ;   Catch TypeInfo 2
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 2
Ltmp667:                                ; TypeInfo 1
	.long	__ZTISt9exception@GOT-Ltmp667
Lttbase0:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__14endlB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_ ; -- Begin function _ZNSt3__14endlB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_
	.globl	__ZNSt3__14endlB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_
	.weak_def_can_be_hidden	__ZNSt3__14endlB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_
	.p2align	2
__ZNSt3__14endlB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_: ; @_ZNSt3__14endlB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_
Lfunc_begin3:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception3
; %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x0, x0, x8
	add	x8, sp, #8
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp227:
Lloh88:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh89:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	add	x0, sp, #8
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp228:
; %bb.1:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp229:
	mov	w1, #10
	blr	x8
Ltmp230:
; %bb.2:
	mov	x20, x0
	add	x0, sp, #8
	bl	__ZNSt3__16localeD1Ev
	mov	x0, x19
	mov	x1, x20
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE3putEc
	mov	x0, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE5flushEv
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
LBB4_3:
Ltmp231:
	mov	x19, x0
	add	x0, sp, #8
	bl	__ZNSt3__16localeD1Ev
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh88, Lloh89
Lfunc_end3:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table4:
Lexception3:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end3-Lcst_begin3
Lcst_begin3:
	.uleb128 Lfunc_begin3-Lfunc_begin3      ; >> Call Site 1 <<
	.uleb128 Ltmp227-Lfunc_begin3           ;   Call between Lfunc_begin3 and Ltmp227
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp227-Lfunc_begin3           ; >> Call Site 2 <<
	.uleb128 Ltmp230-Ltmp227                ;   Call between Ltmp227 and Ltmp230
	.uleb128 Ltmp231-Lfunc_begin3           ;     jumps to Ltmp231
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp230-Lfunc_begin3           ; >> Call Site 3 <<
	.uleb128 Lfunc_end3-Ltmp230             ;   Call between Ltmp230 and Lfunc_end3
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb ; -- Begin function _ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb
	.weak_def_can_be_hidden	__ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb
	.p2align	2
__ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb: ; @_ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb
Lfunc_begin4:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception4
; %bb.0:
	stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
	.cfi_def_cfa_offset 112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	sub	sp, sp, #1232
	mov	x21, x2
	fmov	d8, d0
	mov	x23, x1
	mov	x22, x0
	mov	x20, x8
Lloh90:
	adrp	x8, ___stack_chk_guard@GOTPAGE
Lloh91:
	ldr	x8, [x8, ___stack_chk_guard@GOTPAGEOFF]
Lloh92:
	ldr	x8, [x8]
	stur	x8, [x29, #-120]
	add	x19, sp, #632
	add	x0, sp, #632
	mov	x1, x22
	mov	w2, #8
	bl	__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEC1ERKNS_12basic_stringIcS2_NS_9allocatorIcEEEEj
	ldr	x8, [sp, #768]
	cbz	x8, LBB5_118
; %bb.1:
	stp	xzr, xzr, [sp, #472]
	str	xzr, [sp, #488]
	stp	xzr, xzr, [sp, #448]
	str	xzr, [sp, #464]
	stp	xzr, xzr, [sp, #432]
	str	xzr, [sp, #424]
	ldr	x8, [sp, #632]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
Ltmp232:
	add	x8, sp, #120
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp233:
; %bb.2:
Ltmp234:
Lloh93:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh94:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	add	x0, sp, #120
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp235:
; %bb.3:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp236:
	mov	w1, #10
	blr	x8
Ltmp237:
; %bb.4:
	mov	x22, x0
	add	x0, sp, #120
	bl	__ZNSt3__16localeD1Ev
Ltmp239:
	add	x19, sp, #632
	add	x0, sp, #632
	add	x1, sp, #424
	mov	x2, x22
	bl	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
Ltmp240:
; %bb.5:
	str	w23, [sp, #4]                   ; 4-byte Folded Spill
	mov	x22, x20
	ldr	x8, [sp, #632]
	ldur	x9, [x8, #-24]
	add	x9, x19, x9
	ldrb	w9, [x9, #32]
Lloh95:
	adrp	x25, __ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGE
Lloh96:
	ldr	x25, [x25, __ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGEOFF]
Lloh97:
	adrp	x26, __ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGE
Lloh98:
	ldr	x26, [x26, __ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGEOFF]
	tbnz	w9, #1, LBB5_24
; %bb.6:
	stp	xzr, xzr, [sp, #408]
	str	xzr, [sp, #400]
	ldur	x8, [x8, #-24]
	add	x9, sp, #632
	add	x0, x9, x8
Ltmp242:
	add	x8, sp, #120
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp243:
; %bb.7:
Ltmp244:
Lloh99:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh100:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	add	x0, sp, #120
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp245:
; %bb.8:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp246:
	mov	w1, #10
	blr	x8
Ltmp247:
; %bb.9:
	mov	x19, x0
	add	x0, sp, #120
	bl	__ZNSt3__16localeD1Ev
Ltmp249:
	add	x0, sp, #632
	add	x1, sp, #400
	mov	x2, x19
	bl	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
Ltmp250:
; %bb.10:
	str	xzr, [sp, #624]
	movi.2d	v0, #0000000000000000
	add	x8, sp, #400
	stp	q0, q0, [x8, #192]
	stp	q0, q0, [x8, #160]
	stp	q0, q0, [x8, #128]
	stp	q0, q0, [x8, #96]
Ltmp251:
	add	x19, sp, #632
	add	x0, sp, #632
	add	x1, sp, #496
	bl	__ZNSt3__113basic_istreamIcNS_11char_traitsIcEEE5seekgENS_4fposI11__mbstate_tEE
Ltmp252:
; %bb.11:
	ldr	x8, [sp, #632]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
Ltmp253:
	add	x8, sp, #120
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp254:
; %bb.12:
Ltmp255:
Lloh101:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh102:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	add	x0, sp, #120
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp256:
; %bb.13:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp257:
	mov	w1, #10
	blr	x8
Ltmp258:
; %bb.14:
	mov	x19, x0
	add	x0, sp, #120
	bl	__ZNSt3__16localeD1Ev
Ltmp260:
	add	x0, sp, #632
	add	x1, sp, #424
	mov	x2, x19
	bl	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
Ltmp261:
; %bb.15:
Ltmp263:
	add	x0, sp, #120
	add	x1, sp, #400
	mov	w2, #24
	bl	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ue170006ERKNS_12basic_stringIcS2_S4_EEj
Ltmp264:
; %bb.16:
	stp	xzr, xzr, [sp, #96]
	str	xzr, [sp, #112]
Ltmp266:
	add	x0, sp, #120
	add	x1, sp, #96
	mov	w2, #44
	bl	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
Ltmp267:
; %bb.17:
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldrb	w8, [x8, #32]
	mov	w9, #5
	tst	w8, w9
	b.eq	LBB5_112
; %bb.18:
	mov	w8, #1
	str	w8, [sp, #68]                   ; 4-byte Folded Spill
	ldrsb	w8, [sp, #119]
	tbz	w8, #31, LBB5_20
LBB5_19:
	ldr	x0, [sp, #96]
	bl	__ZdlPv
LBB5_20:
	ldr	x8, [x25]
	str	x8, [sp, #120]
	str	x8, [sp, #56]                   ; 8-byte Folded Spill
	ldur	x8, [x8, #-24]
	add	x19, sp, #120
	ldp	x9, x10, [x25, #64]
	stp	x10, x9, [sp, #40]              ; 16-byte Folded Spill
	str	x9, [x19, x8]
	add	x20, x19, #24
	add	x8, x26, #16
	stp	x10, x8, [sp, #136]
	ldrsb	w8, [sp, #231]
	tbz	w8, #31, LBB5_22
; %bb.21:
	ldr	x0, [sp, #208]
	bl	__ZdlPv
LBB5_22:
	mov	x0, x20
	bl	__ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev
	add	x1, x25, #8
	add	x0, sp, #120
	bl	__ZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x19, #128
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	ldrsb	w8, [sp, #423]
	tbz	w8, #31, LBB5_25
; %bb.23:
	ldr	x0, [sp, #400]
	bl	__ZdlPv
	b	LBB5_25
LBB5_24:
	ldr	x9, [x25]
	mov	w8, #1
	str	w8, [sp, #68]                   ; 4-byte Folded Spill
	ldr	x8, [x25, #64]
	stp	x8, x9, [sp, #48]               ; 16-byte Folded Spill
	ldr	x8, [x25, #72]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
LBB5_25:
	add	x8, sp, #120
	add	x9, x8, #24
	add	x8, x8, #128
	stp	x8, x9, [sp, #24]               ; 16-byte Folded Spill
	mov	w24, #5
	mov	x20, #246290604621824
	movk	x20, #16495, lsl #48
	mov	x23, #2305843009213693951
	add	x9, x26, #16
	add	x8, x25, #8
	stp	x8, x9, [sp, #8]                ; 16-byte Folded Spill
	mov	x25, x22
	b	LBB5_27
LBB5_26:                                ;   in Loop: Header=BB5_27 Depth=1
	ldr	x0, [sp, #32]                   ; 8-byte Folded Reload
	bl	__ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev
	add	x0, sp, #120
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	bl	__ZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev
	ldr	x0, [sp, #24]                   ; 8-byte Folded Reload
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
LBB5_27:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB5_52 Depth 2
                                        ;       Child Loop BB5_65 Depth 3
                                        ;       Child Loop BB5_67 Depth 3
	ldr	x8, [sp, #632]
	ldur	x8, [x8, #-24]
	add	x9, sp, #632
	add	x0, x9, x8
Ltmp275:
	add	x8, sp, #120
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp276:
; %bb.28:                               ;   in Loop: Header=BB5_27 Depth=1
Ltmp277:
	add	x0, sp, #120
Lloh103:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh104:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp278:
; %bb.29:                               ;   in Loop: Header=BB5_27 Depth=1
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp279:
	mov	w1, #10
	blr	x8
Ltmp280:
; %bb.30:                               ;   in Loop: Header=BB5_27 Depth=1
	mov	x26, x0
	add	x0, sp, #120
	bl	__ZNSt3__16localeD1Ev
Ltmp282:
	add	x0, sp, #632
	add	x1, sp, #424
	mov	x2, x26
	bl	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
Ltmp283:
; %bb.31:                               ;   in Loop: Header=BB5_27 Depth=1
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldrb	w8, [x8, #32]
	tst	w8, w24
	b.ne	LBB5_83
; %bb.32:                               ;   in Loop: Header=BB5_27 Depth=1
Ltmp303:
	add	x0, sp, #120
	add	x1, sp, #424
	mov	w2, #24
	bl	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ue170006ERKNS_12basic_stringIcS2_S4_EEj
Ltmp304:
; %bb.33:                               ;   in Loop: Header=BB5_27 Depth=1
	stp	xzr, xzr, [sp, #400]
	str	xzr, [sp, #416]
	stp	xzr, xzr, [sp, #96]
	str	xzr, [sp, #112]
	ldr	w8, [sp, #68]                   ; 4-byte Folded Reload
	cbz	w8, LBB5_43
; %bb.34:                               ;   in Loop: Header=BB5_27 Depth=1
Ltmp312:
	add	x0, sp, #120
	add	x1, sp, #400
	mov	w2, #44
	bl	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
Ltmp313:
; %bb.35:                               ;   in Loop: Header=BB5_27 Depth=1
Ltmp314:
	add	x0, sp, #400
	mov	x1, #0
	mov	w2, #10
	bl	__ZNSt3__14stoiERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPmi
Ltmp315:
; %bb.36:                               ;   in Loop: Header=BB5_27 Depth=1
Ltmp317:
	mov	x26, x0
	mov	w0, #80
	bl	__Znwm
Ltmp318:
; %bb.37:                               ;   in Loop: Header=BB5_27 Depth=1
	add	x8, x0, #80
	stp	x8, x8, [sp, #80]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, #32]
	str	q0, [x0, #64]
	str	x0, [sp, #72]
	mov	x8, #4607182418800017408
	str	x8, [x0, w26, sxtw #3]
	ldp	x26, x8, [sp, #456]
	cmp	x26, x8
	b.eq	LBB5_47
; %bb.38:                               ;   in Loop: Header=BB5_27 Depth=1
	stp	xzr, xzr, [x26, #8]
	str	xzr, [x26]
	ldp	x27, x8, [sp, #72]
	subs	x28, x8, x27
	b.eq	LBB5_42
; %bb.39:                               ;   in Loop: Header=BB5_27 Depth=1
	tbnz	x28, #63, LBB5_117
; %bb.40:                               ;   in Loop: Header=BB5_27 Depth=1
Ltmp320:
	mov	x0, x28
	bl	__Znwm
Ltmp321:
; %bb.41:                               ;   in Loop: Header=BB5_27 Depth=1
	asr	x8, x28, #3
	stp	x0, x0, [x26]
	add	x19, x0, x8, lsl #3
	str	x19, [x26, #16]
	mov	x1, x27
	mov	x2, x28
	bl	_memcpy
	str	x19, [x26, #8]
LBB5_42:                                ;   in Loop: Header=BB5_27 Depth=1
	add	x8, x26, #24
	str	x8, [sp, #456]
	b	LBB5_48
LBB5_43:                                ;   in Loop: Header=BB5_27 Depth=1
Ltmp306:
	mov	w0, #80
	bl	__Znwm
Ltmp307:
; %bb.44:                               ;   in Loop: Header=BB5_27 Depth=1
	add	x8, x0, #80
	stp	x8, x8, [sp, #80]
	movi.2d	v0, #0000000000000000
	stp	q0, q0, [x0]
	stp	q0, q0, [x0, #32]
	str	q0, [x0, #64]
	str	x0, [sp, #72]
	ldp	x8, x9, [sp, #456]
	cmp	x8, x9
	b.hs	LBB5_46
; %bb.45:                               ;   in Loop: Header=BB5_27 Depth=1
	stp	xzr, xzr, [x8, #8]
	str	xzr, [x8]
	ldr	x9, [sp, #72]
	str	x9, [x8]
	ldr	x9, [sp, #80]
	str	x9, [x8, #8]
	ldr	x9, [sp, #88]
	str	x9, [x8, #16]
	add	x8, x8, #24
	str	x8, [sp, #456]
	b	LBB5_52
LBB5_46:                                ;   in Loop: Header=BB5_27 Depth=1
Ltmp309:
	add	x0, sp, #448
	add	x1, sp, #72
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIS3_EEvOT_
Ltmp310:
	b	LBB5_48
LBB5_47:                                ;   in Loop: Header=BB5_27 Depth=1
Ltmp326:
	add	x0, sp, #448
	add	x1, sp, #72
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_
Ltmp327:
LBB5_48:                                ;   in Loop: Header=BB5_27 Depth=1
	ldr	x0, [sp, #72]
	cbz	x0, LBB5_52
; %bb.49:                               ;   in Loop: Header=BB5_27 Depth=1
	str	x0, [sp, #80]
LBB5_50:                                ;   in Loop: Header=BB5_27 Depth=1
	bl	__ZdlPv
	b	LBB5_52
LBB5_51:                                ;   in Loop: Header=BB5_52 Depth=2
	str	d9, [x28], #8
	str	x28, [sp, #104]
	mov	x25, x22
LBB5_52:                                ;   Parent Loop BB5_27 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB5_65 Depth 3
                                        ;       Child Loop BB5_67 Depth 3
Ltmp329:
	add	x0, sp, #120
	add	x1, sp, #400
	mov	w2, #44
	bl	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
Ltmp330:
; %bb.53:                               ;   in Loop: Header=BB5_52 Depth=2
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x8, x0, x8
	ldrb	w8, [x8, #32]
	tst	w8, w24
	b.ne	LBB5_70
; %bb.54:                               ;   in Loop: Header=BB5_52 Depth=2
Ltmp341:
	add	x0, sp, #400
	mov	x1, #0
	bl	__ZNSt3__14stodERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPm
Ltmp342:
; %bb.55:                               ;   in Loop: Header=BB5_52 Depth=2
	fmov	d1, x20
	fdiv	d1, d0, d1
	cmp	w21, #0
	fcsel	d9, d1, d0, ne
	ldp	x28, x8, [sp, #104]
	cmp	x28, x8
	b.ne	LBB5_51
; %bb.56:                               ;   in Loop: Header=BB5_52 Depth=2
	ldr	x26, [sp, #96]
	sub	x19, x28, x26
	asr	x25, x19, #3
	add	x8, x25, #1
	lsr	x9, x8, #61
	cbnz	x9, LBB5_114
; %bb.57:                               ;   in Loop: Header=BB5_52 Depth=2
	asr	x9, x19, #2
	cmp	x9, x8
	csel	x8, x9, x8, hi
	mov	x9, #9223372036854775800
	cmp	x19, x9
	csel	x27, x8, x23, lo
	cbz	x27, LBB5_61
; %bb.58:                               ;   in Loop: Header=BB5_52 Depth=2
	lsr	x8, x27, #61
	cbnz	x8, LBB5_115
; %bb.59:                               ;   in Loop: Header=BB5_52 Depth=2
	lsl	x0, x27, #3
Ltmp343:
	bl	__Znwm
Ltmp344:
; %bb.60:                               ;   in Loop: Header=BB5_52 Depth=2
	add	x8, x0, x25, lsl #3
	mov	x9, x8
	str	d9, [x9], #8
	cmp	x28, x26
	b.ne	LBB5_62
	b	LBB5_68
LBB5_61:                                ;   in Loop: Header=BB5_52 Depth=2
	mov	x0, #0
	add	x8, x0, x25, lsl #3
	mov	x9, x8
	str	d9, [x9], #8
	cmp	x28, x26
	b.eq	LBB5_68
LBB5_62:                                ;   in Loop: Header=BB5_52 Depth=2
	sub	x11, x28, #8
	sub	x10, x11, x26
	cmp	x10, #88
	b.lo	LBB5_67
; %bb.63:                               ;   in Loop: Header=BB5_52 Depth=2
	add	x12, x0, x19
	sub	x11, x11, x12
	add	x11, x11, #8
	cmp	x11, #64
	b.lo	LBB5_67
; %bb.64:                               ;   in Loop: Header=BB5_52 Depth=2
	lsr	x10, x10, #3
	add	x10, x10, #1
	and	x11, x10, #0x3ffffffffffffff8
	lsl	x13, x11, #3
	sub	x12, x28, x13
	sub	x8, x8, x13
	sub	x13, x28, #32
	add	x14, x0, x25, lsl #3
	sub	x14, x14, #32
	mov	x15, x11
LBB5_65:                                ;   Parent Loop BB5_27 Depth=1
                                        ;     Parent Loop BB5_52 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldp	q1, q0, [x13]
	ldp	q3, q2, [x13, #-32]
	stp	q1, q0, [x14]
	stp	q3, q2, [x14, #-32]
	sub	x13, x13, #64
	sub	x14, x14, #64
	sub	x15, x15, #8
	cbnz	x15, LBB5_65
; %bb.66:                               ;   in Loop: Header=BB5_52 Depth=2
	mov	x28, x12
	cmp	x10, x11
	b.eq	LBB5_68
LBB5_67:                                ;   Parent Loop BB5_27 Depth=1
                                        ;     Parent Loop BB5_52 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	d0, [x28, #-8]!
	str	d0, [x8, #-8]!
	cmp	x28, x26
	b.ne	LBB5_67
LBB5_68:                                ;   in Loop: Header=BB5_52 Depth=2
	add	x10, x0, x27, lsl #3
	stp	x8, x9, [sp, #96]
	str	x10, [sp, #112]
	mov	x25, x22
	cbz	x26, LBB5_52
; %bb.69:                               ;   in Loop: Header=BB5_27 Depth=1
	mov	x0, x26
	b	LBB5_50
LBB5_70:                                ;   in Loop: Header=BB5_27 Depth=1
	ldp	x26, x8, [sp, #480]
	cmp	x26, x8
	b.eq	LBB5_76
; %bb.71:                               ;   in Loop: Header=BB5_27 Depth=1
	stp	xzr, xzr, [x26, #8]
	str	xzr, [x26]
	ldp	x27, x8, [sp, #96]
	subs	x28, x8, x27
	b.eq	LBB5_75
; %bb.72:                               ;   in Loop: Header=BB5_27 Depth=1
	tbnz	x28, #63, LBB5_116
; %bb.73:                               ;   in Loop: Header=BB5_27 Depth=1
Ltmp332:
	mov	x0, x28
	bl	__Znwm
Ltmp333:
; %bb.74:                               ;   in Loop: Header=BB5_27 Depth=1
	asr	x8, x28, #3
	stp	x0, x0, [x26]
	add	x19, x0, x8, lsl #3
	str	x19, [x26, #16]
	mov	x1, x27
	mov	x2, x28
	bl	_memcpy
	str	x19, [x26, #8]
LBB5_75:                                ;   in Loop: Header=BB5_27 Depth=1
	add	x8, x26, #24
	str	x8, [sp, #480]
	b	LBB5_77
LBB5_76:                                ;   in Loop: Header=BB5_27 Depth=1
Ltmp338:
	add	x0, sp, #472
	add	x1, sp, #96
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_
Ltmp339:
LBB5_77:                                ;   in Loop: Header=BB5_27 Depth=1
	ldr	x0, [sp, #96]
	cbz	x0, LBB5_79
; %bb.78:                               ;   in Loop: Header=BB5_27 Depth=1
	str	x0, [sp, #104]
	bl	__ZdlPv
LBB5_79:                                ;   in Loop: Header=BB5_27 Depth=1
	ldrsb	w8, [sp, #423]
	tbz	w8, #31, LBB5_81
; %bb.80:                               ;   in Loop: Header=BB5_27 Depth=1
	ldr	x0, [sp, #400]
	bl	__ZdlPv
LBB5_81:                                ;   in Loop: Header=BB5_27 Depth=1
	ldp	x9, x8, [sp, #48]               ; 16-byte Folded Reload
	str	x8, [sp, #120]
	ldur	x8, [x8, #-24]
	add	x10, sp, #120
	str	x9, [x10, x8]
	ldr	x9, [sp, #40]                   ; 8-byte Folded Reload
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	stp	x9, x8, [sp, #136]
	ldrsb	w8, [sp, #231]
	tbz	w8, #31, LBB5_26
; %bb.82:                               ;   in Loop: Header=BB5_27 Depth=1
	ldr	x0, [sp, #208]
	bl	__ZdlPv
	b	LBB5_26
LBB5_83:
	ldr	w10, [sp, #4]                   ; 4-byte Folded Reload
	ldr	w8, [sp, #68]                   ; 4-byte Folded Reload
	orr	w8, w8, w10
	tbz	w8, #0, LBB5_87
; %bb.84:
	ldp	x1, x2, [sp, #472]
	sub	x8, x2, x1
	asr	x8, x8, #3
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	mul	x8, x8, x9
	ucvtf	d0, x8
	fmul	d0, d0, d8
	fcvtzu	x19, d0
	mov	w8, #24
	madd	x8, x19, x8, x1
	cbz	w10, LBB5_98
; %bb.85:
Ltmp297:
	add	x0, sp, #120
	mov	x2, x8
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_
Ltmp298:
; %bb.86:
	ldr	x1, [sp, #448]
	mov	w8, #24
	madd	x2, x19, x8, x1
Ltmp300:
	add	x0, sp, #400
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_
Ltmp301:
	b	LBB5_100
LBB5_87:
Ltmp285:
	add	x1, sp, #472
	mov	x0, x25
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
Ltmp286:
; %bb.88:
	add	x0, x25, #24
Ltmp288:
	add	x1, sp, #448
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
Ltmp289:
; %bb.89:
	ldrsb	w8, [sp, #447]
	tbnz	w8, #31, LBB5_101
LBB5_90:
	ldr	x19, [sp, #448]
	cbz	x19, LBB5_102
LBB5_91:
	ldr	x8, [sp, #456]
	mov	x0, x19
	cmp	x8, x19
	b.eq	LBB5_97
; %bb.92:
	mov	x20, x8
	b	LBB5_94
LBB5_93:                                ;   in Loop: Header=BB5_94 Depth=1
	mov	x8, x20
	cmp	x20, x19
	b.eq	LBB5_96
LBB5_94:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB5_93
; %bb.95:                               ;   in Loop: Header=BB5_94 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB5_93
LBB5_96:
	ldr	x0, [sp, #448]
LBB5_97:
	str	x19, [sp, #456]
	bl	__ZdlPv
	ldr	x19, [sp, #472]
	cbnz	x19, LBB5_103
	b	LBB5_110
LBB5_98:
Ltmp291:
	add	x0, sp, #120
	mov	x1, x8
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_
Ltmp292:
; %bb.99:
	mov	w8, #24
	ldp	x9, x2, [sp, #448]
	madd	x1, x19, x8, x9
Ltmp294:
	add	x0, sp, #400
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_
Ltmp295:
LBB5_100:
	ldur	q0, [sp, #120]
	str	q0, [x25]
	ldr	x8, [sp, #136]
	str	x8, [x25, #16]
	add	x8, sp, #400
	ldr	q0, [x8]
	stur	q0, [x25, #24]
	ldr	x8, [sp, #416]
	str	x8, [x25, #40]
	ldrsb	w8, [sp, #447]
	tbz	w8, #31, LBB5_90
LBB5_101:
	ldr	x0, [sp, #424]
	bl	__ZdlPv
	ldr	x19, [sp, #448]
	cbnz	x19, LBB5_91
LBB5_102:
	ldr	x19, [sp, #472]
	cbz	x19, LBB5_110
LBB5_103:
	ldr	x8, [sp, #480]
	mov	x0, x19
	cmp	x8, x19
	b.eq	LBB5_109
; %bb.104:
	mov	x20, x8
	b	LBB5_106
LBB5_105:                               ;   in Loop: Header=BB5_106 Depth=1
	mov	x8, x20
	cmp	x20, x19
	b.eq	LBB5_108
LBB5_106:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB5_105
; %bb.107:                              ;   in Loop: Header=BB5_106 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB5_105
LBB5_108:
	ldr	x0, [sp, #472]
LBB5_109:
	str	x19, [sp, #480]
	bl	__ZdlPv
LBB5_110:
Lloh105:
	adrp	x19, __ZTTNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh106:
	ldr	x19, [x19, __ZTTNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	ldr	x8, [x19]
	str	x8, [sp, #632]
	ldr	x9, [x19, #24]
	ldur	x8, [x8, #-24]
	add	x20, sp, #632
	str	x9, [x20, x8]
	add	x0, x20, #16
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
	add	x1, x19, #8
	add	x0, sp, #632
	bl	__ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x20, #424
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	ldur	x8, [x29, #-120]
Lloh107:
	adrp	x9, ___stack_chk_guard@GOTPAGE
Lloh108:
	ldr	x9, [x9, ___stack_chk_guard@GOTPAGEOFF]
Lloh109:
	ldr	x9, [x9]
	cmp	x9, x8
	b.ne	LBB5_122
; %bb.111:
	add	sp, sp, #1232
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	ret
LBB5_112:
Ltmp269:
	add	x0, sp, #96
	mov	x1, #0
	mov	w2, #10
	bl	__ZNSt3__14stoiERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEEPmi
Ltmp270:
; %bb.113:
	cmp	w0, #10
	cset	w8, lo
	str	w8, [sp, #68]                   ; 4-byte Folded Spill
	ldrsb	w8, [sp, #119]
	tbz	w8, #31, LBB5_20
	b	LBB5_19
LBB5_114:
Ltmp348:
	add	x0, sp, #96
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp349:
	b	LBB5_121
LBB5_115:
Ltmp346:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
Ltmp347:
	b	LBB5_121
LBB5_116:
Ltmp335:
	mov	x0, x26
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp336:
	b	LBB5_121
LBB5_117:
Ltmp323:
	mov	x0, x26
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp324:
	b	LBB5_121
LBB5_118:
	mov	w0, #16
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp351:
Lloh110:
	adrp	x0, l_.str.14@PAGE
Lloh111:
	add	x0, x0, l_.str.14@PAGEOFF
	add	x8, sp, #120
	mov	x1, x22
	bl	__ZNSt3__1plIcNS_11char_traitsIcEENS_9allocatorIcEEEENS_12basic_stringIT_T0_T1_EEPKS6_RKS9_
Ltmp352:
; %bb.119:
	mov	w20, #1
Ltmp354:
	add	x1, sp, #120
	mov	x0, x19
	bl	__ZNSt13runtime_errorC1ERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEE
Ltmp355:
; %bb.120:
Ltmp356:
	mov	w20, #0
Lloh112:
	adrp	x1, __ZTISt13runtime_error@GOTPAGE
Lloh113:
	ldr	x1, [x1, __ZTISt13runtime_error@GOTPAGEOFF]
Lloh114:
	adrp	x2, __ZNSt13runtime_errorD1Ev@GOTPAGE
Lloh115:
	ldr	x2, [x2, __ZNSt13runtime_errorD1Ev@GOTPAGEOFF]
	mov	x0, x19
	bl	___cxa_throw
Ltmp357:
LBB5_121:
	brk	#0x1
LBB5_122:
	bl	___stack_chk_fail
LBB5_123:
Ltmp271:
	mov	x23, x0
	cmp	w1, #1
	b.ne	LBB5_137
; %bb.124:
	mov	x0, x23
	bl	___cxa_begin_catch
Ltmp272:
	bl	___cxa_end_catch
Ltmp273:
; %bb.125:
	str	wzr, [sp, #68]                  ; 4-byte Folded Spill
	ldrsb	w8, [sp, #119]
	tbz	w8, #31, LBB5_20
	b	LBB5_19
LBB5_126:
Ltmp274:
	b	LBB5_136
LBB5_127:
Ltmp296:
	b	LBB5_129
LBB5_128:
Ltmp302:
LBB5_129:
	mov	x23, x0
	add	x0, sp, #120
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
	b	LBB5_168
LBB5_130:
Ltmp293:
	mov	x23, x0
	b	LBB5_168
LBB5_131:
Ltmp299:
	mov	x23, x0
	b	LBB5_168
LBB5_132:
Ltmp290:
	mov	x23, x0
	ldr	x1, [x25]
	cbz	x1, LBB5_168
; %bb.133:
	mov	x0, x22
	bl	__ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb.cold.1
	b	LBB5_168
LBB5_134:
Ltmp287:
	mov	x23, x0
	b	LBB5_168
LBB5_135:
Ltmp268:
LBB5_136:
	mov	x23, x0
LBB5_137:
	ldrsb	w8, [sp, #119]
	tbz	w8, #31, LBB5_139
; %bb.138:
	ldr	x0, [sp, #96]
	bl	__ZdlPv
LBB5_139:
	add	x0, sp, #120
	bl	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev
	b	LBB5_153
LBB5_140:
Ltmp265:
	b	LBB5_152
LBB5_141:
Ltmp358:
	mov	x23, x0
	ldrsb	w8, [sp, #143]
	tbz	w8, #31, LBB5_143
; %bb.142:
	ldr	x0, [sp, #120]
	bl	__ZdlPv
	tbnz	w20, #0, LBB5_145
	b	LBB5_171
LBB5_143:
	cbnz	w20, LBB5_145
	b	LBB5_171
LBB5_144:
Ltmp353:
	mov	x23, x0
LBB5_145:
	mov	x0, x19
	bl	___cxa_free_exception
	b	LBB5_171
LBB5_146:
Ltmp259:
	b	LBB5_148
LBB5_147:
Ltmp248:
LBB5_148:
	mov	x23, x0
	add	x0, sp, #120
	bl	__ZNSt3__16localeD1Ev
	b	LBB5_153
LBB5_149:
Ltmp241:
	mov	x23, x0
	b	LBB5_168
LBB5_150:
Ltmp238:
	b	LBB5_184
LBB5_151:
Ltmp262:
LBB5_152:
	mov	x23, x0
LBB5_153:
	ldrsb	w8, [sp, #423]
	tbz	w8, #31, LBB5_168
; %bb.154:
	ldr	x0, [sp, #400]
	bl	__ZdlPv
	b	LBB5_168
LBB5_155:
Ltmp328:
	b	LBB5_162
LBB5_156:
Ltmp325:
	b	LBB5_158
LBB5_157:
Ltmp322:
LBB5_158:
	mov	x23, x0
	ldr	x0, [x26]
	cbz	x0, LBB5_160
; %bb.159:
	str	x0, [x26, #8]
	bl	__ZdlPv
LBB5_160:
	str	x26, [sp, #456]
	b	LBB5_163
LBB5_161:
Ltmp311:
LBB5_162:
	mov	x23, x0
LBB5_163:
	ldr	x0, [sp, #72]
	cbnz	x0, LBB5_172
; %bb.164:
	ldr	x0, [sp, #96]
	cbnz	x0, LBB5_190
LBB5_165:
	ldrsb	w8, [sp, #423]
	tbz	w8, #31, LBB5_167
LBB5_166:
	ldr	x0, [sp, #400]
	bl	__ZdlPv
LBB5_167:
	add	x0, sp, #120
	bl	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev
LBB5_168:
	ldrsb	w8, [sp, #447]
	tbz	w8, #31, LBB5_170
; %bb.169:
	ldr	x0, [sp, #424]
	bl	__ZdlPv
LBB5_170:
	add	x0, sp, #448
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
	add	x0, sp, #472
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
LBB5_171:
	add	x0, sp, #632
	bl	__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEED1Ev
	mov	x0, x23
	bl	__Unwind_Resume
LBB5_172:
	str	x0, [sp, #80]
	bl	__ZdlPv
	ldr	x0, [sp, #96]
	cbz	x0, LBB5_165
	b	LBB5_190
LBB5_173:
Ltmp334:
	b	LBB5_175
LBB5_174:
Ltmp337:
LBB5_175:
	mov	x23, x0
	ldr	x0, [x26]
	cbz	x0, LBB5_177
; %bb.176:
	str	x0, [x26, #8]
	bl	__ZdlPv
LBB5_177:
	str	x26, [sp, #480]
	ldr	x0, [sp, #96]
	cbz	x0, LBB5_165
	b	LBB5_190
LBB5_178:
Ltmp308:
	b	LBB5_189
LBB5_179:
Ltmp319:
	b	LBB5_189
LBB5_180:
Ltmp316:
	b	LBB5_189
LBB5_181:
Ltmp340:
	b	LBB5_189
LBB5_182:
Ltmp305:
	mov	x23, x0
	b	LBB5_168
LBB5_183:
Ltmp281:
LBB5_184:
	mov	x23, x0
	add	x0, sp, #120
	bl	__ZNSt3__16localeD1Ev
	b	LBB5_168
LBB5_185:
Ltmp284:
	mov	x23, x0
	b	LBB5_168
LBB5_186:
Ltmp350:
	b	LBB5_189
LBB5_187:
Ltmp331:
	b	LBB5_189
LBB5_188:
Ltmp345:
LBB5_189:
	mov	x23, x0
	ldr	x0, [sp, #96]
	cbz	x0, LBB5_165
LBB5_190:
	str	x0, [sp, #104]
	bl	__ZdlPv
	ldrsb	w8, [sp, #423]
	tbnz	w8, #31, LBB5_166
	b	LBB5_167
	.loh AdrpLdrGotLdr	Lloh90, Lloh91, Lloh92
	.loh AdrpLdrGot	Lloh93, Lloh94
	.loh AdrpLdrGot	Lloh97, Lloh98
	.loh AdrpLdrGot	Lloh95, Lloh96
	.loh AdrpLdrGot	Lloh99, Lloh100
	.loh AdrpLdrGot	Lloh101, Lloh102
	.loh AdrpLdrGot	Lloh103, Lloh104
	.loh AdrpLdrGotLdr	Lloh107, Lloh108, Lloh109
	.loh AdrpLdrGot	Lloh105, Lloh106
	.loh AdrpAdd	Lloh110, Lloh111
	.loh AdrpLdrGot	Lloh114, Lloh115
	.loh AdrpLdrGot	Lloh112, Lloh113
Lfunc_end4:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table5:
Lexception4:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase1-Lttbaseref1
Lttbaseref1:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end4-Lcst_begin4
Lcst_begin4:
	.uleb128 Lfunc_begin4-Lfunc_begin4      ; >> Call Site 1 <<
	.uleb128 Ltmp232-Lfunc_begin4           ;   Call between Lfunc_begin4 and Ltmp232
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp232-Lfunc_begin4           ; >> Call Site 2 <<
	.uleb128 Ltmp233-Ltmp232                ;   Call between Ltmp232 and Ltmp233
	.uleb128 Ltmp241-Lfunc_begin4           ;     jumps to Ltmp241
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp234-Lfunc_begin4           ; >> Call Site 3 <<
	.uleb128 Ltmp237-Ltmp234                ;   Call between Ltmp234 and Ltmp237
	.uleb128 Ltmp238-Lfunc_begin4           ;     jumps to Ltmp238
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp239-Lfunc_begin4           ; >> Call Site 4 <<
	.uleb128 Ltmp240-Ltmp239                ;   Call between Ltmp239 and Ltmp240
	.uleb128 Ltmp241-Lfunc_begin4           ;     jumps to Ltmp241
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp242-Lfunc_begin4           ; >> Call Site 5 <<
	.uleb128 Ltmp243-Ltmp242                ;   Call between Ltmp242 and Ltmp243
	.uleb128 Ltmp262-Lfunc_begin4           ;     jumps to Ltmp262
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp244-Lfunc_begin4           ; >> Call Site 6 <<
	.uleb128 Ltmp247-Ltmp244                ;   Call between Ltmp244 and Ltmp247
	.uleb128 Ltmp248-Lfunc_begin4           ;     jumps to Ltmp248
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp249-Lfunc_begin4           ; >> Call Site 7 <<
	.uleb128 Ltmp254-Ltmp249                ;   Call between Ltmp249 and Ltmp254
	.uleb128 Ltmp262-Lfunc_begin4           ;     jumps to Ltmp262
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp255-Lfunc_begin4           ; >> Call Site 8 <<
	.uleb128 Ltmp258-Ltmp255                ;   Call between Ltmp255 and Ltmp258
	.uleb128 Ltmp259-Lfunc_begin4           ;     jumps to Ltmp259
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp260-Lfunc_begin4           ; >> Call Site 9 <<
	.uleb128 Ltmp261-Ltmp260                ;   Call between Ltmp260 and Ltmp261
	.uleb128 Ltmp262-Lfunc_begin4           ;     jumps to Ltmp262
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp263-Lfunc_begin4           ; >> Call Site 10 <<
	.uleb128 Ltmp264-Ltmp263                ;   Call between Ltmp263 and Ltmp264
	.uleb128 Ltmp265-Lfunc_begin4           ;     jumps to Ltmp265
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp266-Lfunc_begin4           ; >> Call Site 11 <<
	.uleb128 Ltmp267-Ltmp266                ;   Call between Ltmp266 and Ltmp267
	.uleb128 Ltmp268-Lfunc_begin4           ;     jumps to Ltmp268
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp275-Lfunc_begin4           ; >> Call Site 12 <<
	.uleb128 Ltmp276-Ltmp275                ;   Call between Ltmp275 and Ltmp276
	.uleb128 Ltmp284-Lfunc_begin4           ;     jumps to Ltmp284
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp277-Lfunc_begin4           ; >> Call Site 13 <<
	.uleb128 Ltmp280-Ltmp277                ;   Call between Ltmp277 and Ltmp280
	.uleb128 Ltmp281-Lfunc_begin4           ;     jumps to Ltmp281
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp282-Lfunc_begin4           ; >> Call Site 14 <<
	.uleb128 Ltmp283-Ltmp282                ;   Call between Ltmp282 and Ltmp283
	.uleb128 Ltmp284-Lfunc_begin4           ;     jumps to Ltmp284
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp303-Lfunc_begin4           ; >> Call Site 15 <<
	.uleb128 Ltmp304-Ltmp303                ;   Call between Ltmp303 and Ltmp304
	.uleb128 Ltmp305-Lfunc_begin4           ;     jumps to Ltmp305
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp312-Lfunc_begin4           ; >> Call Site 16 <<
	.uleb128 Ltmp313-Ltmp312                ;   Call between Ltmp312 and Ltmp313
	.uleb128 Ltmp340-Lfunc_begin4           ;     jumps to Ltmp340
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp314-Lfunc_begin4           ; >> Call Site 17 <<
	.uleb128 Ltmp315-Ltmp314                ;   Call between Ltmp314 and Ltmp315
	.uleb128 Ltmp316-Lfunc_begin4           ;     jumps to Ltmp316
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp317-Lfunc_begin4           ; >> Call Site 18 <<
	.uleb128 Ltmp318-Ltmp317                ;   Call between Ltmp317 and Ltmp318
	.uleb128 Ltmp319-Lfunc_begin4           ;     jumps to Ltmp319
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp320-Lfunc_begin4           ; >> Call Site 19 <<
	.uleb128 Ltmp321-Ltmp320                ;   Call between Ltmp320 and Ltmp321
	.uleb128 Ltmp322-Lfunc_begin4           ;     jumps to Ltmp322
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp321-Lfunc_begin4           ; >> Call Site 20 <<
	.uleb128 Ltmp306-Ltmp321                ;   Call between Ltmp321 and Ltmp306
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp306-Lfunc_begin4           ; >> Call Site 21 <<
	.uleb128 Ltmp307-Ltmp306                ;   Call between Ltmp306 and Ltmp307
	.uleb128 Ltmp308-Lfunc_begin4           ;     jumps to Ltmp308
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp309-Lfunc_begin4           ; >> Call Site 22 <<
	.uleb128 Ltmp310-Ltmp309                ;   Call between Ltmp309 and Ltmp310
	.uleb128 Ltmp311-Lfunc_begin4           ;     jumps to Ltmp311
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp326-Lfunc_begin4           ; >> Call Site 23 <<
	.uleb128 Ltmp327-Ltmp326                ;   Call between Ltmp326 and Ltmp327
	.uleb128 Ltmp328-Lfunc_begin4           ;     jumps to Ltmp328
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp329-Lfunc_begin4           ; >> Call Site 24 <<
	.uleb128 Ltmp330-Ltmp329                ;   Call between Ltmp329 and Ltmp330
	.uleb128 Ltmp331-Lfunc_begin4           ;     jumps to Ltmp331
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp341-Lfunc_begin4           ; >> Call Site 25 <<
	.uleb128 Ltmp344-Ltmp341                ;   Call between Ltmp341 and Ltmp344
	.uleb128 Ltmp345-Lfunc_begin4           ;     jumps to Ltmp345
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp332-Lfunc_begin4           ; >> Call Site 26 <<
	.uleb128 Ltmp333-Ltmp332                ;   Call between Ltmp332 and Ltmp333
	.uleb128 Ltmp334-Lfunc_begin4           ;     jumps to Ltmp334
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp333-Lfunc_begin4           ; >> Call Site 27 <<
	.uleb128 Ltmp338-Ltmp333                ;   Call between Ltmp333 and Ltmp338
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp338-Lfunc_begin4           ; >> Call Site 28 <<
	.uleb128 Ltmp339-Ltmp338                ;   Call between Ltmp338 and Ltmp339
	.uleb128 Ltmp340-Lfunc_begin4           ;     jumps to Ltmp340
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp297-Lfunc_begin4           ; >> Call Site 29 <<
	.uleb128 Ltmp298-Ltmp297                ;   Call between Ltmp297 and Ltmp298
	.uleb128 Ltmp299-Lfunc_begin4           ;     jumps to Ltmp299
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp300-Lfunc_begin4           ; >> Call Site 30 <<
	.uleb128 Ltmp301-Ltmp300                ;   Call between Ltmp300 and Ltmp301
	.uleb128 Ltmp302-Lfunc_begin4           ;     jumps to Ltmp302
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp285-Lfunc_begin4           ; >> Call Site 31 <<
	.uleb128 Ltmp286-Ltmp285                ;   Call between Ltmp285 and Ltmp286
	.uleb128 Ltmp287-Lfunc_begin4           ;     jumps to Ltmp287
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp288-Lfunc_begin4           ; >> Call Site 32 <<
	.uleb128 Ltmp289-Ltmp288                ;   Call between Ltmp288 and Ltmp289
	.uleb128 Ltmp290-Lfunc_begin4           ;     jumps to Ltmp290
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp291-Lfunc_begin4           ; >> Call Site 33 <<
	.uleb128 Ltmp292-Ltmp291                ;   Call between Ltmp291 and Ltmp292
	.uleb128 Ltmp293-Lfunc_begin4           ;     jumps to Ltmp293
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp294-Lfunc_begin4           ; >> Call Site 34 <<
	.uleb128 Ltmp295-Ltmp294                ;   Call between Ltmp294 and Ltmp295
	.uleb128 Ltmp296-Lfunc_begin4           ;     jumps to Ltmp296
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp269-Lfunc_begin4           ; >> Call Site 35 <<
	.uleb128 Ltmp270-Ltmp269                ;   Call between Ltmp269 and Ltmp270
	.uleb128 Ltmp271-Lfunc_begin4           ;     jumps to Ltmp271
	.byte	3                               ;   On action: 2
	.uleb128 Ltmp348-Lfunc_begin4           ; >> Call Site 36 <<
	.uleb128 Ltmp347-Ltmp348                ;   Call between Ltmp348 and Ltmp347
	.uleb128 Ltmp350-Lfunc_begin4           ;     jumps to Ltmp350
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp335-Lfunc_begin4           ; >> Call Site 37 <<
	.uleb128 Ltmp336-Ltmp335                ;   Call between Ltmp335 and Ltmp336
	.uleb128 Ltmp337-Lfunc_begin4           ;     jumps to Ltmp337
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp323-Lfunc_begin4           ; >> Call Site 38 <<
	.uleb128 Ltmp324-Ltmp323                ;   Call between Ltmp323 and Ltmp324
	.uleb128 Ltmp325-Lfunc_begin4           ;     jumps to Ltmp325
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp324-Lfunc_begin4           ; >> Call Site 39 <<
	.uleb128 Ltmp351-Ltmp324                ;   Call between Ltmp324 and Ltmp351
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp351-Lfunc_begin4           ; >> Call Site 40 <<
	.uleb128 Ltmp352-Ltmp351                ;   Call between Ltmp351 and Ltmp352
	.uleb128 Ltmp353-Lfunc_begin4           ;     jumps to Ltmp353
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp354-Lfunc_begin4           ; >> Call Site 41 <<
	.uleb128 Ltmp357-Ltmp354                ;   Call between Ltmp354 and Ltmp357
	.uleb128 Ltmp358-Lfunc_begin4           ;     jumps to Ltmp358
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp357-Lfunc_begin4           ; >> Call Site 42 <<
	.uleb128 Ltmp272-Ltmp357                ;   Call between Ltmp357 and Ltmp272
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp272-Lfunc_begin4           ; >> Call Site 43 <<
	.uleb128 Ltmp273-Ltmp272                ;   Call between Ltmp272 and Ltmp273
	.uleb128 Ltmp274-Lfunc_begin4           ;     jumps to Ltmp274
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp273-Lfunc_begin4           ; >> Call Site 44 <<
	.uleb128 Lfunc_end4-Ltmp273             ;   Call between Ltmp273 and Lfunc_end4
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end4:
	.byte	0                               ; >> Action Record 1 <<
                                        ;   Cleanup
	.byte	0                               ;   No further actions
	.byte	1                               ; >> Action Record 2 <<
                                        ;   Catch TypeInfo 1
	.byte	125                             ;   Continue to action 1
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
Ltmp668:                                ; TypeInfo 1
	.long	__ZTISt9exception@GOT-Ltmp668
Lttbase1:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN10DataLoader17reshape_to_imagesERKNSt3__16vectorINS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEEmm ; -- Begin function _ZN10DataLoader17reshape_to_imagesERKNSt3__16vectorINS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEEmm
	.weak_def_can_be_hidden	__ZN10DataLoader17reshape_to_imagesERKNSt3__16vectorINS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEEmm
	.p2align	2
__ZN10DataLoader17reshape_to_imagesERKNSt3__16vectorINS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEEmm: ; @_ZN10DataLoader17reshape_to_imagesERKNSt3__16vectorINS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEEmm
Lfunc_begin5:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception5
; %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	stp	xzr, xzr, [x8]
	str	xzr, [x8, #16]
	ldp	x24, x25, [x0]
	cmp	x24, x25
	b.eq	LBB6_29
; %bb.1:
	mov	x20, x2
	mov	x21, x1
	mov	x19, x8
	lsl	x22, x2, #3
	cmp	x1, #0
	ccmp	x2, #0, #4, ne
	cset	w26, eq
	mov	w27, #24
	b	LBB6_5
LBB6_2:                                 ;   in Loop: Header=BB6_5 Depth=1
	ldr	x0, [sp, #24]
LBB6_3:                                 ;   in Loop: Header=BB6_5 Depth=1
	str	x23, [sp, #32]
	bl	__ZdlPv
LBB6_4:                                 ;   in Loop: Header=BB6_5 Depth=1
	add	x24, x24, #24
	cmp	x24, x25
	b.eq	LBB6_29
LBB6_5:                                 ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB6_18 Depth 2
                                        ;       Child Loop BB6_20 Depth 3
                                        ;     Child Loop BB6_27 Depth 2
	stp	xzr, xzr, [sp]
	str	xzr, [sp, #16]
	cbz	x20, LBB6_9
; %bb.6:                                ;   in Loop: Header=BB6_5 Depth=1
	lsr	x8, x20, #61
	cbnz	x8, LBB6_30
; %bb.7:                                ;   in Loop: Header=BB6_5 Depth=1
Ltmp359:
	mov	x0, x22
	bl	__Znwm
Ltmp360:
; %bb.8:                                ;   in Loop: Header=BB6_5 Depth=1
	mov	x23, x0
	add	x8, x0, x20, lsl #3
	str	x0, [sp]
	str	x8, [sp, #16]
	mov	x1, x22
	bl	_bzero
	add	x8, x23, x22
	str	x8, [sp, #8]
LBB6_9:                                 ;   in Loop: Header=BB6_5 Depth=1
Ltmp365:
	add	x0, sp, #24
	mov	x2, sp
	mov	x1, x21
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2EmRKS3_
Ltmp366:
; %bb.10:                               ;   in Loop: Header=BB6_5 Depth=1
	ldr	x0, [sp]
	cbz	x0, LBB6_12
; %bb.11:                               ;   in Loop: Header=BB6_5 Depth=1
	str	x0, [sp, #8]
	bl	__ZdlPv
LBB6_12:                                ;   in Loop: Header=BB6_5 Depth=1
	tbz	w26, #0, LBB6_16
LBB6_13:                                ;   in Loop: Header=BB6_5 Depth=1
	ldp	x23, x8, [x19, #8]
	cmp	x23, x8
	b.eq	LBB6_22
; %bb.14:                               ;   in Loop: Header=BB6_5 Depth=1
Ltmp368:
	add	x1, sp, #24
	mov	x0, x23
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
Ltmp369:
; %bb.15:                               ;   in Loop: Header=BB6_5 Depth=1
	add	x8, x23, #24
	str	x8, [x19, #8]
	b	LBB6_23
LBB6_16:                                ;   in Loop: Header=BB6_5 Depth=1
	mov	x8, #0
	mov	x9, #0
	ldp	x10, x11, [x24]
	sub	x11, x11, x10
	asr	x11, x11, #3
	b	LBB6_18
LBB6_17:                                ;   in Loop: Header=BB6_18 Depth=2
	add	x9, x9, #1
	add	x10, x10, x22
	add	x8, x8, x20
	cmp	x9, x21
	b.eq	LBB6_13
LBB6_18:                                ;   Parent Loop BB6_5 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB6_20 Depth 3
	mov	x12, #0
	ldr	x13, [sp, #24]
	madd	x13, x9, x27, x13
	b	LBB6_20
LBB6_19:                                ;   in Loop: Header=BB6_20 Depth=3
	add	x12, x12, #1
	cmp	x20, x12
	b.eq	LBB6_17
LBB6_20:                                ;   Parent Loop BB6_5 Depth=1
                                        ;     Parent Loop BB6_18 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	add	x14, x8, x12
	cmp	x14, x11
	b.hs	LBB6_19
; %bb.21:                               ;   in Loop: Header=BB6_20 Depth=3
	lsl	x14, x12, #3
	ldr	d0, [x10, x14]
	ldr	x15, [x13]
	str	d0, [x15, x14]
	b	LBB6_19
LBB6_22:                                ;   in Loop: Header=BB6_5 Depth=1
Ltmp371:
	add	x1, sp, #24
	mov	x0, x19
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE21__push_back_slow_pathIRKS5_EEvOT_
Ltmp372:
LBB6_23:                                ;   in Loop: Header=BB6_5 Depth=1
	ldr	x23, [sp, #24]
	cbz	x23, LBB6_4
; %bb.24:                               ;   in Loop: Header=BB6_5 Depth=1
	ldr	x8, [sp, #32]
	mov	x0, x23
	cmp	x8, x23
	b.eq	LBB6_3
; %bb.25:                               ;   in Loop: Header=BB6_5 Depth=1
	mov	x28, x8
	b	LBB6_27
LBB6_26:                                ;   in Loop: Header=BB6_27 Depth=2
	mov	x8, x28
	cmp	x28, x23
	b.eq	LBB6_2
LBB6_27:                                ;   Parent Loop BB6_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x28, #-24]!
	cbz	x0, LBB6_26
; %bb.28:                               ;   in Loop: Header=BB6_27 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB6_26
LBB6_29:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	ret
LBB6_30:
Ltmp362:
	mov	x0, sp
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp363:
; %bb.31:
	brk	#0x1
LBB6_32:
Ltmp373:
	mov	x20, x0
	b	LBB6_35
LBB6_33:
Ltmp361:
	mov	x20, x0
	b	LBB6_40
LBB6_34:
Ltmp370:
	mov	x20, x0
	str	x23, [x19, #8]
LBB6_35:
	add	x0, sp, #24
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
	b	LBB6_40
LBB6_36:
Ltmp364:
	b	LBB6_38
LBB6_37:
Ltmp367:
LBB6_38:
	mov	x20, x0
	ldr	x0, [sp]
	cbz	x0, LBB6_40
; %bb.39:
	str	x0, [sp, #8]
	bl	__ZdlPv
LBB6_40:
	mov	x0, x19
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end5:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table6:
Lexception5:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end5-Lcst_begin5
Lcst_begin5:
	.uleb128 Ltmp359-Lfunc_begin5           ; >> Call Site 1 <<
	.uleb128 Ltmp360-Ltmp359                ;   Call between Ltmp359 and Ltmp360
	.uleb128 Ltmp361-Lfunc_begin5           ;     jumps to Ltmp361
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp360-Lfunc_begin5           ; >> Call Site 2 <<
	.uleb128 Ltmp365-Ltmp360                ;   Call between Ltmp360 and Ltmp365
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp365-Lfunc_begin5           ; >> Call Site 3 <<
	.uleb128 Ltmp366-Ltmp365                ;   Call between Ltmp365 and Ltmp366
	.uleb128 Ltmp367-Lfunc_begin5           ;     jumps to Ltmp367
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp368-Lfunc_begin5           ; >> Call Site 4 <<
	.uleb128 Ltmp369-Ltmp368                ;   Call between Ltmp368 and Ltmp369
	.uleb128 Ltmp370-Lfunc_begin5           ;     jumps to Ltmp370
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp371-Lfunc_begin5           ; >> Call Site 5 <<
	.uleb128 Ltmp372-Ltmp371                ;   Call between Ltmp371 and Ltmp372
	.uleb128 Ltmp373-Lfunc_begin5           ;     jumps to Ltmp373
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp362-Lfunc_begin5           ; >> Call Site 6 <<
	.uleb128 Ltmp363-Ltmp362                ;   Call between Ltmp362 and Ltmp363
	.uleb128 Ltmp364-Lfunc_begin5           ;     jumps to Ltmp364
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp363-Lfunc_begin5           ; >> Call Site 7 <<
	.uleb128 Lfunc_end5-Ltmp363             ;   Call between Ltmp363 and Lfunc_end5
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end5:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm ; -- Begin function _ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm
	.weak_def_can_be_hidden	__ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm
	.p2align	2
__ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm: ; @_ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm
Lfunc_begin6:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception6
; %bb.0:
	sub	sp, sp, #160
	.cfi_def_cfa_offset 160
	stp	x28, x27, [sp, #64]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #80]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #96]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #112]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #128]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #144]            ; 16-byte Folded Spill
	add	x29, sp, #144
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	str	x3, [sp, #16]                   ; 8-byte Folded Spill
	str	x1, [sp, #32]                   ; 8-byte Folded Spill
	stp	xzr, xzr, [x8]
	str	xzr, [x8, #16]
	ldp	x26, x25, [x0]
	cmp	x26, x25
	b.eq	LBB7_59
; %bb.1:
	mov	x22, x8
	ldr	x8, [sp, #16]                   ; 8-byte Folded Reload
	cbz	x8, LBB7_5
; %bb.2:
	ldr	x8, [sp, #32]                   ; 8-byte Folded Reload
	cbz	x8, LBB7_50
; %bb.3:
	mov	x21, x2
	mov	w28, #24
	stp	x25, x22, [sp]                  ; 16-byte Folded Spill
	b	LBB7_15
LBB7_4:                                 ;   in Loop: Header=BB7_5 Depth=1
	add	x26, x26, #24
	cmp	x26, x25
	b.eq	LBB7_59
LBB7_5:                                 ; =>This Inner Loop Header: Depth=1
	stp	xzr, xzr, [sp, #40]
	str	xzr, [sp, #56]
	ldp	x23, x8, [x22, #8]
	cmp	x23, x8
	b.eq	LBB7_11
; %bb.6:                                ;   in Loop: Header=BB7_5 Depth=1
	mov	x24, x23
	str	xzr, [x24, #8]!
	str	xzr, [x23, #16]
	str	xzr, [x23]
	ldp	x20, x8, [sp, #40]
	subs	x21, x8, x20
	b.eq	LBB7_10
; %bb.7:                                ;   in Loop: Header=BB7_5 Depth=1
	tbnz	x21, #63, LBB7_62
; %bb.8:                                ;   in Loop: Header=BB7_5 Depth=1
Ltmp394:
	mov	x0, x21
	bl	__Znwm
Ltmp395:
; %bb.9:                                ;   in Loop: Header=BB7_5 Depth=1
	asr	x8, x21, #3
	stp	x0, x0, [x23]
	add	x19, x0, x8, lsl #3
	str	x19, [x23, #16]
	mov	x1, x20
	mov	x2, x21
	bl	_memcpy
	str	x19, [x23, #8]
LBB7_10:                                ;   in Loop: Header=BB7_5 Depth=1
	add	x8, x23, #24
	str	x8, [x22, #8]
	b	LBB7_12
LBB7_11:                                ;   in Loop: Header=BB7_5 Depth=1
Ltmp400:
	add	x1, sp, #40
	mov	x0, x22
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_
Ltmp401:
LBB7_12:                                ;   in Loop: Header=BB7_5 Depth=1
	ldr	x0, [sp, #40]
	cbz	x0, LBB7_4
; %bb.13:                               ;   in Loop: Header=BB7_5 Depth=1
	str	x0, [sp, #48]
	bl	__ZdlPv
	b	LBB7_4
LBB7_14:                                ;   in Loop: Header=BB7_15 Depth=1
	add	x26, x26, #24
	cmp	x26, x25
	b.eq	LBB7_59
LBB7_15:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB7_18 Depth 2
                                        ;       Child Loop BB7_20 Depth 3
                                        ;         Child Loop BB7_23 Depth 4
                                        ;           Child Loop BB7_35 Depth 5
                                        ;           Child Loop BB7_37 Depth 5
	stp	xzr, xzr, [sp, #40]
	str	xzr, [sp, #56]
	cbz	x21, LBB7_40
; %bb.16:                               ;   in Loop: Header=BB7_15 Depth=1
	mov	x9, #0
	b	LBB7_18
LBB7_17:                                ;   in Loop: Header=BB7_18 Depth=2
	ldp	x8, x9, [sp, #16]               ; 16-byte Folded Reload
	add	x9, x9, #1
	cmp	x9, x8
	b.eq	LBB7_40
LBB7_18:                                ;   Parent Loop BB7_15 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB7_20 Depth 3
                                        ;         Child Loop BB7_23 Depth 4
                                        ;           Child Loop BB7_35 Depth 5
                                        ;           Child Loop BB7_37 Depth 5
	str	x9, [sp, #24]                   ; 8-byte Folded Spill
	mov	x25, #0
	b	LBB7_20
LBB7_19:                                ;   in Loop: Header=BB7_20 Depth=3
	add	x25, x25, #1
	ldr	x8, [sp, #32]                   ; 8-byte Folded Reload
	cmp	x25, x8
	b.eq	LBB7_17
LBB7_20:                                ;   Parent Loop BB7_15 Depth=1
                                        ;     Parent Loop BB7_18 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB7_23 Depth 4
                                        ;           Child Loop BB7_35 Depth 5
                                        ;           Child Loop BB7_37 Depth 5
	mov	x20, #0
	b	LBB7_23
LBB7_21:                                ;   in Loop: Header=BB7_23 Depth=4
	ldr	d0, [x19, x20, lsl #3]
	str	d0, [x22], #8
	str	x22, [sp, #48]
LBB7_22:                                ;   in Loop: Header=BB7_23 Depth=4
	add	x20, x20, #1
	cmp	x20, x21
	b.eq	LBB7_19
LBB7_23:                                ;   Parent Loop BB7_15 Depth=1
                                        ;     Parent Loop BB7_18 Depth=2
                                        ;       Parent Loop BB7_20 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB7_35 Depth 5
                                        ;           Child Loop BB7_37 Depth 5
	ldr	x8, [x26]
	mul	x9, x25, x28
	ldr	x19, [x8, x9]
	ldp	x22, x8, [sp, #48]
	cmp	x22, x8
	b.ne	LBB7_21
; %bb.24:                               ;   in Loop: Header=BB7_23 Depth=4
	ldr	x23, [sp, #40]
	sub	x28, x22, x23
	asr	x27, x28, #3
	add	x8, x27, #1
	lsr	x9, x8, #61
	cbnz	x9, LBB7_60
; %bb.25:                               ;   in Loop: Header=BB7_23 Depth=4
	asr	x9, x28, #2
	cmp	x9, x8
	csel	x8, x9, x8, hi
	mov	x9, #9223372036854775800
	cmp	x28, x9
	mov	x9, #2305843009213693951
	csel	x24, x8, x9, lo
	cbz	x24, LBB7_31
; %bb.26:                               ;   in Loop: Header=BB7_23 Depth=4
	lsr	x8, x24, #61
	cbnz	x8, LBB7_61
; %bb.27:                               ;   in Loop: Header=BB7_23 Depth=4
	lsl	x0, x24, #3
Ltmp374:
	bl	__Znwm
Ltmp375:
; %bb.28:                               ;   in Loop: Header=BB7_23 Depth=4
	add	x8, x0, x27, lsl #3
	ldr	d0, [x19, x20, lsl #3]
	mov	x9, x8
	str	d0, [x9], #8
	cmp	x22, x23
	b.eq	LBB7_32
LBB7_29:                                ;   in Loop: Header=BB7_23 Depth=4
	sub	x11, x22, #8
	sub	x10, x11, x23
	cmp	x10, #88
	b.hs	LBB7_33
; %bb.30:                               ;   in Loop: Header=BB7_23 Depth=4
	mov	w28, #24
	b	LBB7_37
LBB7_31:                                ;   in Loop: Header=BB7_23 Depth=4
	mov	x0, #0
	add	x8, x0, x27, lsl #3
	ldr	d0, [x19, x20, lsl #3]
	mov	x9, x8
	str	d0, [x9], #8
	cmp	x22, x23
	b.ne	LBB7_29
LBB7_32:                                ;   in Loop: Header=BB7_23 Depth=4
	mov	w28, #24
	b	LBB7_38
LBB7_33:                                ;   in Loop: Header=BB7_23 Depth=4
	add	x12, x0, x28
	sub	x11, x11, x12
	add	x11, x11, #8
	cmp	x11, #64
	mov	w28, #24
	b.lo	LBB7_37
; %bb.34:                               ;   in Loop: Header=BB7_23 Depth=4
	lsr	x10, x10, #3
	add	x10, x10, #1
	and	x11, x10, #0x3ffffffffffffff8
	lsl	x13, x11, #3
	sub	x12, x22, x13
	sub	x8, x8, x13
	sub	x13, x22, #32
	add	x14, x0, x27, lsl #3
	sub	x14, x14, #32
	mov	x15, x11
LBB7_35:                                ;   Parent Loop BB7_15 Depth=1
                                        ;     Parent Loop BB7_18 Depth=2
                                        ;       Parent Loop BB7_20 Depth=3
                                        ;         Parent Loop BB7_23 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldp	q1, q0, [x13]
	ldp	q3, q2, [x13, #-32]
	stp	q1, q0, [x14]
	stp	q3, q2, [x14, #-32]
	sub	x13, x13, #64
	sub	x14, x14, #64
	sub	x15, x15, #8
	cbnz	x15, LBB7_35
; %bb.36:                               ;   in Loop: Header=BB7_23 Depth=4
	mov	x22, x12
	cmp	x10, x11
	b.eq	LBB7_38
LBB7_37:                                ;   Parent Loop BB7_15 Depth=1
                                        ;     Parent Loop BB7_18 Depth=2
                                        ;       Parent Loop BB7_20 Depth=3
                                        ;         Parent Loop BB7_23 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	ldr	d0, [x22, #-8]!
	str	d0, [x8, #-8]!
	cmp	x22, x23
	b.ne	LBB7_37
LBB7_38:                                ;   in Loop: Header=BB7_23 Depth=4
	add	x10, x0, x24, lsl #3
	stp	x8, x9, [sp, #40]
	str	x10, [sp, #56]
	cbz	x23, LBB7_22
; %bb.39:                               ;   in Loop: Header=BB7_23 Depth=4
	mov	x0, x23
	bl	__ZdlPv
	b	LBB7_22
LBB7_40:                                ;   in Loop: Header=BB7_15 Depth=1
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	ldp	x23, x8, [x22, #8]
	cmp	x23, x8
	b.eq	LBB7_46
; %bb.41:                               ;   in Loop: Header=BB7_15 Depth=1
	mov	x24, x23
	str	xzr, [x24, #8]!
	str	xzr, [x23, #16]
	str	xzr, [x23]
	ldp	x20, x8, [sp, #40]
	subs	x25, x8, x20
	b.eq	LBB7_45
; %bb.42:                               ;   in Loop: Header=BB7_15 Depth=1
	tbnz	x25, #63, LBB7_63
; %bb.43:                               ;   in Loop: Header=BB7_15 Depth=1
Ltmp382:
	mov	x0, x25
	bl	__Znwm
Ltmp383:
; %bb.44:                               ;   in Loop: Header=BB7_15 Depth=1
	asr	x8, x25, #3
	stp	x0, x0, [x23]
	add	x19, x0, x8, lsl #3
	str	x19, [x23, #16]
	mov	x1, x20
	mov	x2, x25
	bl	_memcpy
	str	x19, [x23, #8]
LBB7_45:                                ;   in Loop: Header=BB7_15 Depth=1
	add	x8, x23, #24
	str	x8, [x22, #8]
	b	LBB7_47
LBB7_46:                                ;   in Loop: Header=BB7_15 Depth=1
Ltmp385:
	add	x1, sp, #40
	mov	x0, x22
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_
Ltmp386:
LBB7_47:                                ;   in Loop: Header=BB7_15 Depth=1
	ldr	x0, [sp, #40]
	ldr	x25, [sp]                       ; 8-byte Folded Reload
	cbz	x0, LBB7_14
; %bb.48:                               ;   in Loop: Header=BB7_15 Depth=1
	str	x0, [sp, #48]
	bl	__ZdlPv
	b	LBB7_14
LBB7_49:                                ;   in Loop: Header=BB7_50 Depth=1
	add	x26, x26, #24
	cmp	x26, x25
	b.eq	LBB7_59
LBB7_50:                                ; =>This Inner Loop Header: Depth=1
	stp	xzr, xzr, [sp, #40]
	str	xzr, [sp, #56]
	ldp	x23, x8, [x22, #8]
	cmp	x23, x8
	b.eq	LBB7_56
; %bb.51:                               ;   in Loop: Header=BB7_50 Depth=1
	mov	x24, x23
	str	xzr, [x24, #8]!
	str	xzr, [x23, #16]
	str	xzr, [x23]
	ldp	x20, x8, [sp, #40]
	subs	x21, x8, x20
	b.eq	LBB7_55
; %bb.52:                               ;   in Loop: Header=BB7_50 Depth=1
	tbnz	x21, #63, LBB7_62
; %bb.53:                               ;   in Loop: Header=BB7_50 Depth=1
Ltmp388:
	mov	x0, x21
	bl	__Znwm
Ltmp389:
; %bb.54:                               ;   in Loop: Header=BB7_50 Depth=1
	asr	x8, x21, #3
	stp	x0, x0, [x23]
	add	x19, x0, x8, lsl #3
	str	x19, [x23, #16]
	mov	x1, x20
	mov	x2, x21
	bl	_memcpy
	str	x19, [x23, #8]
LBB7_55:                                ;   in Loop: Header=BB7_50 Depth=1
	add	x8, x23, #24
	str	x8, [x22, #8]
	b	LBB7_57
LBB7_56:                                ;   in Loop: Header=BB7_50 Depth=1
Ltmp391:
	add	x1, sp, #40
	mov	x0, x22
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_
Ltmp392:
LBB7_57:                                ;   in Loop: Header=BB7_50 Depth=1
	ldr	x0, [sp, #40]
	cbz	x0, LBB7_49
; %bb.58:                               ;   in Loop: Header=BB7_50 Depth=1
	str	x0, [sp, #48]
	bl	__ZdlPv
	b	LBB7_49
LBB7_59:
	ldp	x29, x30, [sp, #144]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #128]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #112]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #96]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #80]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #64]             ; 16-byte Folded Reload
	add	sp, sp, #160
	ret
LBB7_60:
Ltmp379:
	add	x0, sp, #40
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp380:
	b	LBB7_64
LBB7_61:
Ltmp377:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
Ltmp378:
	b	LBB7_64
LBB7_62:
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
LBB7_63:
Ltmp397:
	mov	x0, x23
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp398:
LBB7_64:
	brk	#0x1
LBB7_65:
Ltmp393:
	b	LBB7_70
LBB7_66:
Ltmp390:
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
	b	LBB7_73
LBB7_67:
Ltmp387:
	b	LBB7_70
LBB7_68:
Ltmp384:
	b	LBB7_73
LBB7_69:
Ltmp402:
LBB7_70:
	mov	x20, x0
	b	LBB7_79
LBB7_71:
Ltmp396:
	str	x22, [sp, #8]                   ; 8-byte Folded Spill
	b	LBB7_73
LBB7_72:
Ltmp399:
LBB7_73:
	mov	x20, x0
	ldr	x0, [x23]
	cbz	x0, LBB7_75
; %bb.74:
	str	x0, [x24]
	bl	__ZdlPv
LBB7_75:
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
	str	x23, [x22, #8]
	b	LBB7_79
LBB7_76:
Ltmp376:
	b	LBB7_78
LBB7_77:
Ltmp381:
LBB7_78:
	mov	x20, x0
	ldr	x22, [sp, #8]                   ; 8-byte Folded Reload
LBB7_79:
	ldr	x0, [sp, #40]
	cbz	x0, LBB7_81
; %bb.80:
	str	x0, [sp, #48]
	bl	__ZdlPv
LBB7_81:
	ldr	x1, [x22]
	cbz	x1, LBB7_83
; %bb.82:
	add	x0, x22, #8
	mov	x2, x22
	bl	__ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm.cold.1
LBB7_83:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end6:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table7:
Lexception6:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end6-Lcst_begin6
Lcst_begin6:
	.uleb128 Ltmp394-Lfunc_begin6           ; >> Call Site 1 <<
	.uleb128 Ltmp395-Ltmp394                ;   Call between Ltmp394 and Ltmp395
	.uleb128 Ltmp396-Lfunc_begin6           ;     jumps to Ltmp396
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp395-Lfunc_begin6           ; >> Call Site 2 <<
	.uleb128 Ltmp400-Ltmp395                ;   Call between Ltmp395 and Ltmp400
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp400-Lfunc_begin6           ; >> Call Site 3 <<
	.uleb128 Ltmp401-Ltmp400                ;   Call between Ltmp400 and Ltmp401
	.uleb128 Ltmp402-Lfunc_begin6           ;     jumps to Ltmp402
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp374-Lfunc_begin6           ; >> Call Site 4 <<
	.uleb128 Ltmp375-Ltmp374                ;   Call between Ltmp374 and Ltmp375
	.uleb128 Ltmp376-Lfunc_begin6           ;     jumps to Ltmp376
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp382-Lfunc_begin6           ; >> Call Site 5 <<
	.uleb128 Ltmp383-Ltmp382                ;   Call between Ltmp382 and Ltmp383
	.uleb128 Ltmp384-Lfunc_begin6           ;     jumps to Ltmp384
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp383-Lfunc_begin6           ; >> Call Site 6 <<
	.uleb128 Ltmp385-Ltmp383                ;   Call between Ltmp383 and Ltmp385
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp385-Lfunc_begin6           ; >> Call Site 7 <<
	.uleb128 Ltmp386-Ltmp385                ;   Call between Ltmp385 and Ltmp386
	.uleb128 Ltmp387-Lfunc_begin6           ;     jumps to Ltmp387
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp388-Lfunc_begin6           ; >> Call Site 8 <<
	.uleb128 Ltmp389-Ltmp388                ;   Call between Ltmp388 and Ltmp389
	.uleb128 Ltmp390-Lfunc_begin6           ;     jumps to Ltmp390
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp389-Lfunc_begin6           ; >> Call Site 9 <<
	.uleb128 Ltmp391-Ltmp389                ;   Call between Ltmp389 and Ltmp391
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp391-Lfunc_begin6           ; >> Call Site 10 <<
	.uleb128 Ltmp392-Ltmp391                ;   Call between Ltmp391 and Ltmp392
	.uleb128 Ltmp393-Lfunc_begin6           ;     jumps to Ltmp393
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp379-Lfunc_begin6           ; >> Call Site 11 <<
	.uleb128 Ltmp378-Ltmp379                ;   Call between Ltmp379 and Ltmp378
	.uleb128 Ltmp381-Lfunc_begin6           ;     jumps to Ltmp381
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp397-Lfunc_begin6           ; >> Call Site 12 <<
	.uleb128 Ltmp398-Ltmp397                ;   Call between Ltmp397 and Ltmp398
	.uleb128 Ltmp399-Lfunc_begin6           ;     jumps to Ltmp399
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp398-Lfunc_begin6           ; >> Call Site 13 <<
	.uleb128 Lfunc_end6-Ltmp398             ;   Call between Ltmp398 and Lfunc_end6
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end6:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN5ModelD1Ev                  ; -- Begin function _ZN5ModelD1Ev
	.weak_def_can_be_hidden	__ZN5ModelD1Ev
	.p2align	2
__ZN5ModelD1Ev:                         ; @_ZN5ModelD1Ev
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	ldr	x20, [x0]
	cbz	x20, LBB8_7
; %bb.1:
	ldr	x21, [x19, #8]
	mov	x0, x20
	cmp	x21, x20
	b.ne	LBB8_3
	b	LBB8_6
LBB8_2:                                 ;   in Loop: Header=BB8_3 Depth=1
	cmp	x21, x20
	b.eq	LBB8_5
LBB8_3:                                 ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #-8]!
	str	xzr, [x21]
	cbz	x0, LBB8_2
; %bb.4:                                ;   in Loop: Header=BB8_3 Depth=1
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
	b	LBB8_2
LBB8_5:
	ldr	x0, [x19]
LBB8_6:
	str	x20, [x19, #8]
	bl	__ZdlPv
LBB8_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
	.globl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
	.p2align	2
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	ldr	x20, [x0]
	cbz	x20, LBB9_8
; %bb.1:
	ldr	x8, [x19, #8]
	mov	x0, x20
	cmp	x8, x20
	b.eq	LBB9_7
; %bb.2:
	mov	x21, x8
	b	LBB9_4
LBB9_3:                                 ;   in Loop: Header=BB9_4 Depth=1
	mov	x8, x21
	cmp	x21, x20
	b.eq	LBB9_6
LBB9_4:                                 ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB9_3
; %bb.5:                                ;   in Loop: Header=BB9_4 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB9_3
LBB9_6:
	ldr	x0, [x19]
LBB9_7:
	str	x20, [x19, #8]
	bl	__ZdlPv
LBB9_8:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev ; -- Begin function _ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev
	.globl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev
	.p2align	2
__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev: ; @_ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x0
	ldr	x20, [x0]
	cbz	x20, LBB10_14
; %bb.1:
	ldr	x22, [x19, #8]
	mov	x0, x20
	cmp	x22, x20
	b.eq	LBB10_13
; %bb.2:
	mov	x21, x22
	b	LBB10_6
LBB10_3:                                ;   in Loop: Header=BB10_6 Depth=1
	ldr	x0, [x21]
LBB10_4:                                ;   in Loop: Header=BB10_6 Depth=1
	stur	x23, [x22, #-16]
	bl	__ZdlPv
LBB10_5:                                ;   in Loop: Header=BB10_6 Depth=1
	mov	x22, x21
	cmp	x21, x20
	b.eq	LBB10_12
LBB10_6:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB10_10 Depth 2
	ldr	x23, [x21, #-24]!
	cbz	x23, LBB10_5
; %bb.7:                                ;   in Loop: Header=BB10_6 Depth=1
	ldur	x8, [x22, #-16]
	mov	x0, x23
	cmp	x8, x23
	b.eq	LBB10_4
; %bb.8:                                ;   in Loop: Header=BB10_6 Depth=1
	mov	x24, x8
	b	LBB10_10
LBB10_9:                                ;   in Loop: Header=BB10_10 Depth=2
	mov	x8, x24
	cmp	x24, x23
	b.eq	LBB10_3
LBB10_10:                               ;   Parent Loop BB10_6 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x24, #-24]!
	cbz	x0, LBB10_9
; %bb.11:                               ;   in Loop: Header=BB10_10 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB10_9
LBB10_12:
	ldr	x0, [x19]
LBB10_13:
	str	x20, [x19, #8]
	bl	__ZdlPv
LBB10_14:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__14pairINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEES6_ED1Ev ; -- Begin function _ZNSt3__14pairINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEES6_ED1Ev
	.weak_def_can_be_hidden	__ZNSt3__14pairINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEES6_ED1Ev
	.p2align	2
__ZNSt3__14pairINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEES6_ED1Ev: ; @_ZNSt3__14pairINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEES6_ED1Ev
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	ldr	x20, [x0, #24]
	cbz	x20, LBB11_8
; %bb.1:
	ldr	x8, [x19, #32]
	mov	x0, x20
	cmp	x8, x20
	b.eq	LBB11_7
; %bb.2:
	mov	x21, x8
	b	LBB11_4
LBB11_3:                                ;   in Loop: Header=BB11_4 Depth=1
	mov	x8, x21
	cmp	x21, x20
	b.eq	LBB11_6
LBB11_4:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB11_3
; %bb.5:                                ;   in Loop: Header=BB11_4 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB11_3
LBB11_6:
	ldr	x0, [x19, #24]
LBB11_7:
	str	x20, [x19, #32]
	bl	__ZdlPv
LBB11_8:
	ldr	x20, [x19]
	cbz	x20, LBB11_16
; %bb.9:
	ldr	x8, [x19, #8]
	mov	x0, x20
	cmp	x8, x20
	b.eq	LBB11_15
; %bb.10:
	mov	x21, x8
	b	LBB11_12
LBB11_11:                               ;   in Loop: Header=BB11_12 Depth=1
	mov	x8, x21
	cmp	x21, x20
	b.eq	LBB11_14
LBB11_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB11_11
; %bb.13:                               ;   in Loop: Header=BB11_12 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB11_11
LBB11_14:
	ldr	x0, [x19]
LBB11_15:
	str	x20, [x19, #8]
	bl	__ZdlPv
LBB11_16:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	___clang_call_terminate ; -- Begin function __clang_call_terminate
	.globl	___clang_call_terminate
	.weak_def_can_be_hidden	___clang_call_terminate
	.p2align	2
___clang_call_terminate:                ; @__clang_call_terminate
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	bl	___cxa_begin_catch
	bl	__ZSt9terminatev
                                        ; -- End function
	.private_extern	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh116:
	adrp	x0, l_.str.13@PAGE
Lloh117:
	add	x0, x0, l_.str.13@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh116, Lloh117
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__120__throw_length_errorB8ue170006EPKc ; -- Begin function _ZNSt3__120__throw_length_errorB8ue170006EPKc
	.globl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.weak_def_can_be_hidden	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.p2align	2
__ZNSt3__120__throw_length_errorB8ue170006EPKc: ; @_ZNSt3__120__throw_length_errorB8ue170006EPKc
Lfunc_begin7:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception7
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x20, x0
	mov	w0, #16
	bl	___cxa_allocate_exception
	mov	x19, x0
Ltmp403:
	mov	x1, x20
	bl	__ZNSt12length_errorC1B8ue170006EPKc
Ltmp404:
; %bb.1:
Lloh118:
	adrp	x1, __ZTISt12length_error@GOTPAGE
Lloh119:
	ldr	x1, [x1, __ZTISt12length_error@GOTPAGEOFF]
Lloh120:
	adrp	x2, __ZNSt12length_errorD1Ev@GOTPAGE
Lloh121:
	ldr	x2, [x2, __ZNSt12length_errorD1Ev@GOTPAGEOFF]
	mov	x0, x19
	bl	___cxa_throw
LBB14_2:
Ltmp405:
	mov	x20, x0
	mov	x0, x19
	bl	___cxa_free_exception
	mov	x0, x20
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh120, Lloh121
	.loh AdrpLdrGot	Lloh118, Lloh119
Lfunc_end7:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table14:
Lexception7:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end7-Lcst_begin7
Lcst_begin7:
	.uleb128 Lfunc_begin7-Lfunc_begin7      ; >> Call Site 1 <<
	.uleb128 Ltmp403-Lfunc_begin7           ;   Call between Lfunc_begin7 and Ltmp403
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp403-Lfunc_begin7           ; >> Call Site 2 <<
	.uleb128 Ltmp404-Ltmp403                ;   Call between Ltmp403 and Ltmp404
	.uleb128 Ltmp405-Lfunc_begin7           ;     jumps to Ltmp405
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp404-Lfunc_begin7           ; >> Call Site 3 <<
	.uleb128 Lfunc_end7-Ltmp404             ;   Call between Ltmp404 and Lfunc_end7
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end7:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt12length_errorC1B8ue170006EPKc ; -- Begin function _ZNSt12length_errorC1B8ue170006EPKc
	.globl	__ZNSt12length_errorC1B8ue170006EPKc
	.weak_def_can_be_hidden	__ZNSt12length_errorC1B8ue170006EPKc
	.p2align	2
__ZNSt12length_errorC1B8ue170006EPKc:   ; @_ZNSt12length_errorC1B8ue170006EPKc
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	bl	__ZNSt11logic_errorC2EPKc
Lloh122:
	adrp	x8, __ZTVSt12length_error@GOTPAGE
Lloh123:
	ldr	x8, [x8, __ZTVSt12length_error@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldp	x29, x30, [sp], #16             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh122, Lloh123
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZSt28__throw_bad_array_new_lengthB8ue170006v ; -- Begin function _ZSt28__throw_bad_array_new_lengthB8ue170006v
	.globl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.weak_def_can_be_hidden	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.p2align	2
__ZSt28__throw_bad_array_new_lengthB8ue170006v: ; @_ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	mov	w0, #8
	bl	___cxa_allocate_exception
	bl	__ZNSt20bad_array_new_lengthC1Ev
Lloh124:
	adrp	x1, __ZTISt20bad_array_new_length@GOTPAGE
Lloh125:
	ldr	x1, [x1, __ZTISt20bad_array_new_length@GOTPAGEOFF]
Lloh126:
	adrp	x2, __ZNSt20bad_array_new_lengthD1Ev@GOTPAGE
Lloh127:
	ldr	x2, [x2, __ZNSt20bad_array_new_lengthD1Ev@GOTPAGEOFF]
	bl	___cxa_throw
	.loh AdrpLdrGot	Lloh126, Lloh127
	.loh AdrpLdrGot	Lloh124, Lloh125
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEC1ERKNS_12basic_stringIcS2_NS_9allocatorIcEEEEj ; -- Begin function _ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEC1ERKNS_12basic_stringIcS2_NS_9allocatorIcEEEEj
	.globl	__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEC1ERKNS_12basic_stringIcS2_NS_9allocatorIcEEEEj
	.weak_def_can_be_hidden	__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEC1ERKNS_12basic_stringIcS2_NS_9allocatorIcEEEEj
	.p2align	2
__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEC1ERKNS_12basic_stringIcS2_NS_9allocatorIcEEEEj: ; @_ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEC1ERKNS_12basic_stringIcS2_NS_9allocatorIcEEEEj
Lfunc_begin8:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception8
; %bb.0:
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x22, x2
	mov	x21, x1
	mov	x19, x0
Lloh128:
	adrp	x26, __ZTVNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh129:
	ldr	x26, [x26, __ZTVNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	add	x25, x26, #64
	str	x25, [x0, #424]
	add	x20, x0, #16
Lloh130:
	adrp	x24, __ZTTNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh131:
	ldr	x24, [x24, __ZTTNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	ldp	x8, x9, [x24, #8]
	str	x8, [x0]
	ldur	x8, [x8, #-24]
	str	x9, [x0, x8]
	str	xzr, [x0, #8]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x23, x0, x8
Ltmp406:
	mov	x0, x23
	mov	x1, x20
	bl	__ZNSt3__18ios_base4initEPv
Ltmp407:
; %bb.1:
	str	xzr, [x23, #136]
	mov	w8, #-1
	str	w8, [x23, #144]
	add	x8, x26, #24
	str	x8, [x19]
	str	x25, [x19, #424]
Ltmp409:
	mov	x0, x20
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEEC1Ev
Ltmp410:
; %bb.2:
	orr	w2, w22, #0x8
	ldrsb	w8, [x21, #23]
	ldr	x9, [x21]
	cmp	w8, #0
	csel	x1, x9, x21, lt
Ltmp412:
	mov	x0, x20
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEE4openEPKcj
Ltmp413:
; %bb.3:
	cbnz	x0, LBB17_5
; %bb.4:
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
	ldr	w8, [x0, #32]
	orr	w1, w8, #0x4
Ltmp414:
	bl	__ZNSt3__18ios_base5clearEj
Ltmp415:
LBB17_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	ret
LBB17_6:
Ltmp411:
	mov	x21, x0
	b	LBB17_9
LBB17_7:
Ltmp408:
	mov	x21, x0
	b	LBB17_10
LBB17_8:
Ltmp416:
	mov	x21, x0
	mov	x0, x20
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
LBB17_9:
	add	x1, x24, #8
	mov	x0, x19
	bl	__ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
LBB17_10:
	add	x0, x19, #424
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	mov	x0, x21
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh130, Lloh131
	.loh AdrpLdrGot	Lloh128, Lloh129
Lfunc_end8:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table17:
Lexception8:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end8-Lcst_begin8
Lcst_begin8:
	.uleb128 Ltmp406-Lfunc_begin8           ; >> Call Site 1 <<
	.uleb128 Ltmp407-Ltmp406                ;   Call between Ltmp406 and Ltmp407
	.uleb128 Ltmp408-Lfunc_begin8           ;     jumps to Ltmp408
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp409-Lfunc_begin8           ; >> Call Site 2 <<
	.uleb128 Ltmp410-Ltmp409                ;   Call between Ltmp409 and Ltmp410
	.uleb128 Ltmp411-Lfunc_begin8           ;     jumps to Ltmp411
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp412-Lfunc_begin8           ; >> Call Site 3 <<
	.uleb128 Ltmp415-Ltmp412                ;   Call between Ltmp412 and Ltmp415
	.uleb128 Ltmp416-Lfunc_begin8           ;     jumps to Ltmp416
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp415-Lfunc_begin8           ; >> Call Site 4 <<
	.uleb128 Lfunc_end8-Ltmp415             ;   Call between Ltmp415 and Lfunc_end8
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end8:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ue170006ERKNS_12basic_stringIcS2_S4_EEj ; -- Begin function _ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ue170006ERKNS_12basic_stringIcS2_S4_EEj
	.globl	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ue170006ERKNS_12basic_stringIcS2_S4_EEj
	.weak_def_can_be_hidden	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ue170006ERKNS_12basic_stringIcS2_S4_EEj
	.p2align	2
__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ue170006ERKNS_12basic_stringIcS2_S4_EEj: ; @_ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEC1B8ue170006ERKNS_12basic_stringIcS2_S4_EEj
Lfunc_begin9:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception9
; %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x23, x2
	str	x1, [sp, #8]                    ; 8-byte Folded Spill
	mov	x20, x0
Lloh132:
	adrp	x27, __ZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGE
Lloh133:
	ldr	x27, [x27, __ZTVNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGEOFF]
	add	x26, x27, #104
	mov	x19, x0
	str	x26, [x19, #128]!
	add	x28, x27, #64
	mov	x22, x0
	str	x28, [x22, #16]!
	add	x21, x0, #24
Lloh134:
	adrp	x25, __ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGE
Lloh135:
	ldr	x25, [x25, __ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGEOFF]
	ldp	x8, x9, [x25, #16]
	str	x8, [x0]
	ldur	x8, [x8, #-24]
	str	x9, [x0, x8]
	str	xzr, [x0, #8]
	ldr	x8, [x0]
	ldur	x8, [x8, #-24]
	add	x24, x0, x8
Ltmp417:
	mov	x0, x24
	mov	x1, x21
	bl	__ZNSt3__18ios_base4initEPv
Ltmp418:
; %bb.1:
	str	xzr, [x24, #136]
	mov	w8, #-1
	str	w8, [x24, #144]
	ldp	x8, x9, [x25, #32]
	str	x8, [x20, #16]
	ldur	x8, [x8, #-24]
	str	x9, [x22, x8]
	ldr	x8, [x25, #8]
	str	x8, [x20]
	ldr	x9, [x25, #48]
	ldur	x8, [x8, #-24]
	str	x9, [x20, x8]
	add	x8, x27, #24
	str	x8, [x20]
	str	x26, [x20, #128]
	str	x28, [x20, #16]
Ltmp420:
	mov	x0, x21
	bl	__ZNSt3__115basic_streambufIcNS_11char_traitsIcEEEC2Ev
Ltmp421:
; %bb.2:
Lloh136:
	adrp	x8, __ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGE
Lloh137:
	ldr	x8, [x8, __ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGEOFF]
	movi.2d	v0, #0000000000000000
	mov	x24, x20
	str	q0, [x24, #88]!
	add	x8, x8, #16
	stur	x8, [x24, #-64]
	str	q0, [x24, #16]
	str	w23, [x24, #32]
Ltmp423:
	mov	x0, x21
	ldr	x1, [sp, #8]                    ; 8-byte Folded Reload
	bl	__ZNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEE3strERKNS_12basic_stringIcS2_S4_EE
Ltmp424:
; %bb.3:
	mov	x0, x20
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB18_4:
Ltmp425:
	mov	x22, x0
	ldrsb	w8, [x20, #111]
	tbz	w8, #31, LBB18_6
; %bb.5:
	ldr	x0, [x24]
	bl	__ZdlPv
LBB18_6:
	mov	x0, x21
	bl	__ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev
	b	LBB18_8
LBB18_7:
Ltmp422:
	mov	x22, x0
LBB18_8:
	add	x1, x25, #8
	mov	x0, x20
	bl	__ZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev
	b	LBB18_10
LBB18_9:
Ltmp419:
	mov	x22, x0
LBB18_10:
	mov	x0, x19
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	mov	x0, x22
	bl	__Unwind_Resume
	.loh AdrpLdrGot	Lloh134, Lloh135
	.loh AdrpLdrGot	Lloh132, Lloh133
	.loh AdrpLdrGot	Lloh136, Lloh137
Lfunc_end9:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table18:
Lexception9:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end9-Lcst_begin9
Lcst_begin9:
	.uleb128 Ltmp417-Lfunc_begin9           ; >> Call Site 1 <<
	.uleb128 Ltmp418-Ltmp417                ;   Call between Ltmp417 and Ltmp418
	.uleb128 Ltmp419-Lfunc_begin9           ;     jumps to Ltmp419
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp420-Lfunc_begin9           ; >> Call Site 2 <<
	.uleb128 Ltmp421-Ltmp420                ;   Call between Ltmp420 and Ltmp421
	.uleb128 Ltmp422-Lfunc_begin9           ;     jumps to Ltmp422
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp423-Lfunc_begin9           ; >> Call Site 3 <<
	.uleb128 Ltmp424-Ltmp423                ;   Call between Ltmp423 and Ltmp424
	.uleb128 Ltmp425-Lfunc_begin9           ;     jumps to Ltmp425
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp424-Lfunc_begin9           ; >> Call Site 4 <<
	.uleb128 Lfunc_end9-Ltmp424             ;   Call between Ltmp424 and Lfunc_end9
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end9:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_ ; -- Begin function _ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
	.globl	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
	.weak_def_can_be_hidden	__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
	.p2align	2
__ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_: ; @_ZNSt3__17getlineB8ue170006IcNS_11char_traitsIcEENS_9allocatorIcEEEERNS_13basic_istreamIT_T0_EES9_RNS_12basic_stringIS6_S7_T1_EES6_
Lfunc_begin10:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception10
; %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	add	x0, sp, #8
	mov	x1, x19
	mov	w2, #1
	bl	__ZNSt3__113basic_istreamIcNS_11char_traitsIcEEE6sentryC1ERS3_b
	ldrb	w8, [sp, #8]
	cbz	w8, LBB19_17
; %bb.1:
	ldrsb	w8, [x21, #23]
	tbnz	w8, #31, LBB19_3
; %bb.2:
	strb	wzr, [x21]
	strb	wzr, [x21, #23]
	b	LBB19_4
LBB19_3:
	ldr	x8, [x21]
	strb	wzr, [x8]
	str	xzr, [x21, #8]
LBB19_4:
	mov	x22, #0
	mov	x23, #-17
	movk	x23, #32767, lsl #48
LBB19_5:                                ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
	add	x8, x19, x8
	ldr	x0, [x8, #40]
	ldp	x8, x9, [x0, #24]
	cmp	x8, x9
	b.eq	LBB19_7
; %bb.6:                                ;   in Loop: Header=BB19_5 Depth=1
	add	x9, x8, #1
	str	x9, [x0, #24]
	ldrb	w8, [x8]
	b	LBB19_9
LBB19_7:                                ;   in Loop: Header=BB19_5 Depth=1
	ldr	x8, [x0]
	ldr	x8, [x8, #80]
Ltmp426:
	blr	x8
Ltmp427:
; %bb.8:                                ;   in Loop: Header=BB19_5 Depth=1
	mov	x8, x0
	cmn	w0, #1
	b.eq	LBB19_15
LBB19_9:                                ;   in Loop: Header=BB19_5 Depth=1
	and	w9, w8, #0xff
	cmp	w9, w20, uxtb
	b.eq	LBB19_14
; %bb.10:                               ;   in Loop: Header=BB19_5 Depth=1
Ltmp429:
	sxtb	w1, w8
	mov	x0, x21
	bl	__ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE9push_backEc
Ltmp430:
; %bb.11:                               ;   in Loop: Header=BB19_5 Depth=1
	ldrsb	w8, [x21, #23]
	add	x22, x22, #1
	tbz	w8, #31, LBB19_5
; %bb.12:                               ;   in Loop: Header=BB19_5 Depth=1
	ldr	x8, [x21, #8]
	cmp	x8, x23
	b.ne	LBB19_5
; %bb.13:
	mov	w8, #4
	b	LBB19_16
LBB19_14:
	mov	w8, #0
	b	LBB19_16
LBB19_15:
	cmp	x22, #0
	mov	w8, #2
	mov	w9, #6
	csel	w8, w9, w8, eq
LBB19_16:
	ldr	x9, [x19]
	ldur	x9, [x9, #-24]
	add	x0, x19, x9
	ldr	w9, [x0, #32]
	orr	w1, w9, w8
	bl	__ZNSt3__18ios_base5clearEj
LBB19_17:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
LBB19_18:
Ltmp428:
	b	LBB19_20
LBB19_19:
Ltmp431:
LBB19_20:
	bl	___cxa_begin_catch
	ldr	x8, [x19]
	ldur	x9, [x8, #-24]
	add	x9, x19, x9
	ldr	w10, [x9, #32]
	orr	w10, w10, #0x1
	str	w10, [x9, #32]
	ldur	x8, [x8, #-24]
	add	x8, x19, x8
	ldrb	w8, [x8, #36]
	tbnz	w8, #0, LBB19_22
; %bb.21:
	bl	___cxa_end_catch
	mov	w8, #1
	b	LBB19_16
LBB19_22:
Ltmp432:
	bl	___cxa_rethrow
Ltmp433:
; %bb.23:
	brk	#0x1
LBB19_24:
Ltmp434:
	mov	x19, x0
Ltmp435:
	bl	___cxa_end_catch
Ltmp436:
; %bb.25:
	mov	x0, x19
	bl	__Unwind_Resume
LBB19_26:
Ltmp437:
	bl	___clang_call_terminate
Lfunc_end10:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table19:
Lexception10:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase2-Lttbaseref2
Lttbaseref2:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end10-Lcst_begin10
Lcst_begin10:
	.uleb128 Lfunc_begin10-Lfunc_begin10    ; >> Call Site 1 <<
	.uleb128 Ltmp426-Lfunc_begin10          ;   Call between Lfunc_begin10 and Ltmp426
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp426-Lfunc_begin10          ; >> Call Site 2 <<
	.uleb128 Ltmp427-Ltmp426                ;   Call between Ltmp426 and Ltmp427
	.uleb128 Ltmp428-Lfunc_begin10          ;     jumps to Ltmp428
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp429-Lfunc_begin10          ; >> Call Site 3 <<
	.uleb128 Ltmp430-Ltmp429                ;   Call between Ltmp429 and Ltmp430
	.uleb128 Ltmp431-Lfunc_begin10          ;     jumps to Ltmp431
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp430-Lfunc_begin10          ; >> Call Site 4 <<
	.uleb128 Ltmp432-Ltmp430                ;   Call between Ltmp430 and Ltmp432
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp432-Lfunc_begin10          ; >> Call Site 5 <<
	.uleb128 Ltmp433-Ltmp432                ;   Call between Ltmp432 and Ltmp433
	.uleb128 Ltmp434-Lfunc_begin10          ;     jumps to Ltmp434
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp435-Lfunc_begin10          ; >> Call Site 6 <<
	.uleb128 Ltmp436-Ltmp435                ;   Call between Ltmp435 and Ltmp436
	.uleb128 Ltmp437-Lfunc_begin10          ;     jumps to Ltmp437
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp436-Lfunc_begin10          ; >> Call Site 7 <<
	.uleb128 Lfunc_end10-Ltmp436            ;   Call between Ltmp436 and Lfunc_end10
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end10:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase2:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev ; -- Begin function _ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev
	.weak_def_can_be_hidden	__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev
	.p2align	2
__ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev: ; @_ZNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEED1Ev
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
Lloh138:
	adrp	x21, __ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGE
Lloh139:
	ldr	x21, [x21, __ZTTNSt3__118basic_stringstreamIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGEOFF]
	ldr	x8, [x21]
	str	x8, [x0]
	ldur	x8, [x8, #-24]
	ldp	x9, x10, [x21, #64]
	str	x9, [x0, x8]
Lloh140:
	adrp	x8, __ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGE
Lloh141:
	ldr	x8, [x8, __ZTVNSt3__115basic_stringbufIcNS_11char_traitsIcEENS_9allocatorIcEEEE@GOTPAGEOFF]
	add	x8, x8, #16
	mov	x20, x0
	str	x8, [x20, #24]!
	stur	x10, [x20, #-8]
	ldrsb	w8, [x20, #87]
	tbz	w8, #31, LBB20_2
; %bb.1:
	ldr	x0, [x19, #88]
	bl	__ZdlPv
LBB20_2:
	mov	x0, x20
	bl	__ZNSt3__115basic_streambufIcNS_11char_traitsIcEEED2Ev
	add	x1, x21, #8
	mov	x0, x19
	bl	__ZNSt3__114basic_iostreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x19, #128
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh140, Lloh141
	.loh AdrpLdrGot	Lloh138, Lloh139
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEED1Ev ; -- Begin function _ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEED1Ev
	.weak_def_can_be_hidden	__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEED1Ev
	.p2align	2
__ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEED1Ev: ; @_ZNSt3__114basic_ifstreamIcNS_11char_traitsIcEEED1Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh142:
	adrp	x20, __ZTTNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE@GOTPAGE
Lloh143:
	ldr	x20, [x20, __ZTTNSt3__114basic_ifstreamIcNS_11char_traitsIcEEEE@GOTPAGEOFF]
	ldr	x8, [x20]
	str	x8, [x0]
	ldr	x9, [x20, #24]
	ldur	x8, [x8, #-24]
	str	x9, [x0, x8]
	add	x0, x0, #16
	bl	__ZNSt3__113basic_filebufIcNS_11char_traitsIcEEED1Ev
	add	x1, x20, #8
	mov	x0, x19
	bl	__ZNSt3__113basic_istreamIcNS_11char_traitsIcEEED2Ev
	add	x0, x19, #424
	bl	__ZNSt3__19basic_iosIcNS_11char_traitsIcEEED2Ev
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh142, Lloh143
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_ ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_
	.p2align	2
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIRKS3_EEvOT_
Lfunc_begin11:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception11
; %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x0
	mov	x8, #-6148914691236517206
	movk	x8, #2730, lsl #48
	ldp	x24, x19, [x0]
	sub	x26, x19, x24
	asr	x9, x26, #3
	mov	x10, #-6148914691236517206
	movk	x10, #43691
	mul	x21, x9, x10
	add	x9, x21, #1
	cmp	x9, x8
	b.hi	LBB22_21
; %bb.1:
	mov	x22, x1
	add	x11, x20, #16
	ldr	x12, [x11]
	sub	x12, x12, x24
	asr	x12, x12, #3
	mul	x10, x12, x10
	lsl	x12, x10, #1
	cmp	x12, x9
	csel	x9, x12, x9, hi
	mov	x12, #6148914691236517205
	movk	x12, #1365, lsl #48
	cmp	x10, x12
	csel	x23, x9, x8, lo
	str	x11, [sp, #40]
	cbz	x23, LBB22_4
; %bb.2:
	cmp	x23, x8
	b.hi	LBB22_22
; %bb.3:
	add	x8, x23, x23, lsl #1
	lsl	x0, x8, #3
	bl	__Znwm
	b	LBB22_5
LBB22_4:
	mov	x0, #0
LBB22_5:
	mov	w8, #24
	madd	x21, x21, x8, x0
	stp	x0, x21, [sp, #8]
	madd	x25, x23, x8, x0
	stp	x21, x25, [sp, #24]
	stp	xzr, xzr, [x21, #8]
	str	xzr, [x21]
	ldp	x23, x8, [x22]
	subs	x22, x8, x23
	b.eq	LBB22_9
; %bb.6:
	add	x26, x0, x26
	tbnz	x22, #63, LBB22_23
; %bb.7:
Ltmp438:
	mov	x0, x22
	bl	__Znwm
Ltmp439:
; %bb.8:
	asr	x8, x22, #3
	str	x0, [x21]
	add	x27, x0, x8, lsl #3
	stp	x0, x27, [x26, #8]
	mov	x1, x23
	mov	x2, x22
	bl	_memcpy
	str	x27, [x26, #8]
LBB22_9:
	add	x8, x21, #24
	str	x8, [sp, #24]
	cmp	x19, x24
	b.eq	LBB22_14
LBB22_10:                               ; =>This Inner Loop Header: Depth=1
	mov	x8, x21
	stp	xzr, xzr, [x21, #-16]
	ldr	x9, [x19, #-24]!
	str	x9, [x21, #-24]!
	ldr	x9, [x19, #8]
	stur	x9, [x8, #-16]
	ldr	x9, [x19, #16]
	stur	x9, [x8, #-8]
	stp	xzr, xzr, [x19]
	str	xzr, [x19, #16]
	cmp	x19, x24
	b.ne	LBB22_10
; %bb.11:
	ldp	x22, x19, [x20]
	ldp	x8, x25, [sp, #24]
	stp	x21, x8, [x20]
	str	x25, [x20, #16]
	cmp	x19, x22
	b.ne	LBB22_15
LBB22_12:
	cbz	x19, LBB22_20
LBB22_13:
	mov	x0, x19
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	b	__ZdlPv
LBB22_14:
	mov	x22, x19
	stp	x21, x8, [x20]
	str	x25, [x20, #16]
	cmp	x19, x19
	b.eq	LBB22_12
LBB22_15:
	mov	x20, x19
	b	LBB22_17
LBB22_16:                               ;   in Loop: Header=BB22_17 Depth=1
	mov	x19, x20
	cmp	x20, x22
	b.eq	LBB22_19
LBB22_17:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-24]!
	cbz	x0, LBB22_16
; %bb.18:                               ;   in Loop: Header=BB22_17 Depth=1
	stur	x0, [x19, #-16]
	bl	__ZdlPv
	b	LBB22_16
LBB22_19:
	mov	x19, x22
	cbnz	x22, LBB22_13
LBB22_20:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	ret
LBB22_21:
	mov	x0, x20
	bl	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
LBB22_22:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
LBB22_23:
Ltmp440:
	mov	x0, x21
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp441:
; %bb.24:
	brk	#0x1
LBB22_25:
Ltmp442:
	mov	x19, x0
	ldr	x0, [x21]
	cbz	x0, LBB22_27
; %bb.26:
	str	x0, [x26, #8]
	bl	__ZdlPv
LBB22_27:
	add	x0, sp, #8
	bl	__ZNSt3__114__split_bufferINS_6vectorIdNS_9allocatorIdEEEERNS2_IS4_EEED1Ev
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end11:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table22:
Lexception11:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end11-Lcst_begin11
Lcst_begin11:
	.uleb128 Lfunc_begin11-Lfunc_begin11    ; >> Call Site 1 <<
	.uleb128 Ltmp438-Lfunc_begin11          ;   Call between Lfunc_begin11 and Ltmp438
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp438-Lfunc_begin11          ; >> Call Site 2 <<
	.uleb128 Ltmp439-Ltmp438                ;   Call between Ltmp438 and Ltmp439
	.uleb128 Ltmp442-Lfunc_begin11          ;     jumps to Ltmp442
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp439-Lfunc_begin11          ; >> Call Site 3 <<
	.uleb128 Ltmp440-Ltmp439                ;   Call between Ltmp439 and Ltmp440
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp440-Lfunc_begin11          ; >> Call Site 4 <<
	.uleb128 Ltmp441-Ltmp440                ;   Call between Ltmp440 and Ltmp441
	.uleb128 Ltmp442-Lfunc_begin11          ;     jumps to Ltmp442
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp441-Lfunc_begin11          ; >> Call Site 5 <<
	.uleb128 Lfunc_end11-Ltmp441            ;   Call between Ltmp441 and Lfunc_end11
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end11:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__114__split_bufferINS_6vectorIdNS_9allocatorIdEEEERNS2_IS4_EEED1Ev ; -- Begin function _ZNSt3__114__split_bufferINS_6vectorIdNS_9allocatorIdEEEERNS2_IS4_EEED1Ev
	.globl	__ZNSt3__114__split_bufferINS_6vectorIdNS_9allocatorIdEEEERNS2_IS4_EEED1Ev
	.weak_def_can_be_hidden	__ZNSt3__114__split_bufferINS_6vectorIdNS_9allocatorIdEEEERNS2_IS4_EEED1Ev
	.p2align	2
__ZNSt3__114__split_bufferINS_6vectorIdNS_9allocatorIdEEEERNS2_IS4_EEED1Ev: ; @_ZNSt3__114__split_bufferINS_6vectorIdNS_9allocatorIdEEEERNS2_IS4_EEED1Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
	ldp	x20, x8, [x0, #8]
	cmp	x8, x20
	b.ne	LBB23_2
	b	LBB23_4
LBB23_1:                                ;   in Loop: Header=BB23_2 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	ldr	x8, [x19, #16]
	cmp	x8, x20
	b.eq	LBB23_4
LBB23_2:                                ; =>This Inner Loop Header: Depth=1
	mov	x9, x8
	ldr	x0, [x9, #-24]!
	str	x9, [x19, #16]
	cbnz	x0, LBB23_1
; %bb.3:                                ;   in Loop: Header=BB23_2 Depth=1
	mov	x8, x9
	cmp	x9, x20
	b.ne	LBB23_2
LBB23_4:
	ldr	x0, [x19]
	cbz	x0, LBB23_6
; %bb.5:
	bl	__ZdlPv
LBB23_6:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh144:
	adrp	x0, l_.str.13@PAGE
Lloh145:
	add	x0, x0, l_.str.13@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh144, Lloh145
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIS3_EEvOT_ ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIS3_EEvOT_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIS3_EEvOT_
	.p2align	2
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIS3_EEvOT_: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE21__push_back_slow_pathIS3_EEvOT_
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x0
	mov	x8, #-6148914691236517206
	movk	x8, #2730, lsl #48
	ldp	x9, x10, [x0]
	sub	x22, x10, x9
	asr	x10, x22, #3
	mov	x11, #-6148914691236517206
	movk	x11, #43691
	mul	x23, x10, x11
	add	x10, x23, #1
	cmp	x10, x8
	b.hi	LBB25_14
; %bb.1:
	ldr	x12, [x19, #16]
	sub	x9, x12, x9
	asr	x9, x9, #3
	mul	x9, x9, x11
	lsl	x11, x9, #1
	cmp	x11, x10
	csel	x10, x11, x10, hi
	mov	x11, #6148914691236517205
	movk	x11, #1365, lsl #48
	cmp	x9, x11
	csel	x9, x10, x8, lo
	cmp	x9, x8
	b.hi	LBB25_15
; %bb.2:
	mov	x20, x1
	add	x8, x9, x9, lsl #1
	lsl	x21, x8, #3
	mov	x0, x21
	bl	__Znwm
	mov	w8, #24
	madd	x8, x23, x8, x0
	stp	xzr, xzr, [x8, #8]
	add	x9, x0, x21
	add	x10, x0, x22
	ldp	x11, x12, [x20]
	str	x11, [x8]
	ldr	x11, [x20, #16]
	stp	x12, x11, [x10, #8]
	stp	xzr, xzr, [x20, #8]
	str	xzr, [x20]
	add	x10, x8, #24
	ldp	x11, x0, [x19]
	cmp	x0, x11
	b.eq	LBB25_12
LBB25_3:                                ; =>This Inner Loop Header: Depth=1
	ldr	x12, [x0, #-24]!
	str	x12, [x8, #-24]!
	ldr	x12, [x0, #8]
	str	x12, [x8, #8]
	ldr	x12, [x0, #16]
	str	x12, [x8, #16]
	stp	xzr, xzr, [x0]
	str	xzr, [x0, #16]
	cmp	x0, x11
	b.ne	LBB25_3
; %bb.4:
	ldp	x20, x0, [x19]
	stp	x8, x10, [x19]
	str	x9, [x19, #16]
	cmp	x0, x20
	b.eq	LBB25_10
; %bb.5:
	mov	x19, x0
	b	LBB25_7
LBB25_6:                                ;   in Loop: Header=BB25_7 Depth=1
	mov	x0, x19
	cmp	x19, x20
	b.eq	LBB25_9
LBB25_7:                                ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x19, #-24]!
	cbz	x8, LBB25_6
; %bb.8:                                ;   in Loop: Header=BB25_7 Depth=1
	stur	x8, [x0, #-16]
	mov	x0, x8
	bl	__ZdlPv
	b	LBB25_6
LBB25_9:
	mov	x0, x20
LBB25_10:
	cbz	x0, LBB25_13
LBB25_11:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	b	__ZdlPv
LBB25_12:
	stp	x8, x10, [x19]
	str	x9, [x19, #16]
	cbnz	x0, LBB25_11
LBB25_13:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB25_14:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
LBB25_15:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_ ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
	.globl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
	.p2align	2
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
Lfunc_begin12:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception12
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x0
	mov	x20, x0
	str	xzr, [x20, #16]!
	stp	xzr, xzr, [x0]
	ldp	x21, x22, [x1]
	subs	x0, x22, x21
	b.eq	LBB26_5
; %bb.1:
	asr	x8, x0, #3
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	mul	x24, x8, x9
	mov	x8, #-6148914691236517206
	movk	x8, #43691
	movk	x8, #2730, lsl #48
	cmp	x24, x8
	b.hs	LBB26_6
; %bb.2:
Ltmp443:
	bl	__Znwm
Ltmp444:
; %bb.3:
	mov	x23, x0
	stp	x0, x0, [x19]
	mov	w8, #24
	madd	x8, x24, x8, x0
	str	x8, [x19, #16]
Ltmp445:
	mov	x0, x20
	mov	x1, x21
	mov	x2, x22
	mov	x3, x23
	bl	__ZNSt3__135__uninitialized_allocator_copy_implB8ue170006INS_9allocatorINS_6vectorIdNS1_IdEEEEEEPS4_S6_S6_EET2_RT_T0_T1_S7_
Ltmp446:
; %bb.4:
	str	x0, [x19, #8]
LBB26_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB26_6:
Ltmp448:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
Ltmp449:
; %bb.7:
	brk	#0x1
LBB26_8:
Ltmp447:
	mov	x20, x0
	str	x23, [x19, #8]
	b	LBB26_10
LBB26_9:
Ltmp450:
	mov	x20, x0
LBB26_10:
	ldr	x1, [x19]
	cbz	x1, LBB26_12
; %bb.11:
	add	x0, x19, #8
	mov	x2, x19
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_.cold.1
LBB26_12:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end12:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table26:
Lexception12:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end12-Lcst_begin12
Lcst_begin12:
	.uleb128 Ltmp443-Lfunc_begin12          ; >> Call Site 1 <<
	.uleb128 Ltmp444-Ltmp443                ;   Call between Ltmp443 and Ltmp444
	.uleb128 Ltmp450-Lfunc_begin12          ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp445-Lfunc_begin12          ; >> Call Site 2 <<
	.uleb128 Ltmp446-Ltmp445                ;   Call between Ltmp445 and Ltmp446
	.uleb128 Ltmp447-Lfunc_begin12          ;     jumps to Ltmp447
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp448-Lfunc_begin12          ; >> Call Site 3 <<
	.uleb128 Ltmp449-Ltmp448                ;   Call between Ltmp448 and Ltmp449
	.uleb128 Ltmp450-Lfunc_begin12          ;     jumps to Ltmp450
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp449-Lfunc_begin12          ; >> Call Site 4 <<
	.uleb128 Lfunc_end12-Ltmp449            ;   Call between Ltmp449 and Lfunc_end12
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end12:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEE16__destroy_vectorEED1B8ue170006Ev ; -- Begin function _ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEE16__destroy_vectorEED1B8ue170006Ev
	.globl	__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEE16__destroy_vectorEED1B8ue170006Ev
	.weak_def_can_be_hidden	__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEE16__destroy_vectorEED1B8ue170006Ev
	.p2align	2
__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEE16__destroy_vectorEED1B8ue170006Ev: ; @_ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEE16__destroy_vectorEED1B8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	ldrb	w8, [x0, #8]
	cbz	w8, LBB27_2
LBB27_1:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB27_2:
	ldr	x20, [x19]
	ldr	x21, [x20]
	cbz	x21, LBB27_1
; %bb.3:
	ldr	x8, [x20, #8]
	mov	x0, x21
	cmp	x8, x21
	b.eq	LBB27_9
; %bb.4:
	mov	x22, x8
	b	LBB27_6
LBB27_5:                                ;   in Loop: Header=BB27_6 Depth=1
	mov	x8, x22
	cmp	x22, x21
	b.eq	LBB27_8
LBB27_6:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, #-24]!
	cbz	x0, LBB27_5
; %bb.7:                                ;   in Loop: Header=BB27_6 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB27_5
LBB27_8:
	ldr	x8, [x19]
	ldr	x0, [x8]
LBB27_9:
	str	x21, [x20, #8]
	bl	__ZdlPv
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__135__uninitialized_allocator_copy_implB8ue170006INS_9allocatorINS_6vectorIdNS1_IdEEEEEEPS4_S6_S6_EET2_RT_T0_T1_S7_ ; -- Begin function _ZNSt3__135__uninitialized_allocator_copy_implB8ue170006INS_9allocatorINS_6vectorIdNS1_IdEEEEEEPS4_S6_S6_EET2_RT_T0_T1_S7_
	.globl	__ZNSt3__135__uninitialized_allocator_copy_implB8ue170006INS_9allocatorINS_6vectorIdNS1_IdEEEEEEPS4_S6_S6_EET2_RT_T0_T1_S7_
	.weak_def_can_be_hidden	__ZNSt3__135__uninitialized_allocator_copy_implB8ue170006INS_9allocatorINS_6vectorIdNS1_IdEEEEEEPS4_S6_S6_EET2_RT_T0_T1_S7_
	.p2align	2
__ZNSt3__135__uninitialized_allocator_copy_implB8ue170006INS_9allocatorINS_6vectorIdNS1_IdEEEEEEPS4_S6_S6_EET2_RT_T0_T1_S7_: ; @_ZNSt3__135__uninitialized_allocator_copy_implB8ue170006INS_9allocatorINS_6vectorIdNS1_IdEEEEEEPS4_S6_S6_EET2_RT_T0_T1_S7_
Lfunc_begin13:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception13
; %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x3
	stp	x3, x3, [sp, #32]
	add	x8, sp, #32
	stp	x0, x8, [sp]
	add	x8, sp, #40
	str	x8, [sp, #16]
	strb	wzr, [sp, #24]
	cmp	x1, x2
	b.eq	LBB28_7
; %bb.1:
	mov	x20, x2
	mov	x21, x1
	b	LBB28_4
LBB28_2:                                ;   in Loop: Header=BB28_4 Depth=1
	asr	x8, x23, #3
	stp	x0, x0, [x19]
	add	x24, x0, x8, lsl #3
	str	x24, [x19, #16]
	mov	x1, x22
	mov	x2, x23
	bl	_memcpy
	str	x24, [x19, #8]
LBB28_3:                                ;   in Loop: Header=BB28_4 Depth=1
	add	x19, x19, #24
	str	x19, [sp, #40]
	add	x21, x21, #24
	cmp	x21, x20
	b.eq	LBB28_7
LBB28_4:                                ; =>This Inner Loop Header: Depth=1
	stp	xzr, xzr, [x19, #8]
	str	xzr, [x19]
	ldp	x22, x8, [x21]
	subs	x23, x8, x22
	b.eq	LBB28_3
; %bb.5:                                ;   in Loop: Header=BB28_4 Depth=1
	tbnz	x23, #63, LBB28_8
; %bb.6:                                ;   in Loop: Header=BB28_4 Depth=1
Ltmp451:
	mov	x0, x23
	bl	__Znwm
Ltmp452:
	b	LBB28_2
LBB28_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB28_8:
Ltmp454:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp455:
; %bb.9:
	brk	#0x1
LBB28_10:
Ltmp453:
	mov	x20, x0
	b	LBB28_13
LBB28_11:
Ltmp456:
	mov	x20, x0
	ldr	x0, [x19]
	cbz	x0, LBB28_13
; %bb.12:
	str	x0, [x19, #8]
	bl	__ZdlPv
LBB28_13:
	mov	x0, sp
	bl	__ZNSt3__128__exception_guard_exceptionsINS_29_AllocatorDestroyRangeReverseINS_9allocatorINS_6vectorIdNS2_IdEEEEEEPS5_EEED1B8ue170006Ev
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end13:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table28:
Lexception13:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end13-Lcst_begin13
Lcst_begin13:
	.uleb128 Lfunc_begin13-Lfunc_begin13    ; >> Call Site 1 <<
	.uleb128 Ltmp451-Lfunc_begin13          ;   Call between Lfunc_begin13 and Ltmp451
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp451-Lfunc_begin13          ; >> Call Site 2 <<
	.uleb128 Ltmp452-Ltmp451                ;   Call between Ltmp451 and Ltmp452
	.uleb128 Ltmp453-Lfunc_begin13          ;     jumps to Ltmp453
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp454-Lfunc_begin13          ; >> Call Site 3 <<
	.uleb128 Ltmp455-Ltmp454                ;   Call between Ltmp454 and Ltmp455
	.uleb128 Ltmp456-Lfunc_begin13          ;     jumps to Ltmp456
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp455-Lfunc_begin13          ; >> Call Site 4 <<
	.uleb128 Lfunc_end13-Ltmp455            ;   Call between Ltmp455 and Lfunc_end13
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end13:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__128__exception_guard_exceptionsINS_29_AllocatorDestroyRangeReverseINS_9allocatorINS_6vectorIdNS2_IdEEEEEEPS5_EEED1B8ue170006Ev ; -- Begin function _ZNSt3__128__exception_guard_exceptionsINS_29_AllocatorDestroyRangeReverseINS_9allocatorINS_6vectorIdNS2_IdEEEEEEPS5_EEED1B8ue170006Ev
	.globl	__ZNSt3__128__exception_guard_exceptionsINS_29_AllocatorDestroyRangeReverseINS_9allocatorINS_6vectorIdNS2_IdEEEEEEPS5_EEED1B8ue170006Ev
	.weak_def_can_be_hidden	__ZNSt3__128__exception_guard_exceptionsINS_29_AllocatorDestroyRangeReverseINS_9allocatorINS_6vectorIdNS2_IdEEEEEEPS5_EEED1B8ue170006Ev
	.p2align	2
__ZNSt3__128__exception_guard_exceptionsINS_29_AllocatorDestroyRangeReverseINS_9allocatorINS_6vectorIdNS2_IdEEEEEEPS5_EEED1B8ue170006Ev: ; @_ZNSt3__128__exception_guard_exceptionsINS_29_AllocatorDestroyRangeReverseINS_9allocatorINS_6vectorIdNS2_IdEEEEEEPS5_EEED1B8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	ldrb	w8, [x0, #24]
	cbz	w8, LBB29_2
LBB29_1:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB29_2:
	ldp	x9, x8, [x19, #8]
	ldr	x8, [x8]
	ldr	x20, [x9]
	cmp	x8, x20
	b.eq	LBB29_1
; %bb.3:
	mov	x21, x8
	b	LBB29_5
LBB29_4:                                ;   in Loop: Header=BB29_5 Depth=1
	mov	x8, x21
	cmp	x21, x20
	b.eq	LBB29_1
LBB29_5:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB29_4
; %bb.6:                                ;   in Loop: Header=BB29_5 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB29_4
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_ ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_
	.p2align	2
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_
Lfunc_begin14:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception14
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x0
	mov	x22, x0
	str	xzr, [x22, #16]!
	stp	xzr, xzr, [x0]
	subs	x0, x2, x1
	b.eq	LBB30_5
; %bb.1:
	asr	x8, x0, #3
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	mul	x24, x8, x9
	mov	x8, #-6148914691236517206
	movk	x8, #43691
	movk	x8, #2730, lsl #48
	cmp	x24, x8
	b.hs	LBB30_6
; %bb.2:
Ltmp457:
	mov	x20, x2
	mov	x21, x1
	bl	__Znwm
Ltmp458:
; %bb.3:
	mov	x23, x0
	stp	x0, x0, [x19]
	mov	w8, #24
	madd	x8, x24, x8, x0
	str	x8, [x19, #16]
Ltmp459:
	mov	x0, x22
	mov	x1, x21
	mov	x2, x20
	mov	x3, x23
	bl	__ZNSt3__135__uninitialized_allocator_copy_implB8ue170006INS_9allocatorINS_6vectorIdNS1_IdEEEEEEPS4_S6_S6_EET2_RT_T0_T1_S7_
Ltmp460:
; %bb.4:
	str	x0, [x19, #8]
LBB30_5:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB30_6:
Ltmp462:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
Ltmp463:
; %bb.7:
	brk	#0x1
LBB30_8:
Ltmp461:
	mov	x20, x0
	str	x23, [x19, #8]
	b	LBB30_10
LBB30_9:
Ltmp464:
	mov	x20, x0
LBB30_10:
	ldr	x1, [x19]
	cbz	x1, LBB30_12
; %bb.11:
	add	x0, x19, #8
	mov	x2, x19
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_.cold.1
LBB30_12:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end14:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table30:
Lexception14:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end14-Lcst_begin14
Lcst_begin14:
	.uleb128 Ltmp457-Lfunc_begin14          ; >> Call Site 1 <<
	.uleb128 Ltmp458-Ltmp457                ;   Call between Ltmp457 and Ltmp458
	.uleb128 Ltmp464-Lfunc_begin14          ;     jumps to Ltmp464
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp459-Lfunc_begin14          ; >> Call Site 2 <<
	.uleb128 Ltmp460-Ltmp459                ;   Call between Ltmp459 and Ltmp460
	.uleb128 Ltmp461-Lfunc_begin14          ;     jumps to Ltmp461
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp462-Lfunc_begin14          ; >> Call Site 3 <<
	.uleb128 Ltmp463-Ltmp462                ;   Call between Ltmp462 and Ltmp463
	.uleb128 Ltmp464-Lfunc_begin14          ;     jumps to Ltmp464
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp463-Lfunc_begin14          ; >> Call Site 4 <<
	.uleb128 Lfunc_end14-Ltmp463            ;   Call between Ltmp463 and Lfunc_end14
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end14:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2EmRKS3_ ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2EmRKS3_
	.globl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2EmRKS3_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2EmRKS3_
	.p2align	2
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2EmRKS3_: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2EmRKS3_
Lfunc_begin15:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception15
; %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x19, x0
	stp	xzr, xzr, [x0]
	str	xzr, [x0, #16]
	str	x0, [sp]
	strb	wzr, [sp, #8]
	cbz	x1, LBB31_10
; %bb.1:
	mov	x23, x1
	mov	x8, #-6148914691236517206
	movk	x8, #43691
	movk	x8, #2730, lsl #48
	cmp	x1, x8
	b.hs	LBB31_11
; %bb.2:
	mov	x22, x2
	add	x8, x23, x23, lsl #1
	lsl	x24, x8, #3
Ltmp465:
	mov	x0, x24
	bl	__Znwm
Ltmp466:
; %bb.3:
	mov	x20, x0
	stp	x0, x0, [x19]
	mov	w8, #24
	madd	x25, x23, x8, x0
	str	x25, [x19, #16]
	ldp	x21, x8, [x22]
	subs	x22, x8, x21
	b.eq	LBB31_8
; %bb.4:
	tbnz	x22, #63, LBB31_12
; %bb.5:
	asr	x24, x22, #3
	add	x8, x23, x23, lsl #1
	lsl	x23, x8, #3
LBB31_6:                                ; =>This Inner Loop Header: Depth=1
	stp	xzr, xzr, [x20]
	str	xzr, [x20, #16]
Ltmp467:
	mov	x0, x22
	bl	__Znwm
Ltmp468:
; %bb.7:                                ;   in Loop: Header=BB31_6 Depth=1
	stp	x0, x0, [x20]
	add	x26, x0, x24, lsl #3
	str	x26, [x20, #16]
	mov	x1, x21
	mov	x2, x22
	bl	_memcpy
	str	x26, [x20, #8]
	add	x20, x20, #24
	subs	x23, x23, #24
	b.ne	LBB31_6
	b	LBB31_9
LBB31_8:
	sub	x8, x24, #24
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	umulh	x8, x8, x9
	lsr	x8, x8, #4
	mov	w9, #24
	mov	x10, #24
	madd	x1, x8, x9, x10
	mov	x0, x20
	bl	_bzero
LBB31_9:
	str	x25, [x19, #8]
LBB31_10:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
LBB31_11:
Ltmp473:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
Ltmp474:
	b	LBB31_13
LBB31_12:
	stp	xzr, xzr, [x20]
	str	xzr, [x20, #16]
Ltmp470:
	mov	x0, x20
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp471:
LBB31_13:
	brk	#0x1
LBB31_14:
Ltmp472:
	mov	x21, x0
	ldr	x0, [x20]
	cbz	x0, LBB31_18
; %bb.15:
	str	x0, [x20, #8]
	bl	__ZdlPv
	b	LBB31_18
LBB31_16:
Ltmp475:
	mov	x21, x0
	b	LBB31_19
LBB31_17:
Ltmp469:
	mov	x21, x0
LBB31_18:
	str	x20, [x19, #8]
LBB31_19:
	mov	x0, sp
	bl	__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEE16__destroy_vectorEED1B8ue170006Ev
	mov	x0, x21
	bl	__Unwind_Resume
Lfunc_end15:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table31:
Lexception15:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end15-Lcst_begin15
Lcst_begin15:
	.uleb128 Ltmp465-Lfunc_begin15          ; >> Call Site 1 <<
	.uleb128 Ltmp466-Ltmp465                ;   Call between Ltmp465 and Ltmp466
	.uleb128 Ltmp475-Lfunc_begin15          ;     jumps to Ltmp475
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp467-Lfunc_begin15          ; >> Call Site 2 <<
	.uleb128 Ltmp468-Ltmp467                ;   Call between Ltmp467 and Ltmp468
	.uleb128 Ltmp469-Lfunc_begin15          ;     jumps to Ltmp469
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp468-Lfunc_begin15          ; >> Call Site 3 <<
	.uleb128 Ltmp473-Ltmp468                ;   Call between Ltmp468 and Ltmp473
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp473-Lfunc_begin15          ; >> Call Site 4 <<
	.uleb128 Ltmp474-Ltmp473                ;   Call between Ltmp473 and Ltmp474
	.uleb128 Ltmp475-Lfunc_begin15          ;     jumps to Ltmp475
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp470-Lfunc_begin15          ; >> Call Site 5 <<
	.uleb128 Ltmp471-Ltmp470                ;   Call between Ltmp470 and Ltmp471
	.uleb128 Ltmp472-Lfunc_begin15          ;     jumps to Ltmp472
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp471-Lfunc_begin15          ; >> Call Site 6 <<
	.uleb128 Lfunc_end15-Ltmp471            ;   Call between Ltmp471 and Lfunc_end15
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end15:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE21__push_back_slow_pathIRKS5_EEvOT_ ; -- Begin function _ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE21__push_back_slow_pathIRKS5_EEvOT_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE21__push_back_slow_pathIRKS5_EEvOT_
	.p2align	2
__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE21__push_back_slow_pathIRKS5_EEvOT_: ; @_ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE21__push_back_slow_pathIRKS5_EEvOT_
Lfunc_begin16:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception16
; %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x0
	mov	x8, #-6148914691236517206
	movk	x8, #2730, lsl #48
	ldp	x9, x10, [x0]
	sub	x10, x10, x9
	asr	x10, x10, #3
	mov	x11, #-6148914691236517206
	movk	x11, #43691
	mul	x21, x10, x11
	add	x10, x21, #1
	cmp	x10, x8
	b.hi	LBB32_24
; %bb.1:
	mov	x20, x1
	add	x12, x19, #16
	ldr	x13, [x12]
	sub	x9, x13, x9
	asr	x9, x9, #3
	mul	x9, x9, x11
	lsl	x11, x9, #1
	cmp	x11, x10
	csel	x10, x11, x10, hi
	mov	x11, #6148914691236517205
	movk	x11, #1365, lsl #48
	cmp	x9, x11
	csel	x22, x10, x8, lo
	str	x12, [sp, #40]
	cbz	x22, LBB32_4
; %bb.2:
	cmp	x22, x8
	b.hi	LBB32_25
; %bb.3:
	add	x8, x22, x22, lsl #1
	lsl	x0, x8, #3
	bl	__Znwm
	mov	x8, x0
	b	LBB32_5
LBB32_4:
	mov	x8, #0
LBB32_5:
	mov	w9, #24
	madd	x0, x21, x9, x8
	stp	x8, x0, [sp, #8]
	madd	x22, x22, x9, x8
	stp	x0, x22, [sp, #24]
Ltmp476:
	mov	x1, x20
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
Ltmp477:
; %bb.6:
	add	x8, x0, #24
	str	x8, [sp, #24]
	ldp	x9, x20, [x19]
	cmp	x20, x9
	b.eq	LBB32_11
LBB32_7:                                ; =>This Inner Loop Header: Depth=1
	str	xzr, [x0, #-24]!
	stp	xzr, xzr, [x0, #8]
	ldr	x8, [x20, #-24]!
	str	x8, [x0]
	ldr	x8, [x20, #8]
	str	x8, [x0, #8]
	ldr	x8, [x20, #16]
	str	x8, [x0, #16]
	stp	xzr, xzr, [x20]
	str	xzr, [x20, #16]
	cmp	x20, x9
	b.ne	LBB32_7
; %bb.8:
	ldp	x21, x20, [x19]
	ldp	x8, x22, [sp, #24]
	stp	x0, x8, [x19]
	str	x22, [x19, #16]
	cmp	x20, x21
	b.ne	LBB32_12
LBB32_9:
	cbz	x20, LBB32_23
LBB32_10:
	mov	x0, x20
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	b	__ZdlPv
LBB32_11:
	mov	x21, x20
	stp	x0, x8, [x19]
	str	x22, [x19, #16]
	cmp	x20, x20
	b.eq	LBB32_9
LBB32_12:
	mov	x19, x20
	b	LBB32_16
LBB32_13:                               ;   in Loop: Header=BB32_16 Depth=1
	ldr	x0, [x19]
LBB32_14:                               ;   in Loop: Header=BB32_16 Depth=1
	stur	x22, [x20, #-16]
	bl	__ZdlPv
LBB32_15:                               ;   in Loop: Header=BB32_16 Depth=1
	mov	x20, x19
	cmp	x19, x21
	b.eq	LBB32_22
LBB32_16:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB32_20 Depth 2
	ldr	x22, [x19, #-24]!
	cbz	x22, LBB32_15
; %bb.17:                               ;   in Loop: Header=BB32_16 Depth=1
	ldur	x8, [x20, #-16]
	mov	x0, x22
	cmp	x8, x22
	b.eq	LBB32_14
; %bb.18:                               ;   in Loop: Header=BB32_16 Depth=1
	mov	x23, x8
	b	LBB32_20
LBB32_19:                               ;   in Loop: Header=BB32_20 Depth=2
	mov	x8, x23
	cmp	x23, x22
	b.eq	LBB32_13
LBB32_20:                               ;   Parent Loop BB32_16 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x23, #-24]!
	cbz	x0, LBB32_19
; %bb.21:                               ;   in Loop: Header=BB32_20 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB32_19
LBB32_22:
	mov	x20, x21
	cbnz	x21, LBB32_10
LBB32_23:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB32_24:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev
LBB32_25:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
LBB32_26:
Ltmp478:
	mov	x19, x0
	add	x0, sp, #8
	bl	__ZNSt3__114__split_bufferINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEERNS2_IS6_EEED1Ev
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end16:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table32:
Lexception16:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end16-Lcst_begin16
Lcst_begin16:
	.uleb128 Lfunc_begin16-Lfunc_begin16    ; >> Call Site 1 <<
	.uleb128 Ltmp476-Lfunc_begin16          ;   Call between Lfunc_begin16 and Ltmp476
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp476-Lfunc_begin16          ; >> Call Site 2 <<
	.uleb128 Ltmp477-Ltmp476                ;   Call between Ltmp476 and Ltmp477
	.uleb128 Ltmp478-Lfunc_begin16          ;     jumps to Ltmp478
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp477-Lfunc_begin16          ; >> Call Site 3 <<
	.uleb128 Lfunc_end16-Ltmp477            ;   Call between Ltmp477 and Lfunc_end16
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end16:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__114__split_bufferINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEERNS2_IS6_EEED1Ev ; -- Begin function _ZNSt3__114__split_bufferINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEERNS2_IS6_EEED1Ev
	.globl	__ZNSt3__114__split_bufferINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEERNS2_IS6_EEED1Ev
	.weak_def_can_be_hidden	__ZNSt3__114__split_bufferINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEERNS2_IS6_EEED1Ev
	.p2align	2
__ZNSt3__114__split_bufferINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEERNS2_IS6_EEED1Ev: ; @_ZNSt3__114__split_bufferINS_6vectorINS1_IdNS_9allocatorIdEEEENS2_IS4_EEEERNS2_IS6_EEED1Ev
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x0
	ldp	x20, x21, [x0, #8]
	cmp	x21, x20
	b.eq	LBB33_11
; %bb.1:
	mov	x22, x21
	b	LBB33_5
LBB33_2:                                ;   in Loop: Header=BB33_5 Depth=1
	ldr	x0, [x22]
LBB33_3:                                ;   in Loop: Header=BB33_5 Depth=1
	stur	x23, [x21, #-16]
	bl	__ZdlPv
	ldr	x22, [x19, #16]
LBB33_4:                                ;   in Loop: Header=BB33_5 Depth=1
	mov	x21, x22
	cmp	x22, x20
	b.eq	LBB33_11
LBB33_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB33_9 Depth 2
	ldr	x23, [x22, #-24]!
	str	x22, [x19, #16]
	cbz	x23, LBB33_4
; %bb.6:                                ;   in Loop: Header=BB33_5 Depth=1
	ldur	x8, [x21, #-16]
	mov	x0, x23
	cmp	x8, x23
	b.eq	LBB33_3
; %bb.7:                                ;   in Loop: Header=BB33_5 Depth=1
	mov	x24, x8
	b	LBB33_9
LBB33_8:                                ;   in Loop: Header=BB33_9 Depth=2
	mov	x8, x24
	cmp	x24, x23
	b.eq	LBB33_2
LBB33_9:                                ;   Parent Loop BB33_5 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x24, #-24]!
	cbz	x0, LBB33_8
; %bb.10:                               ;   in Loop: Header=BB33_9 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB33_8
LBB33_11:
	ldr	x0, [x19]
	cbz	x0, LBB33_13
; %bb.12:
	bl	__ZdlPv
LBB33_13:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh146:
	adrp	x0, l_.str.13@PAGE
Lloh147:
	add	x0, x0, l_.str.13@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh146, Lloh147
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_ ; -- Begin function _ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
	.p2align	2
__ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_: ; @_ZNSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE21__push_back_slow_pathIS5_EEvOT_
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
	ldp	x8, x9, [x0]
	sub	x9, x9, x8
	asr	x21, x9, #3
	add	x9, x21, #1
	lsr	x10, x9, #61
	cbnz	x10, LBB35_16
; %bb.1:
	mov	x20, x1
	ldr	x10, [x19, #16]
	mov	x11, #9223372036854775800
	sub	x8, x10, x8
	asr	x10, x8, #2
	cmp	x10, x9
	csel	x9, x10, x9, hi
	cmp	x8, x11
	mov	x8, #2305843009213693951
	csel	x22, x9, x8, lo
	cbz	x22, LBB35_4
; %bb.2:
	lsr	x8, x22, #61
	cbnz	x8, LBB35_17
; %bb.3:
	lsl	x0, x22, #3
	bl	__Znwm
	b	LBB35_5
LBB35_4:
	mov	x0, #0
LBB35_5:
	add	x9, x0, x21, lsl #3
	add	x8, x0, x22, lsl #3
	ldr	x11, [x20]
	str	xzr, [x20]
	mov	x10, x9
	str	x11, [x10], #8
	ldp	x11, x20, [x19]
	cmp	x20, x11
	b.eq	LBB35_14
LBB35_6:                                ; =>This Inner Loop Header: Depth=1
	ldr	x12, [x20, #-8]!
	str	xzr, [x20]
	str	x12, [x9, #-8]!
	cmp	x20, x11
	b.ne	LBB35_6
; %bb.7:
	ldp	x21, x20, [x19]
	stp	x9, x10, [x19]
	str	x8, [x19, #16]
	cmp	x20, x21
	b.ne	LBB35_9
	b	LBB35_12
LBB35_8:                                ;   in Loop: Header=BB35_9 Depth=1
	cmp	x20, x21
	b.eq	LBB35_11
LBB35_9:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x20, #-8]!
	str	xzr, [x20]
	cbz	x0, LBB35_8
; %bb.10:                               ;   in Loop: Header=BB35_9 Depth=1
	ldr	x8, [x0]
	ldr	x8, [x8, #8]
	blr	x8
	b	LBB35_8
LBB35_11:
	mov	x20, x21
LBB35_12:
	cbz	x20, LBB35_15
LBB35_13:
	mov	x0, x20
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	b	__ZdlPv
LBB35_14:
	stp	x9, x10, [x19]
	str	x8, [x19, #16]
	cbnz	x20, LBB35_13
LBB35_15:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB35_16:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE20__throw_length_errorB8ue170006Ev
LBB35_17:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNKSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__16vectorINS_10unique_ptrI5LayerNS_14default_deleteIS2_EEEENS_9allocatorIS5_EEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh148:
	adrp	x0, l_.str.13@PAGE
Lloh149:
	add	x0, x0, l_.str.13@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh148, Lloh149
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh150:
	adrp	x0, l_.str.15@PAGE
Lloh151:
	add	x0, x0, l_.str.15@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh150, Lloh151
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m ; -- Begin function _ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
	.globl	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
	.weak_def_can_be_hidden	__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
	.p2align	2
__ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m: ; @_ZNSt3__124__put_character_sequenceB8ue170006IcNS_11char_traitsIcEEEERNS_13basic_ostreamIT_T0_EES7_PKS4_m
Lfunc_begin17:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception17
; %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x21, x2
	mov	x20, x1
	mov	x19, x0
Ltmp479:
	add	x0, sp, #8
	mov	x1, x19
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryC1ERS3_
Ltmp480:
; %bb.1:
	ldrb	w8, [sp, #8]
	cbz	w8, LBB38_10
; %bb.2:
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
	add	x22, x19, x8
	ldr	x23, [x22, #40]
	ldr	w25, [x22, #8]
	ldr	w24, [x22, #144]
	cmn	w24, #1
	b.ne	LBB38_7
; %bb.3:
Ltmp482:
	add	x8, sp, #24
	mov	x0, x22
	bl	__ZNKSt3__18ios_base6getlocEv
Ltmp483:
; %bb.4:
Ltmp484:
Lloh152:
	adrp	x1, __ZNSt3__15ctypeIcE2idE@GOTPAGE
Lloh153:
	ldr	x1, [x1, __ZNSt3__15ctypeIcE2idE@GOTPAGEOFF]
	add	x0, sp, #24
	bl	__ZNKSt3__16locale9use_facetERNS0_2idE
Ltmp485:
; %bb.5:
	ldr	x8, [x0]
	ldr	x8, [x8, #56]
Ltmp486:
	mov	w1, #32
	blr	x8
Ltmp487:
; %bb.6:
	mov	x24, x0
	add	x0, sp, #24
	bl	__ZNSt3__16localeD1Ev
	str	w24, [x22, #144]
LBB38_7:
	mov	w8, #176
	and	w8, w25, w8
	add	x3, x20, x21
	cmp	w8, #32
	csel	x2, x3, x20, eq
Ltmp489:
	sxtb	w5, w24
	mov	x0, x23
	mov	x1, x20
	mov	x4, x22
	bl	__ZNSt3__116__pad_and_outputB8ue170006IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
Ltmp490:
; %bb.8:
	cbnz	x0, LBB38_10
; %bb.9:
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
	ldr	w8, [x0, #32]
	mov	w9, #5
	orr	w1, w8, w9
Ltmp492:
	bl	__ZNSt3__18ios_base5clearEj
Ltmp493:
LBB38_10:
	add	x0, sp, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev
LBB38_11:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB38_12:
Ltmp494:
	b	LBB38_15
LBB38_13:
Ltmp488:
	mov	x20, x0
	add	x0, sp, #24
	bl	__ZNSt3__16localeD1Ev
	b	LBB38_16
LBB38_14:
Ltmp491:
LBB38_15:
	mov	x20, x0
LBB38_16:
	add	x0, sp, #8
	bl	__ZNSt3__113basic_ostreamIcNS_11char_traitsIcEEE6sentryD1Ev
	b	LBB38_18
LBB38_17:
Ltmp481:
	mov	x20, x0
LBB38_18:
	mov	x0, x20
	bl	___cxa_begin_catch
	ldr	x8, [x19]
	ldur	x8, [x8, #-24]
	add	x0, x19, x8
Ltmp495:
	bl	__ZNSt3__18ios_base33__set_badbit_and_consider_rethrowEv
Ltmp496:
; %bb.19:
	bl	___cxa_end_catch
	b	LBB38_11
LBB38_20:
Ltmp497:
	mov	x19, x0
Ltmp498:
	bl	___cxa_end_catch
Ltmp499:
; %bb.21:
	mov	x0, x19
	bl	__Unwind_Resume
LBB38_22:
Ltmp500:
	bl	___clang_call_terminate
	.loh AdrpLdrGot	Lloh152, Lloh153
Lfunc_end17:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table38:
Lexception17:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	155                             ; @TType Encoding = indirect pcrel sdata4
	.uleb128 Lttbase3-Lttbaseref3
Lttbaseref3:
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end17-Lcst_begin17
Lcst_begin17:
	.uleb128 Ltmp479-Lfunc_begin17          ; >> Call Site 1 <<
	.uleb128 Ltmp480-Ltmp479                ;   Call between Ltmp479 and Ltmp480
	.uleb128 Ltmp481-Lfunc_begin17          ;     jumps to Ltmp481
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp482-Lfunc_begin17          ; >> Call Site 2 <<
	.uleb128 Ltmp483-Ltmp482                ;   Call between Ltmp482 and Ltmp483
	.uleb128 Ltmp491-Lfunc_begin17          ;     jumps to Ltmp491
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp484-Lfunc_begin17          ; >> Call Site 3 <<
	.uleb128 Ltmp487-Ltmp484                ;   Call between Ltmp484 and Ltmp487
	.uleb128 Ltmp488-Lfunc_begin17          ;     jumps to Ltmp488
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp489-Lfunc_begin17          ; >> Call Site 4 <<
	.uleb128 Ltmp490-Ltmp489                ;   Call between Ltmp489 and Ltmp490
	.uleb128 Ltmp491-Lfunc_begin17          ;     jumps to Ltmp491
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp492-Lfunc_begin17          ; >> Call Site 5 <<
	.uleb128 Ltmp493-Ltmp492                ;   Call between Ltmp492 and Ltmp493
	.uleb128 Ltmp494-Lfunc_begin17          ;     jumps to Ltmp494
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp493-Lfunc_begin17          ; >> Call Site 6 <<
	.uleb128 Ltmp495-Ltmp493                ;   Call between Ltmp493 and Ltmp495
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp495-Lfunc_begin17          ; >> Call Site 7 <<
	.uleb128 Ltmp496-Ltmp495                ;   Call between Ltmp495 and Ltmp496
	.uleb128 Ltmp497-Lfunc_begin17          ;     jumps to Ltmp497
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp496-Lfunc_begin17          ; >> Call Site 8 <<
	.uleb128 Ltmp498-Ltmp496                ;   Call between Ltmp496 and Ltmp498
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp498-Lfunc_begin17          ; >> Call Site 9 <<
	.uleb128 Ltmp499-Ltmp498                ;   Call between Ltmp498 and Ltmp499
	.uleb128 Ltmp500-Lfunc_begin17          ;     jumps to Ltmp500
	.byte	1                               ;   On action: 1
	.uleb128 Ltmp499-Lfunc_begin17          ; >> Call Site 10 <<
	.uleb128 Lfunc_end17-Ltmp499            ;   Call between Ltmp499 and Lfunc_end17
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end17:
	.byte	1                               ; >> Action Record 1 <<
                                        ;   Catch TypeInfo 1
	.byte	0                               ;   No further actions
	.p2align	2, 0x0
                                        ; >> Catch TypeInfos <<
	.long	0                               ; TypeInfo 1
Lttbase3:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__116__pad_and_outputB8ue170006IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_ ; -- Begin function _ZNSt3__116__pad_and_outputB8ue170006IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
	.globl	__ZNSt3__116__pad_and_outputB8ue170006IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
	.weak_def_can_be_hidden	__ZNSt3__116__pad_and_outputB8ue170006IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
	.p2align	2
__ZNSt3__116__pad_and_outputB8ue170006IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_: ; @_ZNSt3__116__pad_and_outputB8ue170006IcNS_11char_traitsIcEEEENS_19ostreambuf_iteratorIT_T0_EES6_PKS4_S8_S8_RNS_8ios_baseES4_
Lfunc_begin18:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception18
; %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x19, x0
	cbz	x0, LBB39_16
; %bb.1:
	mov	x24, x5
	mov	x20, x4
	mov	x22, x3
	mov	x21, x2
	ldr	x8, [x4, #24]
	sub	x9, x3, x1
	subs	x8, x8, x9
	csel	x23, x8, xzr, gt
	sub	x25, x2, x1
	cmp	x25, #1
	b.lt	LBB39_3
; %bb.2:
	ldr	x8, [x19]
	ldr	x8, [x8, #96]
	mov	x0, x19
	mov	x2, x25
	blr	x8
	cmp	x0, x25
	b.ne	LBB39_15
LBB39_3:
	cmp	x23, #1
	b.lt	LBB39_12
; %bb.4:
	mov	x8, #9223372036854775792
	cmp	x23, x8
	b.hs	LBB39_17
; %bb.5:
	cmp	x23, #23
	b.hs	LBB39_7
; %bb.6:
	strb	w23, [sp, #31]
	add	x25, sp, #8
	b	LBB39_8
LBB39_7:
	orr	x8, x23, #0xf
	add	x26, x8, #1
	mov	x0, x26
	bl	__Znwm
	mov	x25, x0
	orr	x8, x26, #0x8000000000000000
	stp	x23, x8, [sp, #16]
	str	x0, [sp, #8]
LBB39_8:
	mov	x0, x25
	mov	x1, x24
	mov	x2, x23
	bl	_memset
	strb	wzr, [x25, x23]
	ldrsb	w8, [sp, #31]
	ldr	x9, [sp, #8]
	cmp	w8, #0
	add	x8, sp, #8
	csel	x1, x9, x8, lt
	ldr	x8, [x19]
	ldr	x8, [x8, #96]
Ltmp501:
	mov	x0, x19
	mov	x2, x23
	blr	x8
Ltmp502:
; %bb.9:
	mov	x24, x0
	ldrsb	w8, [sp, #31]
	tbnz	w8, #31, LBB39_11
; %bb.10:
	cmp	x24, x23
	b.ne	LBB39_15
	b	LBB39_12
LBB39_11:
	ldr	x0, [sp, #8]
	bl	__ZdlPv
	cmp	x24, x23
	b.ne	LBB39_15
LBB39_12:
	sub	x22, x22, x21
	cmp	x22, #1
	b.lt	LBB39_14
; %bb.13:
	ldr	x8, [x19]
	ldr	x8, [x8, #96]
	mov	x0, x19
	mov	x1, x21
	mov	x2, x22
	blr	x8
	cmp	x0, x22
	b.ne	LBB39_15
LBB39_14:
	str	xzr, [x20, #24]
	b	LBB39_16
LBB39_15:
	mov	x19, #0
LBB39_16:
	mov	x0, x19
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB39_17:
	add	x0, sp, #8
	bl	__ZNKSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE20__throw_length_errorB8ue170006Ev
LBB39_18:
Ltmp503:
	mov	x19, x0
	ldrsb	w8, [sp, #31]
	tbz	w8, #31, LBB39_20
; %bb.19:
	ldr	x0, [sp, #8]
	bl	__ZdlPv
LBB39_20:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end18:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table39:
Lexception18:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end18-Lcst_begin18
Lcst_begin18:
	.uleb128 Lfunc_begin18-Lfunc_begin18    ; >> Call Site 1 <<
	.uleb128 Ltmp501-Lfunc_begin18          ;   Call between Lfunc_begin18 and Ltmp501
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp501-Lfunc_begin18          ; >> Call Site 2 <<
	.uleb128 Ltmp502-Ltmp501                ;   Call between Ltmp501 and Ltmp502
	.uleb128 Ltmp503-Lfunc_begin18          ;     jumps to Ltmp503
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp502-Lfunc_begin18          ; >> Call Site 3 <<
	.uleb128 Lfunc_end18-Ltmp502            ;   Call between Ltmp502 and Lfunc_end18
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end18:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN6Conv2D18initialize_filtersEv ; -- Begin function _ZN6Conv2D18initialize_filtersEv
	.weak_def_can_be_hidden	__ZN6Conv2D18initialize_filtersEv
	.p2align	2
__ZN6Conv2D18initialize_filtersEv:      ; @_ZN6Conv2D18initialize_filtersEv
Lfunc_begin19:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception19
; %bb.0:
	stp	d9, d8, [sp, #-112]!            ; 16-byte Folded Spill
	.cfi_def_cfa_offset 112
	stp	x28, x27, [sp, #16]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	sub	sp, sp, #2624
	mov	x22, x0
	mov	w8, #12
	strb	w8, [sp, #127]
	mov	w8, #25710
	movk	w8, #28015, lsl #16
	str	w8, [sp, #112]
Lloh154:
	adrp	x8, l_.str.16@PAGE
Lloh155:
	add	x8, x8, l_.str.16@PAGEOFF
Lloh156:
	ldr	x8, [x8]
	str	x8, [sp, #104]
	strb	wzr, [sp, #116]
Ltmp504:
	sub	x0, x29, #112
	add	x1, sp, #104
	bl	__ZNSt3__113random_deviceC1ERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE
Ltmp505:
; %bb.1:
	ldrsb	w8, [sp, #127]
	tbz	w8, #31, LBB40_3
; %bb.2:
	ldr	x0, [sp, #104]
	bl	__ZdlPv
LBB40_3:
Ltmp507:
	sub	x0, x29, #112
	bl	__ZNSt3__113random_deviceclEv
Ltmp508:
; %bb.4:
	str	w0, [sp, #104]
	mov	w8, #1
	mov	w9, #35173
	movk	w9, #27655, lsl #16
	add	x10, sp, #104
LBB40_5:                                ; =>This Inner Loop Header: Depth=1
	eor	w11, w0, w0, lsr #30
	madd	w0, w11, w9, w8
	str	w0, [x10, x8, lsl #2]
	add	x8, x8, #1
	cmp	x8, #624
	b.ne	LBB40_5
; %bb.6:
	ldp	x19, x20, [x22, #24]
	add	x0, x22, #64
	ldr	x21, [x22, #40]
Ltmp510:
	str	x0, [sp, #88]                   ; 8-byte Folded Spill
	mov	x1, x21
	bl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE6resizeEm
Ltmp511:
; %bb.7:
	ldr	x8, [x22, #40]
	cbz	x8, LBB40_83
; %bb.8:
	mov	x23, #0
	mov	x27, #0
	mul	x8, x20, x19
	madd	x8, x8, x20, x21
	ucvtf	d0, x8
	fmov	d1, #6.00000000
	fdiv	d0, d1, d0
	fsqrt	d0, d0
	fneg	d8, d0
	mov	w28, #-272236544
	mov	w19, #22144
	movk	w19, #40236, lsl #16
	mov	w20, #45279
	movk	w20, #39176, lsl #16
	fadd	d9, d0, d0
	mov	x25, #3361
	movk	x25, #8402, lsl #16
	movk	x25, #53773, lsl #32
	movk	x25, #3360, lsl #48
	str	x22, [sp]                       ; 8-byte Folded Spill
	ldr	x8, [x22, #24]
	mov	x21, #-6148914691236517206
	movk	x21, #43691
	mov	w26, #624
	add	x24, sp, #104
	b	LBB40_11
LBB40_9:                                ;   in Loop: Header=BB40_11 Depth=1
	mov	x21, #-6148914691236517206
	movk	x21, #43691
LBB40_10:                               ;   in Loop: Header=BB40_11 Depth=1
	add	x23, x23, #1
	ldr	x9, [sp]                        ; 8-byte Folded Reload
	ldr	x9, [x9, #40]
	cmp	x23, x9
	b.hs	LBB40_82
LBB40_11:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB40_19 Depth 2
                                        ;       Child Loop BB40_23 Depth 3
                                        ;     Child Loop BB40_30 Depth 2
                                        ;       Child Loop BB40_47 Depth 3
                                        ;       Child Loop BB40_37 Depth 3
                                        ;       Child Loop BB40_41 Depth 3
                                        ;       Child Loop BB40_56 Depth 3
                                        ;         Child Loop BB40_76 Depth 4
                                        ;         Child Loop BB40_78 Depth 4
                                        ;         Child Loop BB40_71 Depth 4
	ldr	x9, [sp, #88]                   ; 8-byte Folded Reload
	ldr	x9, [x9]
	mov	w10, #24
	madd	x0, x23, x10, x9
	ldp	x9, x10, [x0]
	mov	x11, x10
	sub	x10, x10, x9
	asr	x10, x10, #3
	mul	x10, x10, x21
	subs	x1, x8, x10
	str	x23, [sp, #72]                  ; 8-byte Folded Spill
	b.ls	LBB40_13
; %bb.12:                               ;   in Loop: Header=BB40_11 Depth=1
Ltmp513:
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE8__appendEm
Ltmp514:
	b	LBB40_26
LBB40_13:                               ;   in Loop: Header=BB40_11 Depth=1
	b.hs	LBB40_26
; %bb.14:                               ;   in Loop: Header=BB40_11 Depth=1
	str	x0, [sp, #56]                   ; 8-byte Folded Spill
	mov	w10, #24
	madd	x21, x8, x10, x9
	cmp	x11, x21
	b.eq	LBB40_25
; %bb.15:                               ;   in Loop: Header=BB40_11 Depth=1
	mov	x9, x11
	mov	x22, x11
	str	x21, [sp, #64]                  ; 8-byte Folded Spill
	b	LBB40_19
LBB40_16:                               ;   in Loop: Header=BB40_19 Depth=2
	ldr	x0, [x22]
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x21, [sp, #64]                  ; 8-byte Folded Reload
LBB40_17:                               ;   in Loop: Header=BB40_19 Depth=2
	stur	x23, [x9, #-16]
	bl	__ZdlPv
LBB40_18:                               ;   in Loop: Header=BB40_19 Depth=2
	mov	x9, x22
	cmp	x22, x21
	b.eq	LBB40_25
LBB40_19:                               ;   Parent Loop BB40_11 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB40_23 Depth 3
	ldr	x23, [x22, #-24]!
	cbz	x23, LBB40_18
; %bb.20:                               ;   in Loop: Header=BB40_19 Depth=2
	ldur	x8, [x9, #-16]
	mov	x0, x23
	cmp	x8, x23
	b.eq	LBB40_17
; %bb.21:                               ;   in Loop: Header=BB40_19 Depth=2
	str	x9, [sp, #80]                   ; 8-byte Folded Spill
	mov	x21, x8
	b	LBB40_23
LBB40_22:                               ;   in Loop: Header=BB40_23 Depth=3
	mov	x8, x21
	cmp	x21, x23
	b.eq	LBB40_16
LBB40_23:                               ;   Parent Loop BB40_11 Depth=1
                                        ;     Parent Loop BB40_19 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB40_22
; %bb.24:                               ;   in Loop: Header=BB40_23 Depth=3
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB40_22
LBB40_25:                               ;   in Loop: Header=BB40_11 Depth=1
	ldr	x8, [sp, #56]                   ; 8-byte Folded Reload
	str	x21, [x8, #8]
	ldr	x23, [sp, #72]                  ; 8-byte Folded Reload
	mov	x21, #-6148914691236517206
	movk	x21, #43691
LBB40_26:                               ;   in Loop: Header=BB40_11 Depth=1
	ldr	x9, [sp]                        ; 8-byte Folded Reload
	ldr	x8, [x9, #24]
	cbz	x8, LBB40_10
; %bb.27:                               ;   in Loop: Header=BB40_11 Depth=1
	mov	x2, #0
	ldr	x21, [x9, #32]
	b	LBB40_30
LBB40_28:                               ;   in Loop: Header=BB40_30 Depth=2
	ldr	x23, [sp, #72]                  ; 8-byte Folded Reload
LBB40_29:                               ;   in Loop: Header=BB40_30 Depth=2
	add	x2, x2, #1
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x8, [x8, #24]
	cmp	x2, x8
	b.hs	LBB40_9
LBB40_30:                               ;   Parent Loop BB40_11 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB40_47 Depth 3
                                        ;       Child Loop BB40_37 Depth 3
                                        ;       Child Loop BB40_41 Depth 3
                                        ;       Child Loop BB40_56 Depth 3
                                        ;         Child Loop BB40_76 Depth 4
                                        ;         Child Loop BB40_78 Depth 4
                                        ;         Child Loop BB40_71 Depth 4
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	ldr	x8, [x8]
	mov	w10, #24
	mul	x9, x23, x10
	ldr	x8, [x8, x9]
	madd	x0, x2, x10, x8
	ldp	x11, x22, [x0]
	sub	x8, x22, x11
	asr	x8, x8, #3
	mov	x10, #-6148914691236517206
	movk	x10, #43691
	mul	x23, x8, x10
	subs	x12, x21, x23
	str	x2, [sp, #56]                   ; 8-byte Folded Spill
	b.ls	LBB40_43
; %bb.31:                               ;   in Loop: Header=BB40_30 Depth=2
	ldr	x8, [x0, #16]
	sub	x9, x8, x22
	asr	x9, x9, #3
	mul	x9, x9, x10
	cmp	x9, x12
	b.hs	LBB40_49
; %bb.32:                               ;   in Loop: Header=BB40_30 Depth=2
	mov	x10, #-6148914691236517206
	movk	x10, #2730, lsl #48
	cmp	x21, x10
	b.hi	LBB40_91
; %bb.33:                               ;   in Loop: Header=BB40_30 Depth=2
	str	x12, [sp, #48]                  ; 8-byte Folded Spill
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	str	x11, [sp, #64]                  ; 8-byte Folded Spill
	sub	x8, x8, x11
	asr	x8, x8, #3
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	mul	x8, x8, x9
	lsl	x9, x8, #1
	cmp	x9, x21
	csel	x9, x9, x21, hi
	mov	x11, #6148914691236517205
	movk	x11, #1365, lsl #48
	cmp	x8, x11
	csel	x21, x9, x10, lo
	cmp	x21, x10
	b.hi	LBB40_92
; %bb.34:                               ;   in Loop: Header=BB40_30 Depth=2
	add	x8, x21, x21, lsl #1
	lsl	x0, x8, #3
Ltmp516:
	bl	__Znwm
Ltmp517:
; %bb.35:                               ;   in Loop: Header=BB40_30 Depth=2
	mov	w10, #24
	madd	x23, x23, x10, x0
	madd	x8, x21, x10, x0
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
	mov	x8, #-24
	ldr	x9, [sp, #48]                   ; 8-byte Folded Reload
	madd	x8, x9, x10, x8
	mov	x9, #-6148914691236517206
	movk	x9, #43691
	umulh	x8, x8, x9
	lsr	x8, x8, #4
	mov	x9, #24
	madd	x21, x8, x10, x9
	mov	x0, x23
	mov	x1, x21
	bl	_bzero
	add	x8, x21, x23
	ldr	x12, [sp, #64]                  ; 8-byte Folded Reload
	cmp	x22, x12
	b.eq	LBB40_51
; %bb.36:                               ;   in Loop: Header=BB40_30 Depth=2
	ldr	x13, [sp, #40]                  ; 8-byte Folded Reload
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	ldr	x11, [sp, #80]                  ; 8-byte Folded Reload
LBB40_37:                               ;   Parent Loop BB40_11 Depth=1
                                        ;     Parent Loop BB40_30 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	mov	x9, x23
	stp	xzr, xzr, [x23, #-16]
	ldr	x10, [x22, #-24]!
	str	x10, [x23, #-24]!
	ldr	x10, [x22, #8]
	stur	x10, [x9, #-16]
	ldr	x10, [x22, #16]
	stur	x10, [x9, #-8]
	stp	xzr, xzr, [x22]
	str	xzr, [x22, #16]
	cmp	x22, x12
	b.ne	LBB40_37
; %bb.38:                               ;   in Loop: Header=BB40_30 Depth=2
	ldp	x22, x9, [x11]
	stp	x23, x8, [x11]
	str	x13, [x11, #16]
	cmp	x9, x22
	b.eq	LBB40_52
; %bb.39:                               ;   in Loop: Header=BB40_30 Depth=2
	mov	x21, x9
	b	LBB40_41
LBB40_40:                               ;   in Loop: Header=BB40_41 Depth=3
	mov	x9, x21
	cmp	x21, x22
	b.eq	LBB40_52
LBB40_41:                               ;   Parent Loop BB40_11 Depth=1
                                        ;     Parent Loop BB40_30 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB40_40
; %bb.42:                               ;   in Loop: Header=BB40_41 Depth=3
	stur	x0, [x9, #-16]
	bl	__ZdlPv
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	b	LBB40_40
LBB40_43:                               ;   in Loop: Header=BB40_30 Depth=2
	b.hs	LBB40_54
; %bb.44:                               ;   in Loop: Header=BB40_30 Depth=2
	str	x0, [sp, #80]                   ; 8-byte Folded Spill
	mov	w8, #24
	madd	x21, x21, x8, x11
	cmp	x22, x21
	b.eq	LBB40_50
; %bb.45:                               ;   in Loop: Header=BB40_30 Depth=2
	mov	x23, x22
	b	LBB40_47
LBB40_46:                               ;   in Loop: Header=BB40_47 Depth=3
	mov	x22, x23
	cmp	x23, x21
	b.eq	LBB40_50
LBB40_47:                               ;   Parent Loop BB40_11 Depth=1
                                        ;     Parent Loop BB40_30 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x0, [x23, #-24]!
	cbz	x0, LBB40_46
; %bb.48:                               ;   in Loop: Header=BB40_47 Depth=3
	stur	x0, [x22, #-16]
	bl	__ZdlPv
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	b	LBB40_46
LBB40_49:                               ;   in Loop: Header=BB40_30 Depth=2
	mov	x8, #-24
	mov	w9, #24
	madd	x8, x12, x9, x8
	umulh	x8, x8, x10
	lsr	x8, x8, #4
	add	x8, x8, x8, lsl #1
	lsl	x21, x8, #3
	add	x1, x21, #24
	mov	x23, x0
	mov	x0, x22
	bl	_bzero
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	add	x8, x21, x22
	add	x8, x8, #24
	str	x8, [x23, #8]
	b	LBB40_54
LBB40_50:                               ;   in Loop: Header=BB40_30 Depth=2
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	str	x21, [x8, #8]
	b	LBB40_54
LBB40_51:                               ;   in Loop: Header=BB40_30 Depth=2
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	stp	x23, x8, [x9]
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	str	x8, [x9, #16]
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
LBB40_52:                               ;   in Loop: Header=BB40_30 Depth=2
	cbz	x22, LBB40_54
; %bb.53:                               ;   in Loop: Header=BB40_30 Depth=2
	mov	x0, x22
	bl	__ZdlPv
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
LBB40_54:                               ;   in Loop: Header=BB40_30 Depth=2
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x21, [x8, #32]
	cbz	x21, LBB40_28
; %bb.55:                               ;   in Loop: Header=BB40_30 Depth=2
	mov	x3, #0
	ldr	x23, [sp, #72]                  ; 8-byte Folded Reload
LBB40_56:                               ;   Parent Loop BB40_11 Depth=1
                                        ;     Parent Loop BB40_30 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB40_76 Depth 4
                                        ;         Child Loop BB40_78 Depth 4
                                        ;         Child Loop BB40_71 Depth 4
	ldr	x8, [sp, #88]                   ; 8-byte Folded Reload
	ldr	x8, [x8]
	mov	w10, #24
	mul	x9, x23, x10
	ldr	x8, [x8, x9]
	mul	x9, x2, x10
	ldr	x8, [x8, x9]
	madd	x0, x3, x10, x8
	ldp	x22, x23, [x0]
	sub	x12, x23, x22
	asr	x11, x12, #3
	subs	x13, x21, x11
	b.ls	LBB40_64
; %bb.57:                               ;   in Loop: Header=BB40_56 Depth=3
	ldr	x8, [x0, #16]
	sub	x9, x8, x23
	cmp	x13, x9, asr #3
	str	x3, [sp, #80]                   ; 8-byte Folded Spill
	str	x0, [sp, #64]                   ; 8-byte Folded Spill
	b.ls	LBB40_66
; %bb.58:                               ;   in Loop: Header=BB40_56 Depth=3
	lsr	x9, x21, #61
	cbnz	x9, LBB40_90
; %bb.59:                               ;   in Loop: Header=BB40_56 Depth=3
	sub	x8, x8, x22
	asr	x9, x8, #2
	cmp	x9, x21
	csel	x9, x9, x21, hi
	mov	x10, #9223372036854775800
	cmp	x8, x10
	mov	x8, #2305843009213693951
	csel	x9, x9, x8, lo
	lsr	x8, x9, #61
	cbnz	x8, LBB40_89
; %bb.60:                               ;   in Loop: Header=BB40_56 Depth=3
	stp	x13, x9, [sp, #32]              ; 16-byte Folded Spill
	str	x12, [sp, #8]                   ; 8-byte Folded Spill
	str	x11, [sp, #48]                  ; 8-byte Folded Spill
	lsl	x0, x9, #3
Ltmp519:
	bl	__Znwm
Ltmp520:
; %bb.61:                               ;   in Loop: Header=BB40_56 Depth=3
	ldr	x8, [sp, #32]                   ; 8-byte Folded Reload
	lsl	x1, x8, #3
	stp	x1, x0, [sp, #24]               ; 16-byte Folded Spill
	ldr	x8, [sp, #48]                   ; 8-byte Folded Reload
	add	x0, x0, x8, lsl #3
	str	x0, [sp, #16]                   ; 8-byte Folded Spill
	bl	_bzero
	cmp	x23, x22
	b.eq	LBB40_73
; %bb.62:                               ;   in Loop: Header=BB40_56 Depth=3
	ldr	x1, [sp, #16]                   ; 8-byte Folded Reload
	sub	x8, x23, #8
	sub	x9, x8, x22
	cmp	x9, #88
	ldr	x3, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x15, [sp, #64]                  ; 8-byte Folded Reload
	ldr	x16, [sp, #40]                  ; 8-byte Folded Reload
	b.hs	LBB40_74
; %bb.63:                               ;   in Loop: Header=BB40_56 Depth=3
	mov	x8, x1
	ldp	x0, x17, [sp, #24]              ; 16-byte Folded Reload
	b	LBB40_78
LBB40_64:                               ;   in Loop: Header=BB40_56 Depth=3
	b.hs	LBB40_68
; %bb.65:                               ;   in Loop: Header=BB40_56 Depth=3
	add	x8, x22, x21, lsl #3
	b	LBB40_67
LBB40_66:                               ;   in Loop: Header=BB40_56 Depth=3
	lsl	x22, x13, #3
	mov	x0, x23
	mov	x1, x22
	bl	_bzero
	ldp	x2, x0, [sp, #56]               ; 16-byte Folded Reload
	ldr	x3, [sp, #80]                   ; 8-byte Folded Reload
	add	x8, x23, x22
LBB40_67:                               ;   in Loop: Header=BB40_56 Depth=3
	ldr	x23, [sp, #72]                  ; 8-byte Folded Reload
	str	x8, [x0, #8]
	b	LBB40_69
LBB40_68:                               ;   in Loop: Header=BB40_56 Depth=3
	ldr	x23, [sp, #72]                  ; 8-byte Folded Reload
LBB40_69:                               ;   in Loop: Header=BB40_56 Depth=3
	mov	x0, #4751297606875873280
	mov	x1, #4318952042648305664
LBB40_70:                               ;   in Loop: Header=BB40_56 Depth=3
	mov	x8, #0
	ldr	x9, [sp, #88]                   ; 8-byte Folded Reload
	ldr	x9, [x9]
	mov	w11, #24
	mul	x10, x23, x11
	ldr	x9, [x9, x10]
	mul	x10, x2, x11
	ldr	x9, [x9, x10]
	mul	x10, x3, x11
	ldr	x9, [x9, x10]
LBB40_71:                               ;   Parent Loop BB40_11 Depth=1
                                        ;     Parent Loop BB40_30 Depth=2
                                        ;       Parent Loop BB40_56 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	add	x10, x27, #1
	lsr	x11, x10, #4
	umulh	x11, x11, x25
	lsr	x11, x11, #1
	lsl	x12, x27, #2
	msub	x10, x11, x26, x10
	ldr	w11, [x24, x12]
	and	w11, w11, #0x80000000
	lsl	x13, x10, #2
	ldr	w14, [x24, x13]
	and	w15, w14, #0x7ffffffe
	add	x16, x27, #397
	lsr	x17, x16, #4
	umulh	x17, x17, x25
	lsr	x17, x17, #1
	orr	w11, w15, w11
	msub	x15, x17, x26, x16
	ldr	w15, [x24, x15, lsl #2]
	sbfx	w14, w14, #0, #1
	and	w14, w14, w20
	eor	w11, w15, w11, lsr #1
	eor	w11, w11, w14
	str	w11, [x24, x12]
	eor	w11, w11, w11, lsr #11
	and	w12, w19, w11, lsl #7
	eor	w11, w12, w11
	add	x12, x10, #1
	lsr	x14, x12, #4
	umulh	x14, x14, x25
	lsr	x14, x14, #1
	msub	x27, x14, x26, x12
	and	w12, w28, w11, lsl #15
	ldr	w14, [x24, x13]
	and	w14, w14, #0x80000000
	ldr	w15, [x24, x27, lsl #2]
	eor	w11, w12, w11
	and	w12, w15, #0x7ffffffe
	add	x10, x10, #397
	lsr	x16, x10, #4
	umulh	x16, x16, x25
	lsr	x16, x16, #1
	orr	w12, w12, w14
	msub	x10, x16, x26, x10
	ldr	w10, [x24, x10, lsl #2]
	eor	w10, w10, w12, lsr #1
	sbfx	w12, w15, #0, #1
	eor	w11, w11, w11, lsr #18
	and	w12, w12, w20
	eor	w10, w10, w12
	eor	w12, w10, w10, lsr #11
	and	w14, w19, w12, lsl #7
	ucvtf	d0, w11
	eor	w11, w14, w12
	and	w12, w28, w11, lsl #15
	eor	w11, w12, w11
	eor	w11, w11, w11, lsr #18
	ucvtf	d1, w11
	fmov	d2, x0
	fmadd	d0, d1, d2, d0
	fmov	d1, x1
	str	w10, [x24, x13]
	fmul	d0, d0, d1
	fmadd	d0, d9, d0, d8
	str	d0, [x9, x8, lsl #3]
	add	x8, x8, #1
	cmp	x21, x8
	b.ne	LBB40_71
LBB40_72:                               ;   in Loop: Header=BB40_56 Depth=3
	add	x3, x3, #1
	cmp	x3, x21
	b.lo	LBB40_56
	b	LBB40_29
LBB40_73:                               ;   in Loop: Header=BB40_56 Depth=3
	ldp	x1, x0, [sp, #16]               ; 16-byte Folded Reload
	mov	x8, x1
	ldr	x3, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x15, [sp, #64]                  ; 8-byte Folded Reload
	ldp	x17, x16, [sp, #32]             ; 16-byte Folded Reload
	b	LBB40_79
LBB40_74:                               ;   in Loop: Header=BB40_56 Depth=3
	ldr	x10, [sp, #8]                   ; 8-byte Folded Reload
	sub	x8, x8, x10
	ldp	x0, x17, [sp, #24]              ; 16-byte Folded Reload
	sub	x8, x8, x17
	add	x10, x8, #8
	mov	x8, x1
	cmp	x10, #64
	b.lo	LBB40_78
; %bb.75:                               ;   in Loop: Header=BB40_56 Depth=3
	lsr	x8, x9, #3
	add	x9, x8, #1
	and	x10, x9, #0x3ffffffffffffff8
	lsl	x8, x10, #3
	sub	x11, x23, x8
	sub	x8, x1, x8
	sub	x12, x23, #32
	ldr	x13, [sp, #48]                  ; 8-byte Folded Reload
	add	x13, x17, x13, lsl #3
	sub	x13, x13, #32
	mov	x14, x10
LBB40_76:                               ;   Parent Loop BB40_11 Depth=1
                                        ;     Parent Loop BB40_30 Depth=2
                                        ;       Parent Loop BB40_56 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldp	q1, q0, [x12]
	ldp	q3, q2, [x12, #-32]
	stp	q1, q0, [x13]
	stp	q3, q2, [x13, #-32]
	sub	x12, x12, #64
	sub	x13, x13, #64
	sub	x14, x14, #8
	cbnz	x14, LBB40_76
; %bb.77:                               ;   in Loop: Header=BB40_56 Depth=3
	mov	x23, x11
	cmp	x9, x10
	b.eq	LBB40_79
LBB40_78:                               ;   Parent Loop BB40_11 Depth=1
                                        ;     Parent Loop BB40_30 Depth=2
                                        ;       Parent Loop BB40_56 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	d0, [x23, #-8]!
	str	d0, [x8, #-8]!
	cmp	x23, x22
	b.ne	LBB40_78
LBB40_79:                               ;   in Loop: Header=BB40_56 Depth=3
	add	x9, x17, x16, lsl #3
	add	x10, x1, x0
	stp	x8, x10, [x15]
	str	x9, [x15, #16]
	cbz	x22, LBB40_81
; %bb.80:                               ;   in Loop: Header=BB40_56 Depth=3
	mov	x0, x22
	bl	__ZdlPv
	ldr	x3, [sp, #80]                   ; 8-byte Folded Reload
	ldr	x8, [sp]                        ; 8-byte Folded Reload
	ldr	x21, [x8, #32]
LBB40_81:                               ;   in Loop: Header=BB40_56 Depth=3
	ldr	x23, [sp, #72]                  ; 8-byte Folded Reload
	mov	x0, #4751297606875873280
	mov	x1, #4318952042648305664
	ldr	x2, [sp, #56]                   ; 8-byte Folded Reload
	cbnz	x21, LBB40_70
	b	LBB40_72
LBB40_82:
	ldr	x22, [sp]                       ; 8-byte Folded Reload
	b	LBB40_84
LBB40_83:
	mov	x9, #0
LBB40_84:
	mov	x0, x22
	ldp	x8, x10, [x0, #88]!
	str	xzr, [sp, #96]
	sub	x10, x10, x8
	asr	x10, x10, #3
	subs	x1, x9, x10
	b.ls	LBB40_86
; %bb.85:
Ltmp532:
	add	x2, sp, #96
	bl	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEmRKd
Ltmp533:
	b	LBB40_88
LBB40_86:
	b.hs	LBB40_88
; %bb.87:
	add	x8, x8, x9, lsl #3
	str	x8, [x22, #96]
LBB40_88:
	sub	x0, x29, #112
	bl	__ZNSt3__113random_deviceD1Ev
	add	sp, sp, #2624
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #16]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp], #112              ; 16-byte Folded Reload
	ret
LBB40_89:
Ltmp522:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
Ltmp523:
	b	LBB40_93
LBB40_90:
Ltmp524:
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp525:
	b	LBB40_93
LBB40_91:
Ltmp529:
	bl	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
Ltmp530:
	b	LBB40_93
LBB40_92:
Ltmp527:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
Ltmp528:
LBB40_93:
	brk	#0x1
LBB40_94:
Ltmp534:
	b	LBB40_105
LBB40_95:
Ltmp512:
	b	LBB40_105
LBB40_96:
Ltmp509:
	b	LBB40_105
LBB40_97:
Ltmp506:
	mov	x19, x0
	ldrsb	w8, [sp, #127]
	tbz	w8, #31, LBB40_99
; %bb.98:
	ldr	x0, [sp, #104]
	bl	__ZdlPv
LBB40_99:
	mov	x0, x19
	bl	__Unwind_Resume
LBB40_100:
Ltmp515:
	b	LBB40_105
LBB40_101:
Ltmp518:
	b	LBB40_105
LBB40_102:
Ltmp531:
	b	LBB40_105
LBB40_103:
Ltmp521:
	b	LBB40_105
LBB40_104:
Ltmp526:
LBB40_105:
	mov	x19, x0
	sub	x0, x29, #112
	bl	__ZNSt3__113random_deviceD1Ev
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAddLdr	Lloh154, Lloh155, Lloh156
Lfunc_end19:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table40:
Lexception19:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end19-Lcst_begin19
Lcst_begin19:
	.uleb128 Ltmp504-Lfunc_begin19          ; >> Call Site 1 <<
	.uleb128 Ltmp505-Ltmp504                ;   Call between Ltmp504 and Ltmp505
	.uleb128 Ltmp506-Lfunc_begin19          ;     jumps to Ltmp506
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp507-Lfunc_begin19          ; >> Call Site 2 <<
	.uleb128 Ltmp508-Ltmp507                ;   Call between Ltmp507 and Ltmp508
	.uleb128 Ltmp509-Lfunc_begin19          ;     jumps to Ltmp509
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp510-Lfunc_begin19          ; >> Call Site 3 <<
	.uleb128 Ltmp511-Ltmp510                ;   Call between Ltmp510 and Ltmp511
	.uleb128 Ltmp512-Lfunc_begin19          ;     jumps to Ltmp512
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp513-Lfunc_begin19          ; >> Call Site 4 <<
	.uleb128 Ltmp514-Ltmp513                ;   Call between Ltmp513 and Ltmp514
	.uleb128 Ltmp515-Lfunc_begin19          ;     jumps to Ltmp515
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp516-Lfunc_begin19          ; >> Call Site 5 <<
	.uleb128 Ltmp517-Ltmp516                ;   Call between Ltmp516 and Ltmp517
	.uleb128 Ltmp518-Lfunc_begin19          ;     jumps to Ltmp518
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp517-Lfunc_begin19          ; >> Call Site 6 <<
	.uleb128 Ltmp519-Ltmp517                ;   Call between Ltmp517 and Ltmp519
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp519-Lfunc_begin19          ; >> Call Site 7 <<
	.uleb128 Ltmp520-Ltmp519                ;   Call between Ltmp519 and Ltmp520
	.uleb128 Ltmp521-Lfunc_begin19          ;     jumps to Ltmp521
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp520-Lfunc_begin19          ; >> Call Site 8 <<
	.uleb128 Ltmp532-Ltmp520                ;   Call between Ltmp520 and Ltmp532
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp532-Lfunc_begin19          ; >> Call Site 9 <<
	.uleb128 Ltmp533-Ltmp532                ;   Call between Ltmp532 and Ltmp533
	.uleb128 Ltmp534-Lfunc_begin19          ;     jumps to Ltmp534
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp522-Lfunc_begin19          ; >> Call Site 10 <<
	.uleb128 Ltmp525-Ltmp522                ;   Call between Ltmp522 and Ltmp525
	.uleb128 Ltmp526-Lfunc_begin19          ;     jumps to Ltmp526
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp529-Lfunc_begin19          ; >> Call Site 11 <<
	.uleb128 Ltmp528-Ltmp529                ;   Call between Ltmp529 and Ltmp528
	.uleb128 Ltmp531-Lfunc_begin19          ;     jumps to Ltmp531
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp528-Lfunc_begin19          ; >> Call Site 12 <<
	.uleb128 Lfunc_end19-Ltmp528            ;   Call between Ltmp528 and Lfunc_end19
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end19:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN6Conv2DD1Ev                 ; -- Begin function _ZN6Conv2DD1Ev
	.weak_def_can_be_hidden	__ZN6Conv2DD1Ev
	.p2align	2
__ZN6Conv2DD1Ev:                        ; @_ZN6Conv2DD1Ev
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh157:
	adrp	x8, __ZTV6Conv2D@GOTPAGE
Lloh158:
	ldr	x8, [x8, __ZTV6Conv2D@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #112]
	cbz	x0, LBB41_2
; %bb.1:
	str	x0, [x19, #120]
	bl	__ZdlPv
LBB41_2:
	ldr	x0, [x19, #88]
	cbz	x0, LBB41_4
; %bb.3:
	str	x0, [x19, #96]
	bl	__ZdlPv
LBB41_4:
	add	x8, x19, #64
	str	x8, [sp, #8]
	add	x0, sp, #8
	bl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.loh AdrpLdrGot	Lloh157, Lloh158
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN6Conv2DD0Ev                 ; -- Begin function _ZN6Conv2DD0Ev
	.weak_def_can_be_hidden	__ZN6Conv2DD0Ev
	.p2align	2
__ZN6Conv2DD0Ev:                        ; @_ZN6Conv2DD0Ev
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #48
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh159:
	adrp	x8, __ZTV6Conv2D@GOTPAGE
Lloh160:
	ldr	x8, [x8, __ZTV6Conv2D@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #112]
	cbz	x0, LBB42_2
; %bb.1:
	str	x0, [x19, #120]
	bl	__ZdlPv
LBB42_2:
	ldr	x0, [x19, #88]
	cbz	x0, LBB42_4
; %bb.3:
	str	x0, [x19, #96]
	bl	__ZdlPv
LBB42_4:
	add	x8, x19, #64
	str	x8, [sp, #8]
	add	x0, sp, #8
	bl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	mov	x0, x19
	bl	__ZdlPv
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #48
	ret
	.loh AdrpLdrGot	Lloh159, Lloh160
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN6Conv2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE ; -- Begin function _ZN6Conv2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.weak_def_can_be_hidden	__ZN6Conv2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.p2align	2
__ZN6Conv2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE: ; @_ZN6Conv2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
Lfunc_begin20:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception20
; %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x1
	mov	x21, x0
	mov	x23, x8
	add	x0, x0, #112
	cmp	x0, x1
	b.eq	LBB43_2
; %bb.1:
	ldp	x1, x2, [x20]
	sub	x8, x2, x1
	asr	x3, x8, #3
	bl	__ZNSt3__16vectorIdNS_9allocatorIdEEE18__assign_with_sizeB8ue170006IPdS5_EEvT_T0_l
LBB43_2:
	ldr	x26, [x21, #40]
	ldp	x8, x25, [x21, #136]
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
	mul	x8, x8, x26
	stp	xzr, xzr, [x23, #8]
	mul	x19, x8, x25
	str	xzr, [x23]
	str	x23, [sp, #24]                  ; 8-byte Folded Spill
	cbz	x19, LBB43_6
; %bb.3:
	lsr	x8, x19, #61
	cbnz	x8, LBB43_80
; %bb.4:
	lsl	x22, x19, #3
Ltmp535:
	mov	x0, x22
	bl	__Znwm
Ltmp536:
; %bb.5:
	str	x0, [x23]
	add	x19, x0, x19, lsl #3
	str	x19, [x23, #16]
	mov	x1, x22
	bl	_bzero
	str	x19, [x23, #8]
LBB43_6:
	cbz	x26, LBB43_79
; %bb.7:
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	cbz	x8, LBB43_79
; %bb.8:
	cbz	x25, LBB43_79
; %bb.9:
	ldr	x9, [x21, #24]
	ldr	x8, [x21, #88]
	cbz	x9, LBB43_33
; %bb.10:
	ldr	x24, [x21, #32]
	cbz	x24, LBB43_45
; %bb.11:
	mov	x11, #0
	ldr	x12, [x21, #48]
	ldr	w10, [x21, #56]
	ldr	x13, [x21, #64]
	stp	x13, x26, [sp, #8]              ; 16-byte Folded Spill
	str	w10, [sp, #36]                  ; 4-byte Folded Spill
	neg	w19, w10
	mov	w16, #24
	movi	d0, #0000000000000000
	b	LBB43_13
LBB43_12:                               ;   in Loop: Header=BB43_13 Depth=1
	add	x11, x11, #1
	ldp	x26, x23, [sp, #16]             ; 16-byte Folded Reload
	cmp	x11, x26
	b.eq	LBB43_79
LBB43_13:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB43_15 Depth 2
                                        ;       Child Loop BB43_17 Depth 3
                                        ;         Child Loop BB43_19 Depth 4
                                        ;           Child Loop BB43_21 Depth 5
                                        ;             Child Loop BB43_29 Depth 6
                                        ;             Child Loop BB43_24 Depth 6
                                        ;             Child Loop BB43_26 Depth 6
	mov	x17, #0
	ldr	x10, [sp, #40]                  ; 8-byte Folded Reload
	mul	x0, x11, x10
	ldr	x1, [x23]
	mul	x10, x11, x16
	ldr	x13, [sp, #8]                   ; 8-byte Folded Reload
	ldr	x2, [x13, x10]
	b	LBB43_15
LBB43_14:                               ;   in Loop: Header=BB43_15 Depth=2
	add	x17, x17, #1
	ldr	x10, [sp, #40]                  ; 8-byte Folded Reload
	cmp	x17, x10
	b.eq	LBB43_12
LBB43_15:                               ;   Parent Loop BB43_13 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB43_17 Depth 3
                                        ;         Child Loop BB43_19 Depth 4
                                        ;           Child Loop BB43_21 Depth 5
                                        ;             Child Loop BB43_29 Depth 6
                                        ;             Child Loop BB43_24 Depth 6
                                        ;             Child Loop BB43_26 Depth 6
	mov	x3, #0
	ldr	w10, [sp, #36]                  ; 4-byte Folded Reload
	neg	w10, w10
	madd	w4, w12, w17, w10
	add	x10, x17, x0
	mul	x5, x10, x25
	mov	x15, x19
	b	LBB43_17
LBB43_16:                               ;   in Loop: Header=BB43_17 Depth=3
	add	x10, x3, x5
	ldr	d2, [x8, x11, lsl #3]
	fadd	d1, d1, d2
	str	d1, [x1, x10, lsl #3]
	add	x3, x3, #1
	add	w15, w15, w12
	cmp	x3, x25
	b.eq	LBB43_14
LBB43_17:                               ;   Parent Loop BB43_13 Depth=1
                                        ;     Parent Loop BB43_15 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB43_19 Depth 4
                                        ;           Child Loop BB43_21 Depth 5
                                        ;             Child Loop BB43_29 Depth 6
                                        ;             Child Loop BB43_24 Depth 6
                                        ;             Child Loop BB43_26 Depth 6
	mov	x7, #0
	ldp	x22, x10, [x20]
	sub	x10, x10, x22
	asr	x26, x10, #3
	movi	d1, #0000000000000000
	b	LBB43_19
LBB43_18:                               ;   in Loop: Header=BB43_19 Depth=4
	add	x7, x7, #1
	cmp	x7, x9
	b.eq	LBB43_16
LBB43_19:                               ;   Parent Loop BB43_13 Depth=1
                                        ;     Parent Loop BB43_15 Depth=2
                                        ;       Parent Loop BB43_17 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB43_21 Depth 5
                                        ;             Child Loop BB43_29 Depth 6
                                        ;             Child Loop BB43_24 Depth 6
                                        ;             Child Loop BB43_26 Depth 6
	mov	x27, #0
	mul	x10, x7, x16
	ldr	x28, [x2, x10]
	sxtw	x30, w7
	b	LBB43_21
LBB43_20:                               ;   in Loop: Header=BB43_21 Depth=5
	add	x27, x27, #1
	cmp	x27, x24
	b.eq	LBB43_18
LBB43_21:                               ;   Parent Loop BB43_13 Depth=1
                                        ;     Parent Loop BB43_15 Depth=2
                                        ;       Parent Loop BB43_17 Depth=3
                                        ;         Parent Loop BB43_19 Depth=4
                                        ; =>        This Loop Header: Depth=5
                                        ;             Child Loop BB43_29 Depth 6
                                        ;             Child Loop BB43_24 Depth 6
                                        ;             Child Loop BB43_26 Depth 6
	mul	x10, x27, x16
	ldr	x14, [x28, x10]
	adds	w10, w4, w27
	b.mi	LBB43_25
; %bb.22:                               ;   in Loop: Header=BB43_21 Depth=5
	ldr	x13, [x21, #8]
	cmp	w10, w13
	b.lt	LBB43_27
; %bb.23:                               ;   in Loop: Header=BB43_21 Depth=5
	mov	x10, x24
LBB43_24:                               ;   Parent Loop BB43_13 Depth=1
                                        ;     Parent Loop BB43_15 Depth=2
                                        ;       Parent Loop BB43_17 Depth=3
                                        ;         Parent Loop BB43_19 Depth=4
                                        ;           Parent Loop BB43_21 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ldr	d2, [x14], #8
	fmadd	d1, d2, d0, d1
	subs	x10, x10, #1
	b.ne	LBB43_24
	b	LBB43_20
LBB43_25:                               ;   in Loop: Header=BB43_21 Depth=5
	mov	x10, x24
LBB43_26:                               ;   Parent Loop BB43_13 Depth=1
                                        ;     Parent Loop BB43_15 Depth=2
                                        ;       Parent Loop BB43_17 Depth=3
                                        ;         Parent Loop BB43_19 Depth=4
                                        ;           Parent Loop BB43_21 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ldr	d2, [x14], #8
	fmadd	d1, d2, d0, d1
	subs	x10, x10, #1
	b.ne	LBB43_26
	b	LBB43_20
LBB43_27:                               ;   in Loop: Header=BB43_21 Depth=5
	mul	x13, x13, x30
	add	x23, x13, w10, uxtw
	mov	x6, x15
	mov	x10, x24
	b	LBB43_29
LBB43_28:                               ;   in Loop: Header=BB43_29 Depth=6
	ldr	d3, [x14], #8
	fmadd	d1, d2, d3, d1
	add	w6, w6, #1
	subs	x10, x10, #1
	b.eq	LBB43_20
LBB43_29:                               ;   Parent Loop BB43_13 Depth=1
                                        ;     Parent Loop BB43_15 Depth=2
                                        ;       Parent Loop BB43_17 Depth=3
                                        ;         Parent Loop BB43_19 Depth=4
                                        ;           Parent Loop BB43_21 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	movi	d2, #0000000000000000
	tbnz	w6, #31, LBB43_28
; %bb.30:                               ;   in Loop: Header=BB43_29 Depth=6
	ldr	x13, [x21, #16]
	cmp	w6, w13
	b.ge	LBB43_28
; %bb.31:                               ;   in Loop: Header=BB43_29 Depth=6
	mul	x13, x13, x23
	add	x13, x13, w6, uxtw
	cmp	x13, x26
	b.hs	LBB43_28
; %bb.32:                               ;   in Loop: Header=BB43_29 Depth=6
	ldr	d2, [x22, x13, lsl #3]
	b	LBB43_28
LBB43_33:
	ldr	x9, [sp, #40]                   ; 8-byte Folded Reload
	mul	x11, x9, x25
	lsl	x9, x11, #3
	lsl	x10, x25, #3
	cmp	x25, #8
	b.hs	LBB43_57
; %bb.34:
	mov	x11, #0
	mov	w12, #24
	movi	d0, #0000000000000000
	b	LBB43_36
LBB43_35:                               ;   in Loop: Header=BB43_36 Depth=1
	add	x11, x11, #1
	add	x12, x12, x9
	cmp	x11, x26
	b.eq	LBB43_79
LBB43_36:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB43_38 Depth 2
	ldr	x13, [x23]
	add	x13, x13, x12
	ldr	x14, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB43_38
LBB43_37:                               ;   in Loop: Header=BB43_38 Depth=2
	add	x13, x13, x10
	subs	x14, x14, #1
	b.eq	LBB43_35
LBB43_38:                               ;   Parent Loop BB43_36 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	stur	d1, [x13, #-24]
	cmp	x25, #1
	b.eq	LBB43_37
; %bb.39:                               ;   in Loop: Header=BB43_38 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	stur	d1, [x13, #-16]
	cmp	x25, #2
	b.eq	LBB43_37
; %bb.40:                               ;   in Loop: Header=BB43_38 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	stur	d1, [x13, #-8]
	cmp	x25, #3
	b.eq	LBB43_37
; %bb.41:                               ;   in Loop: Header=BB43_38 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	str	d1, [x13]
	cmp	x25, #4
	b.eq	LBB43_37
; %bb.42:                               ;   in Loop: Header=BB43_38 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	str	d1, [x13, #8]
	cmp	x25, #5
	b.eq	LBB43_37
; %bb.43:                               ;   in Loop: Header=BB43_38 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	str	d1, [x13, #16]
	cmp	x25, #6
	b.eq	LBB43_37
; %bb.44:                               ;   in Loop: Header=BB43_38 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	str	d1, [x13, #24]
	b	LBB43_37
LBB43_45:
	ldr	x9, [sp, #40]                   ; 8-byte Folded Reload
	mul	x11, x9, x25
	lsl	x9, x11, #3
	lsl	x10, x25, #3
	cmp	x25, #8
	b.hs	LBB43_68
; %bb.46:
	mov	x11, #0
	mov	w12, #24
	movi	d0, #0000000000000000
	b	LBB43_48
LBB43_47:                               ;   in Loop: Header=BB43_48 Depth=1
	add	x11, x11, #1
	add	x12, x12, x9
	cmp	x11, x26
	b.eq	LBB43_79
LBB43_48:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB43_50 Depth 2
	ldr	x13, [x23]
	add	x13, x13, x12
	ldr	x14, [sp, #40]                  ; 8-byte Folded Reload
	b	LBB43_50
LBB43_49:                               ;   in Loop: Header=BB43_50 Depth=2
	add	x13, x13, x10
	subs	x14, x14, #1
	b.eq	LBB43_47
LBB43_50:                               ;   Parent Loop BB43_48 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	stur	d1, [x13, #-24]
	cmp	x25, #1
	b.eq	LBB43_49
; %bb.51:                               ;   in Loop: Header=BB43_50 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	stur	d1, [x13, #-16]
	cmp	x25, #2
	b.eq	LBB43_49
; %bb.52:                               ;   in Loop: Header=BB43_50 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	stur	d1, [x13, #-8]
	cmp	x25, #3
	b.eq	LBB43_49
; %bb.53:                               ;   in Loop: Header=BB43_50 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	str	d1, [x13]
	cmp	x25, #4
	b.eq	LBB43_49
; %bb.54:                               ;   in Loop: Header=BB43_50 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	str	d1, [x13, #8]
	cmp	x25, #5
	b.eq	LBB43_49
; %bb.55:                               ;   in Loop: Header=BB43_50 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	str	d1, [x13, #16]
	cmp	x25, #6
	b.eq	LBB43_49
; %bb.56:                               ;   in Loop: Header=BB43_50 Depth=2
	ldr	d1, [x8, x11, lsl #3]
	fadd	d1, d1, d0
	str	d1, [x13, #24]
	b	LBB43_49
LBB43_57:
	mov	x12, #0
	mov	x13, #0
	and	x14, x25, #0xfffffffffffffff8
	mov	w15, #32
	movi.2d	v0, #0000000000000000
	movi	d1, #0000000000000000
	b	LBB43_59
LBB43_58:                               ;   in Loop: Header=BB43_59 Depth=1
	add	x13, x13, #1
	add	x15, x15, x9
	add	x12, x12, x11
	cmp	x13, x26
	b.eq	LBB43_79
LBB43_59:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB43_61 Depth 2
                                        ;       Child Loop BB43_63 Depth 3
                                        ;       Child Loop BB43_67 Depth 3
	mov	x16, #0
	mul	x17, x9, x13
	add	x0, x10, x17
	add	x1, x8, x13, lsl #3
	add	x2, x1, #8
	ldr	x3, [x23]
	add	x4, x3, x15
	mov	x5, x12
	b	LBB43_61
LBB43_60:                               ;   in Loop: Header=BB43_61 Depth=2
	add	x16, x16, #1
	add	x4, x4, x10
	add	x5, x5, x25
	ldr	x6, [sp, #40]                   ; 8-byte Folded Reload
	cmp	x16, x6
	b.eq	LBB43_58
LBB43_61:                               ;   Parent Loop BB43_59 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB43_63 Depth 3
                                        ;       Child Loop BB43_67 Depth 3
	mul	x6, x10, x16
	add	x7, x0, x6
	add	x7, x3, x7
	add	x6, x17, x6
	add	x6, x3, x6
	cmp	x6, x2
	ccmp	x1, x7, #2, lo
	b.lo	LBB43_65
; %bb.62:                               ;   in Loop: Header=BB43_61 Depth=2
	ldr	d2, [x8, x13, lsl #3]
	fadd.2d	v2, v2, v0
	dup.2d	v2, v2[0]
	mov	x6, x4
	mov	x7, x14
LBB43_63:                               ;   Parent Loop BB43_59 Depth=1
                                        ;     Parent Loop BB43_61 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	stp	q2, q2, [x6, #-32]
	stp	q2, q2, [x6], #64
	subs	x7, x7, #8
	b.ne	LBB43_63
; %bb.64:                               ;   in Loop: Header=BB43_61 Depth=2
	mov	x7, x14
	cmp	x25, x14
	b.eq	LBB43_60
	b	LBB43_66
LBB43_65:                               ;   in Loop: Header=BB43_61 Depth=2
	mov	x7, #0
LBB43_66:                               ;   in Loop: Header=BB43_61 Depth=2
	sub	x6, x25, x7
	add	x7, x7, x5
	add	x7, x3, x7, lsl #3
LBB43_67:                               ;   Parent Loop BB43_59 Depth=1
                                        ;     Parent Loop BB43_61 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	d2, [x8, x13, lsl #3]
	fadd	d2, d2, d1
	str	d2, [x7], #8
	subs	x6, x6, #1
	b.ne	LBB43_67
	b	LBB43_60
LBB43_68:
	mov	x12, #0
	mov	x13, #0
	and	x14, x25, #0xfffffffffffffff8
	mov	w15, #32
	movi.2d	v0, #0000000000000000
	movi	d1, #0000000000000000
	b	LBB43_70
LBB43_69:                               ;   in Loop: Header=BB43_70 Depth=1
	add	x13, x13, #1
	add	x15, x15, x9
	add	x12, x12, x11
	cmp	x13, x26
	b.eq	LBB43_79
LBB43_70:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB43_72 Depth 2
                                        ;       Child Loop BB43_74 Depth 3
                                        ;       Child Loop BB43_78 Depth 3
	mov	x16, #0
	mul	x17, x9, x13
	add	x0, x10, x17
	add	x1, x8, x13, lsl #3
	add	x2, x1, #8
	ldr	x3, [x23]
	add	x4, x3, x15
	mov	x5, x12
	b	LBB43_72
LBB43_71:                               ;   in Loop: Header=BB43_72 Depth=2
	add	x16, x16, #1
	add	x4, x4, x10
	add	x5, x5, x25
	ldr	x6, [sp, #40]                   ; 8-byte Folded Reload
	cmp	x16, x6
	b.eq	LBB43_69
LBB43_72:                               ;   Parent Loop BB43_70 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB43_74 Depth 3
                                        ;       Child Loop BB43_78 Depth 3
	mul	x6, x10, x16
	add	x7, x0, x6
	add	x7, x3, x7
	add	x6, x17, x6
	add	x6, x3, x6
	cmp	x6, x2
	ccmp	x1, x7, #2, lo
	b.lo	LBB43_76
; %bb.73:                               ;   in Loop: Header=BB43_72 Depth=2
	ldr	d2, [x8, x13, lsl #3]
	fadd.2d	v2, v2, v0
	dup.2d	v2, v2[0]
	mov	x6, x4
	mov	x7, x14
LBB43_74:                               ;   Parent Loop BB43_70 Depth=1
                                        ;     Parent Loop BB43_72 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	stp	q2, q2, [x6, #-32]
	stp	q2, q2, [x6], #64
	subs	x7, x7, #8
	b.ne	LBB43_74
; %bb.75:                               ;   in Loop: Header=BB43_72 Depth=2
	mov	x7, x14
	cmp	x25, x14
	b.eq	LBB43_71
	b	LBB43_77
LBB43_76:                               ;   in Loop: Header=BB43_72 Depth=2
	mov	x7, #0
LBB43_77:                               ;   in Loop: Header=BB43_72 Depth=2
	sub	x6, x25, x7
	add	x7, x7, x5
	add	x7, x3, x7, lsl #3
LBB43_78:                               ;   Parent Loop BB43_70 Depth=1
                                        ;     Parent Loop BB43_72 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	d2, [x8, x13, lsl #3]
	fadd	d2, d2, d1
	str	d2, [x7], #8
	subs	x6, x6, #1
	b.ne	LBB43_78
	b	LBB43_71
LBB43_79:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	ret
LBB43_80:
Ltmp537:
	mov	x0, x23
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp538:
; %bb.81:
	brk	#0x1
LBB43_82:
Ltmp539:
	mov	x20, x0
	ldr	x0, [x23]
	cbz	x0, LBB43_84
; %bb.83:
	ldr	x8, [sp, #24]                   ; 8-byte Folded Reload
	str	x0, [x8, #8]
	bl	__ZdlPv
LBB43_84:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end20:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table43:
Lexception20:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end20-Lcst_begin20
Lcst_begin20:
	.uleb128 Lfunc_begin20-Lfunc_begin20    ; >> Call Site 1 <<
	.uleb128 Ltmp535-Lfunc_begin20          ;   Call between Lfunc_begin20 and Ltmp535
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp535-Lfunc_begin20          ; >> Call Site 2 <<
	.uleb128 Ltmp536-Ltmp535                ;   Call between Ltmp535 and Ltmp536
	.uleb128 Ltmp539-Lfunc_begin20          ;     jumps to Ltmp539
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp536-Lfunc_begin20          ; >> Call Site 3 <<
	.uleb128 Ltmp537-Ltmp536                ;   Call between Ltmp536 and Ltmp537
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp537-Lfunc_begin20          ; >> Call Site 4 <<
	.uleb128 Ltmp538-Ltmp537                ;   Call between Ltmp537 and Ltmp538
	.uleb128 Ltmp539-Lfunc_begin20          ;     jumps to Ltmp539
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp538-Lfunc_begin20          ; >> Call Site 5 <<
	.uleb128 Lfunc_end20-Ltmp538            ;   Call between Ltmp538 and Lfunc_end20
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end20:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN6Conv2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd ; -- Begin function _ZN6Conv2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.weak_def_can_be_hidden	__ZN6Conv2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.p2align	2
__ZN6Conv2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd: ; @_ZN6Conv2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
Lfunc_begin21:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception21
; %bb.0:
	sub	sp, sp, #320
	.cfi_def_cfa_offset 320
	stp	d9, d8, [sp, #208]              ; 16-byte Folded Spill
	stp	x28, x27, [sp, #224]            ; 16-byte Folded Spill
	stp	x26, x25, [sp, #240]            ; 16-byte Folded Spill
	stp	x24, x23, [sp, #256]            ; 16-byte Folded Spill
	stp	x22, x21, [sp, #272]            ; 16-byte Folded Spill
	stp	x20, x19, [sp, #288]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #304]            ; 16-byte Folded Spill
	add	x29, sp, #304
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	.cfi_offset b8, -104
	.cfi_offset b9, -112
	fmov	d8, d0
	mov	x28, x1
	mov	x19, x0
	mov	x21, x8
	ldp	x23, x20, [x0, #32]
	ldr	x22, [x0, #24]
	stp	xzr, xzr, [sp, #88]
	str	xzr, [sp, #104]
	cbz	x23, LBB44_4
; %bb.1:
	lsr	x8, x23, #61
	cbnz	x8, LBB44_133
; %bb.2:
	lsl	x24, x23, #3
Ltmp540:
	mov	x0, x24
	bl	__Znwm
Ltmp541:
; %bb.3:
	add	x25, x0, x23, lsl #3
	str	x0, [sp, #88]
	str	x25, [sp, #104]
	mov	x1, x24
	bl	_bzero
	str	x25, [sp, #96]
LBB44_4:
Ltmp545:
	add	x0, sp, #112
	add	x2, sp, #88
	mov	x1, x23
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2EmRKS3_
Ltmp546:
; %bb.5:
Ltmp548:
	add	x0, sp, #136
	add	x2, sp, #112
	mov	x1, x22
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_
Ltmp549:
; %bb.6:
	stp	xzr, xzr, [x29, #-144]
	sub	x8, x29, #144
	stp	xzr, x8, [x29, #-128]
	sturb	wzr, [x29, #-112]
	cbz	x20, LBB44_13
; %bb.7:
	mov	x8, #-6148914691236517206
	movk	x8, #43691
	movk	x8, #2730, lsl #48
	cmp	x20, x8
	b.hs	LBB44_134
; %bb.8:
	add	x8, x20, x20, lsl #1
	lsl	x22, x8, #3
Ltmp551:
	mov	x0, x22
	bl	__Znwm
Ltmp552:
; %bb.9:
	mov	x23, x0
	stp	x0, x0, [x29, #-144]
	add	x20, x0, x22
	stur	x20, [x29, #-128]
	mov	x24, #-6148914691236517206
	movk	x24, #43691
LBB44_10:                               ; =>This Inner Loop Header: Depth=1
	stp	xzr, xzr, [x23]
	str	xzr, [x23, #16]
	ldp	x1, x2, [sp, #136]
	sub	x8, x2, x1
	asr	x8, x8, #3
	mul	x3, x8, x24
Ltmp553:
	mov	x0, x23
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m
Ltmp554:
; %bb.11:                               ;   in Loop: Header=BB44_10 Depth=1
	add	x23, x23, #24
	subs	x22, x22, #24
	b.ne	LBB44_10
; %bb.12:
	stur	x20, [x29, #-136]
LBB44_13:
	ldr	x20, [sp, #136]
	cbz	x20, LBB44_27
; %bb.14:
	ldr	x23, [sp, #144]
	mov	x0, x20
	cmp	x23, x20
	b.eq	LBB44_26
; %bb.15:
	mov	x22, x23
	b	LBB44_19
LBB44_16:                               ;   in Loop: Header=BB44_19 Depth=1
	ldr	x0, [x22]
LBB44_17:                               ;   in Loop: Header=BB44_19 Depth=1
	stur	x24, [x23, #-16]
	bl	__ZdlPv
LBB44_18:                               ;   in Loop: Header=BB44_19 Depth=1
	mov	x23, x22
	cmp	x22, x20
	b.eq	LBB44_25
LBB44_19:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB44_23 Depth 2
	ldr	x24, [x22, #-24]!
	cbz	x24, LBB44_18
; %bb.20:                               ;   in Loop: Header=BB44_19 Depth=1
	ldur	x8, [x23, #-16]
	mov	x0, x24
	cmp	x8, x24
	b.eq	LBB44_17
; %bb.21:                               ;   in Loop: Header=BB44_19 Depth=1
	mov	x25, x8
	b	LBB44_23
LBB44_22:                               ;   in Loop: Header=BB44_23 Depth=2
	mov	x8, x25
	cmp	x25, x24
	b.eq	LBB44_16
LBB44_23:                               ;   Parent Loop BB44_19 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x25, #-24]!
	cbz	x0, LBB44_22
; %bb.24:                               ;   in Loop: Header=BB44_23 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB44_22
LBB44_25:
	ldr	x0, [sp, #136]
LBB44_26:
	str	x20, [sp, #144]
	bl	__ZdlPv
LBB44_27:
	ldr	x20, [sp, #112]
	cbz	x20, LBB44_35
; %bb.28:
	ldr	x8, [sp, #120]
	mov	x0, x20
	cmp	x8, x20
	b.eq	LBB44_34
; %bb.29:
	mov	x22, x8
	b	LBB44_31
LBB44_30:                               ;   in Loop: Header=BB44_31 Depth=1
	mov	x8, x22
	cmp	x22, x20
	b.eq	LBB44_33
LBB44_31:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, #-24]!
	cbz	x0, LBB44_30
; %bb.32:                               ;   in Loop: Header=BB44_31 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB44_30
LBB44_33:
	ldr	x0, [sp, #112]
LBB44_34:
	str	x20, [sp, #120]
	bl	__ZdlPv
LBB44_35:
	ldr	x0, [sp, #88]
	cbz	x0, LBB44_37
; %bb.36:
	str	x0, [sp, #96]
	bl	__ZdlPv
LBB44_37:
	ldr	x24, [x19, #40]
	stp	xzr, xzr, [sp, #144]
	str	xzr, [sp, #136]
	cbz	x24, LBB44_41
; %bb.38:
	lsr	x8, x24, #61
	cbnz	x8, LBB44_135
; %bb.39:
	lsl	x23, x24, #3
Ltmp559:
	mov	x0, x23
	bl	__Znwm
Ltmp560:
; %bb.40:
	mov	x22, x0
	add	x20, x0, x24, lsl #3
	str	x0, [sp, #136]
	str	x20, [sp, #152]
	mov	x1, x23
	bl	_bzero
	str	x20, [sp, #144]
	b	LBB44_42
LBB44_41:
	mov	x22, #0
LBB44_42:
	ldp	x27, x25, [x19, #16]
	ldr	x26, [x19, #8]
	mul	x8, x26, x25
	stp	xzr, xzr, [x21, #8]
	mul	x20, x8, x27
	str	xzr, [x21]
	cbz	x20, LBB44_46
; %bb.43:
	lsr	x8, x20, #61
	cbnz	x8, LBB44_136
; %bb.44:
	lsl	x23, x20, #3
Ltmp564:
	mov	x0, x23
	bl	__Znwm
Ltmp565:
; %bb.45:
	str	x0, [x21]
	add	x20, x0, x20, lsl #3
	str	x20, [x21, #16]
	mov	x1, x23
	bl	_bzero
	str	x20, [x21, #8]
LBB44_46:
	cbz	x24, LBB44_127
; %bb.47:
	ldr	x17, [x19, #136]
	cbz	x17, LBB44_93
; %bb.48:
	ldr	x8, [x19, #144]
	str	x8, [sp, #80]                   ; 8-byte Folded Spill
	cbz	x8, LBB44_93
; %bb.49:
	cbz	x25, LBB44_81
; %bb.50:
	ldr	x10, [x19, #32]
	cbz	x10, LBB44_87
; %bb.51:
	mov	x11, #0
	ldr	x8, [x19, #48]
	str	x8, [sp, #72]                   ; 8-byte Folded Spill
	ldr	w8, [x19, #56]
	and	x14, x10, #0xfffffffffffffff8
	str	w8, [sp, #28]                   ; 4-byte Folded Spill
	neg	w8, w8
	stp	x24, x8, [sp, #8]               ; 16-byte Folded Spill
	mov	w16, #24
	movi	d0, #0000000000000000
	movi.2d	v1, #0000000000000000
	str	x28, [sp]                       ; 8-byte Folded Spill
	str	x17, [sp, #32]                  ; 8-byte Folded Spill
	b	LBB44_53
LBB44_52:                               ;   in Loop: Header=BB44_53 Depth=1
	add	x11, x11, #1
	ldp	x28, x24, [sp]                  ; 16-byte Folded Reload
	cmp	x11, x24
	b.eq	LBB44_93
LBB44_53:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB44_55 Depth 2
                                        ;       Child Loop BB44_57 Depth 3
                                        ;         Child Loop BB44_59 Depth 4
                                        ;           Child Loop BB44_61 Depth 5
                                        ;             Child Loop BB44_77 Depth 6
                                        ;             Child Loop BB44_80 Depth 6
                                        ;             Child Loop BB44_64 Depth 6
	mov	x12, #0
	mul	x8, x17, x11
	str	x8, [sp, #40]                   ; 8-byte Folded Spill
	ldr	x8, [x28]
	str	x8, [sp, #56]                   ; 8-byte Folded Spill
	ldr	x2, [sp, #136]
	b	LBB44_55
LBB44_54:                               ;   in Loop: Header=BB44_55 Depth=2
	ldr	x12, [sp, #48]                  ; 8-byte Folded Reload
	add	x12, x12, #1
	ldr	x17, [sp, #32]                  ; 8-byte Folded Reload
	cmp	x12, x17
	b.eq	LBB44_52
LBB44_55:                               ;   Parent Loop BB44_53 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB44_57 Depth 3
                                        ;         Child Loop BB44_59 Depth 4
                                        ;           Child Loop BB44_61 Depth 5
                                        ;             Child Loop BB44_77 Depth 6
                                        ;             Child Loop BB44_80 Depth 6
                                        ;             Child Loop BB44_64 Depth 6
	mov	x3, #0
	ldr	x8, [sp, #40]                   ; 8-byte Folded Reload
	add	x8, x8, x12
	ldr	x9, [sp, #80]                   ; 8-byte Folded Reload
	mul	x8, x9, x8
	str	x8, [sp, #64]                   ; 8-byte Folded Spill
	ldr	w8, [sp, #28]                   ; 4-byte Folded Reload
	neg	w8, w8
	ldr	x9, [sp, #72]                   ; 8-byte Folded Reload
	str	x12, [sp, #48]                  ; 8-byte Folded Spill
	madd	w5, w9, w12, w8
	ldr	x6, [sp, #16]                   ; 8-byte Folded Reload
	b	LBB44_57
LBB44_56:                               ;   in Loop: Header=BB44_57 Depth=3
	add	x3, x3, #1
	ldr	x8, [sp, #72]                   ; 8-byte Folded Reload
	add	x6, x6, x8
	ldr	x8, [sp, #80]                   ; 8-byte Folded Reload
	cmp	x3, x8
	b.eq	LBB44_54
LBB44_57:                               ;   Parent Loop BB44_53 Depth=1
                                        ;     Parent Loop BB44_55 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB44_59 Depth 4
                                        ;           Child Loop BB44_61 Depth 5
                                        ;             Child Loop BB44_77 Depth 6
                                        ;             Child Loop BB44_80 Depth 6
                                        ;             Child Loop BB44_64 Depth 6
	mov	x7, #0
	ldp	x9, x8, [sp, #56]               ; 16-byte Folded Reload
	add	x8, x8, x3
	ldr	d2, [x9, x8, lsl #3]
	lsl	x8, x11, #3
	ldr	d3, [x2, x8]
	fadd	d3, d2, d3
	str	d3, [x2, x8]
	ldur	x8, [x29, #-144]
	mul	x9, x11, x16
	ldr	x22, [x8, x9]
	dup.2d	v3, v2[0]
	b	LBB44_59
LBB44_58:                               ;   in Loop: Header=BB44_59 Depth=4
	add	x7, x7, #1
	cmp	x7, x25
	b.eq	LBB44_56
LBB44_59:                               ;   Parent Loop BB44_53 Depth=1
                                        ;     Parent Loop BB44_55 Depth=2
                                        ;       Parent Loop BB44_57 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB44_61 Depth 5
                                        ;             Child Loop BB44_77 Depth 6
                                        ;             Child Loop BB44_80 Depth 6
                                        ;             Child Loop BB44_64 Depth 6
	mov	x23, #0
	mul	x8, x7, x16
	ldr	x28, [x22, x8]
	sxtw	x8, w7
	mul	x30, x8, x26
	mul	x20, x7, x26
	b	LBB44_61
LBB44_60:                               ;   in Loop: Header=BB44_61 Depth=5
	add	x23, x23, #1
	cmp	x23, x10
	b.eq	LBB44_58
LBB44_61:                               ;   Parent Loop BB44_53 Depth=1
                                        ;     Parent Loop BB44_55 Depth=2
                                        ;       Parent Loop BB44_57 Depth=3
                                        ;         Parent Loop BB44_59 Depth=4
                                        ; =>        This Loop Header: Depth=5
                                        ;             Child Loop BB44_77 Depth 6
                                        ;             Child Loop BB44_80 Depth 6
                                        ;             Child Loop BB44_64 Depth 6
	mul	x8, x23, x16
	ldr	x24, [x28, x8]
	adds	w13, w5, w23
	b.mi	LBB44_74
; %bb.62:                               ;   in Loop: Header=BB44_61 Depth=5
	mov	x15, #0
	add	x8, x30, x13
	mul	x0, x8, x27
	add	x8, x20, x13
	mul	x8, x8, x27
	ldr	x17, [x21]
	b	LBB44_64
LBB44_63:                               ;   in Loop: Header=BB44_64 Depth=6
	add	x15, x15, #1
	cmp	x10, x15
	b.eq	LBB44_60
LBB44_64:                               ;   Parent Loop BB44_53 Depth=1
                                        ;     Parent Loop BB44_55 Depth=2
                                        ;       Parent Loop BB44_57 Depth=3
                                        ;         Parent Loop BB44_59 Depth=4
                                        ;           Parent Loop BB44_61 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	add	x9, x6, x15
	movi	d4, #0000000000000000
	tbnz	w13, #31, LBB44_70
; %bb.65:                               ;   in Loop: Header=BB44_64 Depth=6
	cmp	w13, w26
	b.ge	LBB44_70
; %bb.66:                               ;   in Loop: Header=BB44_64 Depth=6
	tbnz	w9, #31, LBB44_70
; %bb.67:                               ;   in Loop: Header=BB44_64 Depth=6
	cmp	w9, w27
	b.ge	LBB44_70
; %bb.68:                               ;   in Loop: Header=BB44_64 Depth=6
	add	x12, x0, w9, uxtw
	ldp	x1, x4, [x19, #112]
	sub	x4, x4, x1
	cmp	x12, x4, asr #3
	b.hs	LBB44_70
; %bb.69:                               ;   in Loop: Header=BB44_64 Depth=6
	ldr	d4, [x1, x12, lsl #3]
LBB44_70:                               ;   in Loop: Header=BB44_64 Depth=6
	lsl	x12, x15, #3
	ldr	d5, [x24, x12]
	fmadd	d4, d2, d4, d5
	str	d4, [x24, x12]
	cmp	w13, w26
	b.ge	LBB44_63
; %bb.71:                               ;   in Loop: Header=BB44_64 Depth=6
	tbnz	w9, #31, LBB44_63
; %bb.72:                               ;   in Loop: Header=BB44_64 Depth=6
	cmp	w9, w27
	b.ge	LBB44_63
; %bb.73:                               ;   in Loop: Header=BB44_64 Depth=6
	ldr	x12, [x19, #64]
	mul	x1, x11, x16
	ldr	x12, [x12, x1]
	mul	x1, x7, x16
	ldr	x12, [x12, x1]
	add	x9, x8, w9, uxtw
	mul	x1, x23, x16
	ldr	x12, [x12, x1]
	ldr	d4, [x12, x15, lsl #3]
	lsl	x9, x9, #3
	ldr	d5, [x17, x9]
	fmadd	d4, d2, d4, d5
	str	d4, [x17, x9]
	b	LBB44_63
LBB44_74:                               ;   in Loop: Header=BB44_61 Depth=5
	cmp	x10, #8
	b.hs	LBB44_76
; %bb.75:                               ;   in Loop: Header=BB44_61 Depth=5
	mov	x9, #0
	b	LBB44_79
LBB44_76:                               ;   in Loop: Header=BB44_61 Depth=5
	add	x8, x24, #32
	mov	x9, x14
LBB44_77:                               ;   Parent Loop BB44_53 Depth=1
                                        ;     Parent Loop BB44_55 Depth=2
                                        ;       Parent Loop BB44_57 Depth=3
                                        ;         Parent Loop BB44_59 Depth=4
                                        ;           Parent Loop BB44_61 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ldp	q4, q5, [x8, #-32]
	ldp	q6, q7, [x8]
	fmla.2d	v4, v1, v3
	fmla.2d	v5, v1, v3
	fmla.2d	v6, v1, v3
	fmla.2d	v7, v1, v3
	stp	q4, q5, [x8, #-32]
	stp	q6, q7, [x8], #64
	subs	x9, x9, #8
	b.ne	LBB44_77
; %bb.78:                               ;   in Loop: Header=BB44_61 Depth=5
	mov	x9, x14
	cmp	x10, x14
	b.eq	LBB44_60
LBB44_79:                               ;   in Loop: Header=BB44_61 Depth=5
	sub	x8, x10, x9
	add	x9, x24, x9, lsl #3
LBB44_80:                               ;   Parent Loop BB44_53 Depth=1
                                        ;     Parent Loop BB44_55 Depth=2
                                        ;       Parent Loop BB44_57 Depth=3
                                        ;         Parent Loop BB44_59 Depth=4
                                        ;           Parent Loop BB44_61 Depth=5
                                        ; =>          This Inner Loop Header: Depth=6
	ldr	d4, [x9]
	fmadd	d4, d2, d0, d4
	str	d4, [x9], #8
	subs	x8, x8, #1
	b.ne	LBB44_80
	b	LBB44_60
LBB44_81:
	mov	x8, #0
	mov	x9, #0
	ldr	x11, [sp, #80]                  ; 8-byte Folded Reload
	mul	x10, x17, x11
	lsl	x10, x10, #3
	lsl	x11, x11, #3
LBB44_82:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB44_83 Depth 2
                                        ;       Child Loop BB44_84 Depth 3
	mov	x12, #0
	ldr	x14, [x28]
	ldr	x13, [sp, #136]
	ldr	d0, [x13, x9, lsl #3]
	add	x14, x14, x8
LBB44_83:                               ;   Parent Loop BB44_82 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB44_84 Depth 3
	mov	x15, x14
	ldr	x16, [sp, #80]                  ; 8-byte Folded Reload
LBB44_84:                               ;   Parent Loop BB44_82 Depth=1
                                        ;     Parent Loop BB44_83 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	d1, [x15], #8
	fadd	d0, d1, d0
	str	d0, [x13, x9, lsl #3]
	subs	x16, x16, #1
	b.ne	LBB44_84
; %bb.85:                               ;   in Loop: Header=BB44_83 Depth=2
	add	x12, x12, #1
	add	x14, x14, x11
	cmp	x12, x17
	b.ne	LBB44_83
; %bb.86:                               ;   in Loop: Header=BB44_82 Depth=1
	add	x9, x9, #1
	add	x8, x8, x10
	cmp	x9, x24
	b.ne	LBB44_82
	b	LBB44_93
LBB44_87:
	mov	x8, #0
	mov	x9, #0
	ldr	x11, [sp, #80]                  ; 8-byte Folded Reload
	mul	x10, x17, x11
	lsl	x10, x10, #3
	lsl	x11, x11, #3
LBB44_88:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB44_89 Depth 2
                                        ;       Child Loop BB44_90 Depth 3
	mov	x12, #0
	ldr	x14, [x28]
	ldr	x13, [sp, #136]
	ldr	d0, [x13, x9, lsl #3]
	add	x14, x14, x8
LBB44_89:                               ;   Parent Loop BB44_88 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB44_90 Depth 3
	mov	x15, x14
	ldr	x16, [sp, #80]                  ; 8-byte Folded Reload
LBB44_90:                               ;   Parent Loop BB44_88 Depth=1
                                        ;     Parent Loop BB44_89 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	d1, [x15], #8
	fadd	d0, d1, d0
	str	d0, [x13, x9, lsl #3]
	subs	x16, x16, #1
	b.ne	LBB44_90
; %bb.91:                               ;   in Loop: Header=BB44_89 Depth=2
	add	x12, x12, #1
	add	x14, x14, x11
	cmp	x12, x17
	b.ne	LBB44_89
; %bb.92:                               ;   in Loop: Header=BB44_88 Depth=1
	add	x9, x9, #1
	add	x8, x8, x10
	cmp	x9, x24
	b.ne	LBB44_88
LBB44_93:
	fneg	d0, d8
	ldr	x8, [sp, #136]
	ldr	x9, [x19, #88]
	cbz	x25, LBB44_121
; %bb.94:
	ldr	x10, [x19, #32]
	cbz	x10, LBB44_120
; %bb.95:
	mov	x11, #0
	lsl	x12, x10, #3
	and	x13, x10, #0xfffffffffffffff8
	dup.2d	v1, v0[0]
	ldr	x14, [x19, #64]
	b	LBB44_97
LBB44_96:                               ;   in Loop: Header=BB44_97 Depth=1
	lsl	x15, x11, #3
	ldr	d2, [x8, x15]
	ldr	d3, [x9, x15]
	fmadd	d2, d0, d2, d3
	str	d2, [x9, x15]
	add	x11, x11, #1
	cmp	x11, x24
	b.eq	LBB44_127
LBB44_97:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB44_111 Depth 2
                                        ;       Child Loop BB44_113 Depth 3
                                        ;         Child Loop BB44_115 Depth 4
                                        ;         Child Loop BB44_119 Depth 4
                                        ;     Child Loop BB44_100 Depth 2
                                        ;       Child Loop BB44_102 Depth 3
	ldur	x15, [x29, #-144]
	add	x16, x11, x11, lsl #1
	lsl	x16, x16, #3
	ldr	x15, [x15, x16]
	ldr	x16, [x14, x16]
	cmp	x10, #8
	b.hs	LBB44_109
; %bb.98:                               ;   in Loop: Header=BB44_97 Depth=1
	mov	x17, #0
	b	LBB44_100
LBB44_99:                               ;   in Loop: Header=BB44_100 Depth=2
	add	x17, x17, #1
	cmp	x17, x25
	b.eq	LBB44_96
LBB44_100:                              ;   Parent Loop BB44_97 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB44_102 Depth 3
	add	x0, x17, x17, lsl #1
	lsl	x1, x0, #3
	ldr	x0, [x15, x1]
	ldr	x1, [x16, x1]
	mov	x2, x10
	b	LBB44_102
LBB44_101:                              ;   in Loop: Header=BB44_102 Depth=3
	add	x1, x1, #24
	add	x0, x0, #24
	subs	x2, x2, #1
	b.eq	LBB44_99
LBB44_102:                              ;   Parent Loop BB44_97 Depth=1
                                        ;     Parent Loop BB44_100 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x4, [x0]
	ldr	x3, [x1]
	ldr	d2, [x4]
	ldr	d3, [x3]
	fmadd	d2, d0, d2, d3
	str	d2, [x3]
	cmp	x10, #1
	b.eq	LBB44_101
; %bb.103:                              ;   in Loop: Header=BB44_102 Depth=3
	ldr	d2, [x4, #8]
	ldr	d3, [x3, #8]
	fmadd	d2, d0, d2, d3
	str	d2, [x3, #8]
	cmp	x10, #2
	b.eq	LBB44_101
; %bb.104:                              ;   in Loop: Header=BB44_102 Depth=3
	ldr	d2, [x4, #16]
	ldr	d3, [x3, #16]
	fmadd	d2, d0, d2, d3
	str	d2, [x3, #16]
	cmp	x10, #3
	b.eq	LBB44_101
; %bb.105:                              ;   in Loop: Header=BB44_102 Depth=3
	ldr	d2, [x4, #24]
	ldr	d3, [x3, #24]
	fmadd	d2, d0, d2, d3
	str	d2, [x3, #24]
	cmp	x10, #4
	b.eq	LBB44_101
; %bb.106:                              ;   in Loop: Header=BB44_102 Depth=3
	ldr	d2, [x4, #32]
	ldr	d3, [x3, #32]
	fmadd	d2, d0, d2, d3
	str	d2, [x3, #32]
	cmp	x10, #5
	b.eq	LBB44_101
; %bb.107:                              ;   in Loop: Header=BB44_102 Depth=3
	ldr	d2, [x4, #40]
	ldr	d3, [x3, #40]
	fmadd	d2, d0, d2, d3
	str	d2, [x3, #40]
	cmp	x10, #6
	b.eq	LBB44_101
; %bb.108:                              ;   in Loop: Header=BB44_102 Depth=3
	ldr	d2, [x4, #48]
	ldr	d3, [x3, #48]
	fmadd	d2, d0, d2, d3
	str	d2, [x3, #48]
	b	LBB44_101
LBB44_109:                              ;   in Loop: Header=BB44_97 Depth=1
	mov	x17, #0
	b	LBB44_111
LBB44_110:                              ;   in Loop: Header=BB44_111 Depth=2
	add	x17, x17, #1
	cmp	x17, x25
	b.eq	LBB44_96
LBB44_111:                              ;   Parent Loop BB44_97 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB44_113 Depth 3
                                        ;         Child Loop BB44_115 Depth 4
                                        ;         Child Loop BB44_119 Depth 4
	mov	x0, #0
	add	x1, x17, x17, lsl #1
	lsl	x2, x1, #3
	ldr	x1, [x15, x2]
	ldr	x2, [x16, x2]
	b	LBB44_113
LBB44_112:                              ;   in Loop: Header=BB44_113 Depth=3
	add	x0, x0, #1
	cmp	x0, x10
	b.eq	LBB44_110
LBB44_113:                              ;   Parent Loop BB44_97 Depth=1
                                        ;     Parent Loop BB44_111 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB44_115 Depth 4
                                        ;         Child Loop BB44_119 Depth 4
	add	x3, x0, x0, lsl #1
	lsl	x4, x3, #3
	ldr	x3, [x1, x4]
	ldr	x4, [x2, x4]
	add	x5, x4, x12
	add	x6, x3, x12
	cmp	x4, x6
	ccmp	x3, x5, #2, lo
	b.lo	LBB44_117
; %bb.114:                              ;   in Loop: Header=BB44_113 Depth=3
	add	x5, x4, #32
	add	x6, x3, #32
	mov	x7, x13
LBB44_115:                              ;   Parent Loop BB44_97 Depth=1
                                        ;     Parent Loop BB44_111 Depth=2
                                        ;       Parent Loop BB44_113 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldp	q2, q3, [x6, #-32]
	ldp	q4, q5, [x6], #64
	ldp	q6, q7, [x5, #-32]
	ldp	q16, q17, [x5]
	fmla.2d	v6, v2, v1
	fmla.2d	v7, v3, v1
	fmla.2d	v16, v4, v1
	fmla.2d	v17, v5, v1
	stp	q6, q7, [x5, #-32]
	stp	q16, q17, [x5], #64
	subs	x7, x7, #8
	b.ne	LBB44_115
; %bb.116:                              ;   in Loop: Header=BB44_113 Depth=3
	mov	x6, x13
	cmp	x10, x13
	b.eq	LBB44_112
	b	LBB44_118
LBB44_117:                              ;   in Loop: Header=BB44_113 Depth=3
	mov	x6, #0
LBB44_118:                              ;   in Loop: Header=BB44_113 Depth=3
	sub	x5, x10, x6
	lsl	x6, x6, #3
	add	x4, x4, x6
	add	x3, x3, x6
LBB44_119:                              ;   Parent Loop BB44_97 Depth=1
                                        ;     Parent Loop BB44_111 Depth=2
                                        ;       Parent Loop BB44_113 Depth=3
                                        ; =>      This Inner Loop Header: Depth=4
	ldr	d2, [x3], #8
	ldr	d3, [x4]
	fmadd	d2, d0, d2, d3
	str	d2, [x4], #8
	subs	x5, x5, #1
	b.ne	LBB44_119
	b	LBB44_112
LBB44_120:                              ; =>This Inner Loop Header: Depth=1
	ldr	d1, [x8], #8
	ldr	d2, [x9]
	fmadd	d1, d0, d1, d2
	str	d1, [x9], #8
	subs	x24, x24, #1
	b.ne	LBB44_120
	b	LBB44_127
LBB44_121:
	cmp	x24, #8
	b.lo	LBB44_124
; %bb.122:
	lsl	x10, x24, #3
	add	x11, x8, x10
	cmp	x9, x11
	b.hs	LBB44_130
; %bb.123:
	add	x10, x9, x10
	cmp	x8, x10
	b.hs	LBB44_130
LBB44_124:
	mov	x10, #0
LBB44_125:
	lsl	x11, x10, #3
	add	x9, x9, x11
	sub	x10, x24, x10
	add	x8, x8, x11
LBB44_126:                              ; =>This Inner Loop Header: Depth=1
	ldr	d1, [x8], #8
	ldr	d2, [x9]
	fmadd	d1, d0, d1, d2
	str	d1, [x9], #8
	subs	x10, x10, #1
	b.ne	LBB44_126
LBB44_127:
	ldr	x0, [sp, #136]
	cbz	x0, LBB44_129
; %bb.128:
	bl	__ZdlPv
LBB44_129:
	sub	x8, x29, #144
	str	x8, [sp, #136]
	add	x0, sp, #136
	bl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	ldp	x29, x30, [sp, #304]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #288]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #272]            ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #256]            ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #240]            ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #224]            ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #208]              ; 16-byte Folded Reload
	add	sp, sp, #320
	ret
LBB44_130:
	and	x10, x24, #0xfffffffffffffff8
	dup.2d	v1, v0[0]
	add	x11, x8, #32
	add	x12, x9, #32
	mov	x13, x10
LBB44_131:                              ; =>This Inner Loop Header: Depth=1
	ldp	q2, q3, [x11, #-32]
	ldp	q4, q5, [x11], #64
	ldp	q6, q7, [x12, #-32]
	ldp	q16, q17, [x12]
	fmla.2d	v6, v2, v1
	fmla.2d	v7, v3, v1
	fmla.2d	v16, v4, v1
	fmla.2d	v17, v5, v1
	stp	q6, q7, [x12, #-32]
	stp	q16, q17, [x12], #64
	subs	x13, x13, #8
	b.ne	LBB44_131
; %bb.132:
	cmp	x24, x10
	b.eq	LBB44_127
	b	LBB44_125
LBB44_133:
Ltmp542:
	add	x0, sp, #88
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp543:
	b	LBB44_137
LBB44_134:
Ltmp556:
	sub	x0, x29, #144
	bl	__ZNKSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE20__throw_length_errorB8ue170006Ev
Ltmp557:
	b	LBB44_137
LBB44_135:
Ltmp561:
	add	x0, sp, #136
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp562:
	b	LBB44_137
LBB44_136:
Ltmp566:
	mov	x0, x21
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp567:
LBB44_137:
	brk	#0x1
LBB44_138:
Ltmp550:
	mov	x19, x0
	b	LBB44_152
LBB44_139:
Ltmp547:
	b	LBB44_149
LBB44_140:
Ltmp568:
	mov	x19, x0
	ldr	x0, [x21]
	cbz	x0, LBB44_142
; %bb.141:
	str	x0, [x21, #8]
	bl	__ZdlPv
LBB44_142:
	cbnz	x22, LBB44_145
	b	LBB44_146
LBB44_143:
Ltmp563:
	mov	x19, x0
	ldr	x22, [sp, #136]
	cbz	x22, LBB44_146
; %bb.144:
	str	x22, [sp, #144]
LBB44_145:
	mov	x0, x22
	bl	__ZdlPv
LBB44_146:
	sub	x8, x29, #144
	str	x8, [sp, #136]
	add	x0, sp, #136
	bl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	mov	x0, x19
	bl	__Unwind_Resume
LBB44_147:
Ltmp558:
	mov	x19, x0
	b	LBB44_151
LBB44_148:
Ltmp544:
LBB44_149:
	mov	x19, x0
	b	LBB44_153
LBB44_150:
Ltmp555:
	mov	x19, x0
	stur	x23, [x29, #-136]
LBB44_151:
	sub	x0, x29, #120
	bl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	add	x0, sp, #136
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEED1B8ue170006Ev
LBB44_152:
	add	x0, sp, #112
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEED1B8ue170006Ev
LBB44_153:
	ldr	x0, [sp, #88]
	cbz	x0, LBB44_155
; %bb.154:
	str	x0, [sp, #96]
	bl	__ZdlPv
LBB44_155:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end21:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table44:
Lexception21:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end21-Lcst_begin21
Lcst_begin21:
	.uleb128 Ltmp540-Lfunc_begin21          ; >> Call Site 1 <<
	.uleb128 Ltmp541-Ltmp540                ;   Call between Ltmp540 and Ltmp541
	.uleb128 Ltmp544-Lfunc_begin21          ;     jumps to Ltmp544
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp541-Lfunc_begin21          ; >> Call Site 2 <<
	.uleb128 Ltmp545-Ltmp541                ;   Call between Ltmp541 and Ltmp545
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp545-Lfunc_begin21          ; >> Call Site 3 <<
	.uleb128 Ltmp546-Ltmp545                ;   Call between Ltmp545 and Ltmp546
	.uleb128 Ltmp547-Lfunc_begin21          ;     jumps to Ltmp547
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp548-Lfunc_begin21          ; >> Call Site 4 <<
	.uleb128 Ltmp549-Ltmp548                ;   Call between Ltmp548 and Ltmp549
	.uleb128 Ltmp550-Lfunc_begin21          ;     jumps to Ltmp550
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp551-Lfunc_begin21          ; >> Call Site 5 <<
	.uleb128 Ltmp552-Ltmp551                ;   Call between Ltmp551 and Ltmp552
	.uleb128 Ltmp558-Lfunc_begin21          ;     jumps to Ltmp558
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp553-Lfunc_begin21          ; >> Call Site 6 <<
	.uleb128 Ltmp554-Ltmp553                ;   Call between Ltmp553 and Ltmp554
	.uleb128 Ltmp555-Lfunc_begin21          ;     jumps to Ltmp555
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp559-Lfunc_begin21          ; >> Call Site 7 <<
	.uleb128 Ltmp560-Ltmp559                ;   Call between Ltmp559 and Ltmp560
	.uleb128 Ltmp563-Lfunc_begin21          ;     jumps to Ltmp563
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp560-Lfunc_begin21          ; >> Call Site 8 <<
	.uleb128 Ltmp564-Ltmp560                ;   Call between Ltmp560 and Ltmp564
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp564-Lfunc_begin21          ; >> Call Site 9 <<
	.uleb128 Ltmp565-Ltmp564                ;   Call between Ltmp564 and Ltmp565
	.uleb128 Ltmp568-Lfunc_begin21          ;     jumps to Ltmp568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp565-Lfunc_begin21          ; >> Call Site 10 <<
	.uleb128 Ltmp542-Ltmp565                ;   Call between Ltmp565 and Ltmp542
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp542-Lfunc_begin21          ; >> Call Site 11 <<
	.uleb128 Ltmp543-Ltmp542                ;   Call between Ltmp542 and Ltmp543
	.uleb128 Ltmp544-Lfunc_begin21          ;     jumps to Ltmp544
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp556-Lfunc_begin21          ; >> Call Site 12 <<
	.uleb128 Ltmp557-Ltmp556                ;   Call between Ltmp556 and Ltmp557
	.uleb128 Ltmp558-Lfunc_begin21          ;     jumps to Ltmp558
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp561-Lfunc_begin21          ; >> Call Site 13 <<
	.uleb128 Ltmp562-Ltmp561                ;   Call between Ltmp561 and Ltmp562
	.uleb128 Ltmp563-Lfunc_begin21          ;     jumps to Ltmp563
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp566-Lfunc_begin21          ; >> Call Site 14 <<
	.uleb128 Ltmp567-Ltmp566                ;   Call between Ltmp566 and Ltmp567
	.uleb128 Ltmp568-Lfunc_begin21          ;     jumps to Ltmp568
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp567-Lfunc_begin21          ; >> Call Site 15 <<
	.uleb128 Lfunc_end21-Ltmp567            ;   Call between Ltmp567 and Lfunc_end21
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end21:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN5Layer10initializeEmm       ; -- Begin function _ZN5Layer10initializeEmm
	.weak_def_can_be_hidden	__ZN5Layer10initializeEmm
	.p2align	2
__ZN5Layer10initializeEmm:              ; @_ZN5Layer10initializeEmm
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE6resizeEm ; -- Begin function _ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE6resizeEm
	.globl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE6resizeEm
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE6resizeEm
	.p2align	2
__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE6resizeEm: ; @_ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE6resizeEm
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x19, x0
	ldp	x8, x20, [x0]
	sub	x9, x20, x8
	asr	x9, x9, #3
	mov	x10, #-6148914691236517206
	movk	x10, #43691
	mul	x9, x9, x10
	cmp	x9, x1
	b.hs	LBB46_2
; %bb.1:
	sub	x1, x1, x9
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	b	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE8__appendEm
LBB46_2:
	b.ls	LBB46_21
; %bb.3:
	mov	w9, #24
	madd	x21, x1, x9, x8
	cmp	x20, x21
	b.eq	LBB46_20
; %bb.4:
	mov	x22, x20
	b	LBB46_8
LBB46_5:                                ;   in Loop: Header=BB46_8 Depth=1
	ldr	x0, [x22]
LBB46_6:                                ;   in Loop: Header=BB46_8 Depth=1
	stur	x23, [x20, #-16]
	bl	__ZdlPv
LBB46_7:                                ;   in Loop: Header=BB46_8 Depth=1
	mov	x20, x22
	cmp	x22, x21
	b.eq	LBB46_20
LBB46_8:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB46_14 Depth 2
                                        ;       Child Loop BB46_18 Depth 3
	ldr	x23, [x22, #-24]!
	cbz	x23, LBB46_7
; %bb.9:                                ;   in Loop: Header=BB46_8 Depth=1
	ldur	x25, [x20, #-16]
	mov	x0, x23
	cmp	x25, x23
	b.eq	LBB46_6
; %bb.10:                               ;   in Loop: Header=BB46_8 Depth=1
	mov	x24, x25
	b	LBB46_14
LBB46_11:                               ;   in Loop: Header=BB46_14 Depth=2
	ldr	x0, [x24]
LBB46_12:                               ;   in Loop: Header=BB46_14 Depth=2
	stur	x26, [x25, #-16]
	bl	__ZdlPv
LBB46_13:                               ;   in Loop: Header=BB46_14 Depth=2
	mov	x25, x24
	cmp	x24, x23
	b.eq	LBB46_5
LBB46_14:                               ;   Parent Loop BB46_8 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB46_18 Depth 3
	ldr	x26, [x24, #-24]!
	cbz	x26, LBB46_13
; %bb.15:                               ;   in Loop: Header=BB46_14 Depth=2
	ldur	x8, [x25, #-16]
	mov	x0, x26
	cmp	x8, x26
	b.eq	LBB46_12
; %bb.16:                               ;   in Loop: Header=BB46_14 Depth=2
	mov	x27, x8
	b	LBB46_18
LBB46_17:                               ;   in Loop: Header=BB46_18 Depth=3
	mov	x8, x27
	cmp	x27, x26
	b.eq	LBB46_11
LBB46_18:                               ;   Parent Loop BB46_8 Depth=1
                                        ;     Parent Loop BB46_14 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x0, [x27, #-24]!
	cbz	x0, LBB46_17
; %bb.19:                               ;   in Loop: Header=BB46_18 Depth=3
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB46_17
LBB46_20:
	str	x21, [x19, #8]
LBB46_21:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE8__appendEm ; -- Begin function _ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE8__appendEm
	.globl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE8__appendEm
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE8__appendEm
	.p2align	2
__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE8__appendEm: ; @_ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE8__appendEm
	.cfi_startproc
; %bb.0:
	sub	sp, sp, #128
	.cfi_def_cfa_offset 128
	stp	x26, x25, [sp, #48]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #64]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #80]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #96]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #112]            ; 16-byte Folded Spill
	add	x29, sp, #112
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x22, x1
	mov	x19, x0
	mov	x8, x0
	ldr	x23, [x8, #16]!
	ldur	x20, [x8, #-8]
	sub	x9, x23, x20
	asr	x9, x9, #3
	mov	x10, #-6148914691236517206
	movk	x10, #43691
	mul	x9, x9, x10
	cmp	x9, x1
	b.hs	LBB47_5
; %bb.1:
	mov	x9, #-6148914691236517206
	movk	x9, #2730, lsl #48
	ldr	x24, [x19]
	sub	x11, x20, x24
	asr	x11, x11, #3
	mul	x21, x11, x10
	add	x10, x21, x22
	cmp	x10, x9
	b.hi	LBB47_15
; %bb.2:
	sub	x11, x23, x24
	asr	x11, x11, #3
	mov	x26, #-6148914691236517206
	movk	x26, #43691
	mul	x11, x11, x26
	lsl	x12, x11, #1
	cmp	x12, x10
	csel	x10, x12, x10, hi
	mov	x12, #6148914691236517205
	movk	x12, #1365, lsl #48
	cmp	x11, x12
	csel	x25, x10, x9, lo
	str	x8, [sp, #40]
	cbz	x25, LBB47_8
; %bb.3:
	cmp	x25, x9
	b.hi	LBB47_16
; %bb.4:
	add	x8, x25, x25, lsl #1
	lsl	x0, x8, #3
	bl	__Znwm
	b	LBB47_9
LBB47_5:
	cbz	x22, LBB47_7
; %bb.6:
	mov	w8, #24
	mov	x9, #-24
	madd	x9, x22, x8, x9
	mov	x10, #-6148914691236517206
	movk	x10, #43691
	umulh	x9, x9, x10
	lsr	x9, x9, #4
	mov	x10, #24
	madd	x21, x9, x8, x10
	mov	x0, x20
	mov	x1, x21
	bl	_bzero
	add	x20, x21, x20
LBB47_7:
	str	x20, [x19, #8]
	b	LBB47_14
LBB47_8:
	mov	x0, #0
LBB47_9:
	mov	w8, #24
	madd	x21, x21, x8, x0
	madd	x25, x25, x8, x0
	str	x25, [sp, #32]
	mov	x9, #-24
	madd	x9, x22, x8, x9
	umulh	x9, x9, x26
	lsr	x9, x9, #4
	mov	x10, #24
	madd	x22, x9, x8, x10
	mov	x0, x21
	mov	x1, x22
	bl	_bzero
	add	x8, x22, x21
	str	x8, [sp, #24]
	cmp	x20, x24
	b.eq	LBB47_12
LBB47_10:                               ; =>This Inner Loop Header: Depth=1
	mov	x8, x21
	stp	xzr, xzr, [x21, #-16]
	ldr	x9, [x20, #-24]!
	str	x9, [x21, #-24]!
	ldr	x9, [x20, #8]
	stur	x9, [x8, #-16]
	ldr	x9, [x20, #16]
	stur	x9, [x8, #-8]
	stp	xzr, xzr, [x20]
	str	xzr, [x20, #16]
	cmp	x20, x24
	b.ne	LBB47_10
; %bb.11:
	ldp	x9, x20, [x19]
	ldr	x23, [x19, #16]
	ldp	x8, x25, [sp, #24]
	b	LBB47_13
LBB47_12:
	mov	x9, x20
LBB47_13:
	stp	x21, x8, [x19]
	str	x25, [x19, #16]
	stp	x20, x23, [sp, #24]
	stp	x9, x9, [sp, #8]
	add	x0, sp, #8
	bl	__ZNSt3__114__split_bufferINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEERNS2_IS8_EEED2Ev
LBB47_14:
	ldp	x29, x30, [sp, #112]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #96]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #80]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #64]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #128
	ret
LBB47_15:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE20__throw_length_errorB8ue170006Ev
LBB47_16:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNKSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh161:
	adrp	x0, l_.str.13@PAGE
Lloh162:
	add	x0, x0, l_.str.13@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh161, Lloh162
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__114__split_bufferINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEERNS2_IS8_EEED2Ev ; -- Begin function _ZNSt3__114__split_bufferINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEERNS2_IS8_EEED2Ev
	.globl	__ZNSt3__114__split_bufferINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEERNS2_IS8_EEED2Ev
	.weak_def_can_be_hidden	__ZNSt3__114__split_bufferINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEERNS2_IS8_EEED2Ev
	.p2align	2
__ZNSt3__114__split_bufferINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEERNS2_IS8_EEED2Ev: ; @_ZNSt3__114__split_bufferINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEERNS2_IS8_EEED2Ev
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x19, x0
	ldp	x20, x21, [x0, #8]
	cmp	x21, x20
	b.eq	LBB49_17
; %bb.1:
	mov	x22, x21
	b	LBB49_5
LBB49_2:                                ;   in Loop: Header=BB49_5 Depth=1
	ldr	x0, [x22]
LBB49_3:                                ;   in Loop: Header=BB49_5 Depth=1
	stur	x23, [x21, #-16]
	bl	__ZdlPv
	ldr	x22, [x19, #16]
LBB49_4:                                ;   in Loop: Header=BB49_5 Depth=1
	mov	x21, x22
	cmp	x22, x20
	b.eq	LBB49_17
LBB49_5:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB49_11 Depth 2
                                        ;       Child Loop BB49_15 Depth 3
	ldr	x23, [x22, #-24]!
	str	x22, [x19, #16]
	cbz	x23, LBB49_4
; %bb.6:                                ;   in Loop: Header=BB49_5 Depth=1
	ldur	x25, [x21, #-16]
	mov	x0, x23
	cmp	x25, x23
	b.eq	LBB49_3
; %bb.7:                                ;   in Loop: Header=BB49_5 Depth=1
	mov	x24, x25
	b	LBB49_11
LBB49_8:                                ;   in Loop: Header=BB49_11 Depth=2
	ldr	x0, [x24]
LBB49_9:                                ;   in Loop: Header=BB49_11 Depth=2
	stur	x26, [x25, #-16]
	bl	__ZdlPv
LBB49_10:                               ;   in Loop: Header=BB49_11 Depth=2
	mov	x25, x24
	cmp	x24, x23
	b.eq	LBB49_2
LBB49_11:                               ;   Parent Loop BB49_5 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB49_15 Depth 3
	ldr	x26, [x24, #-24]!
	cbz	x26, LBB49_10
; %bb.12:                               ;   in Loop: Header=BB49_11 Depth=2
	ldur	x8, [x25, #-16]
	mov	x0, x26
	cmp	x8, x26
	b.eq	LBB49_9
; %bb.13:                               ;   in Loop: Header=BB49_11 Depth=2
	mov	x27, x8
	b	LBB49_15
LBB49_14:                               ;   in Loop: Header=BB49_15 Depth=3
	mov	x8, x27
	cmp	x27, x26
	b.eq	LBB49_8
LBB49_15:                               ;   Parent Loop BB49_5 Depth=1
                                        ;     Parent Loop BB49_11 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x0, [x27, #-24]!
	cbz	x0, LBB49_14
; %bb.16:                               ;   in Loop: Header=BB49_15 Depth=3
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB49_14
LBB49_17:
	ldr	x0, [x19]
	cbz	x0, LBB49_19
; %bb.18:
	bl	__ZdlPv
LBB49_19:
	mov	x0, x19
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE8__appendEm ; -- Begin function _ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE8__appendEm
	.globl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE8__appendEm
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE8__appendEm
	.p2align	2
__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE8__appendEm: ; @_ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE8__appendEm
	.cfi_startproc
; %bb.0:
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x21, x1
	mov	x20, x0
	ldp	x19, x9, [x0, #8]
	sub	x8, x9, x19
	asr	x8, x8, #3
	mov	x10, #-6148914691236517206
	movk	x10, #43691
	mul	x8, x8, x10
	cmp	x8, x1
	b.hs	LBB50_5
; %bb.1:
	mov	x8, #-6148914691236517206
	movk	x8, #2730, lsl #48
	ldr	x23, [x20]
	sub	x11, x19, x23
	asr	x11, x11, #3
	mul	x22, x11, x10
	add	x10, x22, x21
	cmp	x10, x8
	b.hi	LBB50_27
; %bb.2:
	sub	x9, x9, x23
	asr	x9, x9, #3
	mov	x25, #-6148914691236517206
	movk	x25, #43691
	mul	x9, x9, x25
	lsl	x11, x9, #1
	cmp	x11, x10
	csel	x10, x11, x10, hi
	mov	x11, #6148914691236517205
	movk	x11, #1365, lsl #48
	cmp	x9, x11
	csel	x24, x10, x8, lo
	cbz	x24, LBB50_8
; %bb.3:
	cmp	x24, x8
	b.hi	LBB50_28
; %bb.4:
	add	x8, x24, x24, lsl #1
	lsl	x0, x8, #3
	bl	__Znwm
	b	LBB50_9
LBB50_5:
	cbz	x21, LBB50_7
; %bb.6:
	mov	w8, #24
	mov	x9, #-24
	madd	x9, x21, x8, x9
	mov	x10, #-6148914691236517206
	movk	x10, #43691
	umulh	x9, x9, x10
	lsr	x9, x9, #4
	mov	x10, #24
	madd	x21, x9, x8, x10
	mov	x0, x19
	mov	x1, x21
	bl	_bzero
	add	x19, x21, x19
LBB50_7:
	str	x19, [x20, #8]
	b	LBB50_26
LBB50_8:
	mov	x0, #0
LBB50_9:
	mov	w8, #24
	madd	x22, x22, x8, x0
	madd	x24, x24, x8, x0
	mov	x9, #-24
	madd	x9, x21, x8, x9
	umulh	x9, x9, x25
	lsr	x9, x9, #4
	mov	x10, #24
	madd	x21, x9, x8, x10
	mov	x0, x22
	mov	x1, x21
	bl	_bzero
	add	x8, x21, x22
	cmp	x19, x23
	b.eq	LBB50_25
LBB50_10:                               ; =>This Inner Loop Header: Depth=1
	mov	x9, x22
	stp	xzr, xzr, [x22, #-16]
	ldr	x10, [x19, #-24]!
	str	x10, [x22, #-24]!
	ldr	x10, [x19, #8]
	stur	x10, [x9, #-16]
	ldr	x10, [x19, #16]
	stur	x10, [x9, #-8]
	stp	xzr, xzr, [x19]
	str	xzr, [x19, #16]
	cmp	x19, x23
	b.ne	LBB50_10
; %bb.11:
	ldp	x21, x19, [x20]
	stp	x22, x8, [x20]
	str	x24, [x20, #16]
	cmp	x19, x21
	b.eq	LBB50_23
; %bb.12:
	mov	x20, x19
	b	LBB50_16
LBB50_13:                               ;   in Loop: Header=BB50_16 Depth=1
	ldr	x0, [x20]
LBB50_14:                               ;   in Loop: Header=BB50_16 Depth=1
	stur	x22, [x19, #-16]
	bl	__ZdlPv
LBB50_15:                               ;   in Loop: Header=BB50_16 Depth=1
	mov	x19, x20
	cmp	x20, x21
	b.eq	LBB50_22
LBB50_16:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB50_20 Depth 2
	ldr	x22, [x20, #-24]!
	cbz	x22, LBB50_15
; %bb.17:                               ;   in Loop: Header=BB50_16 Depth=1
	ldur	x8, [x19, #-16]
	mov	x0, x22
	cmp	x8, x22
	b.eq	LBB50_14
; %bb.18:                               ;   in Loop: Header=BB50_16 Depth=1
	mov	x23, x8
	b	LBB50_20
LBB50_19:                               ;   in Loop: Header=BB50_20 Depth=2
	mov	x8, x23
	cmp	x23, x22
	b.eq	LBB50_13
LBB50_20:                               ;   Parent Loop BB50_16 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x23, #-24]!
	cbz	x0, LBB50_19
; %bb.21:                               ;   in Loop: Header=BB50_20 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB50_19
LBB50_22:
	mov	x19, x21
LBB50_23:
	cbz	x19, LBB50_26
LBB50_24:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	b	__ZdlPv
LBB50_25:
	stp	x22, x8, [x20]
	str	x24, [x20, #16]
	cbnz	x19, LBB50_24
LBB50_26:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	ret
LBB50_27:
	mov	x0, x20
	bl	__ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev
LBB50_28:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEm ; -- Begin function _ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEm
	.globl	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEm
	.weak_def_can_be_hidden	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEm
	.p2align	2
__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEm: ; @_ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEm
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x23, x1
	mov	x19, x0
	ldp	x26, x8, [x0, #8]
	mov	x20, x26
	sub	x9, x8, x26
	cmp	x1, x9, asr #3
	b.ls	LBB51_5
; %bb.1:
	ldr	x21, [x19]
	sub	x28, x26, x21
	asr	x27, x28, #3
	add	x9, x27, x23
	lsr	x10, x9, #61
	cbnz	x10, LBB51_19
; %bb.2:
	mov	x10, #9223372036854775800
	sub	x8, x8, x21
	asr	x11, x8, #2
	cmp	x11, x9
	csel	x9, x11, x9, hi
	cmp	x8, x10
	mov	x8, #2305843009213693951
	csel	x25, x9, x8, lo
	cbz	x25, LBB51_8
; %bb.3:
	lsr	x8, x25, #61
	cbnz	x8, LBB51_20
; %bb.4:
	lsl	x0, x25, #3
	bl	__Znwm
	mov	x24, x0
	b	LBB51_9
LBB51_5:
	cbz	x23, LBB51_7
; %bb.6:
	lsl	x21, x23, #3
	mov	x0, x20
	mov	x1, x21
	bl	_bzero
	add	x20, x26, x21
LBB51_7:
	str	x20, [x19, #8]
	b	LBB51_18
LBB51_8:
	mov	x24, #0
LBB51_9:
	add	x22, x24, x27, lsl #3
	lsl	x23, x23, #3
	add	x25, x24, x25, lsl #3
	mov	x0, x22
	mov	x1, x23
	bl	_bzero
	add	x8, x22, x23
	subs	x9, x26, x21
	b.eq	LBB51_16
; %bb.10:
	sub	x9, x9, #8
	cmp	x9, #88
	b.lo	LBB51_15
; %bb.11:
	sub	x10, x26, x24
	sub	x10, x10, x28
	cmp	x10, #64
	b.lo	LBB51_15
; %bb.12:
	lsr	x9, x9, #3
	add	x9, x9, #1
	and	x10, x9, #0x3ffffffffffffff8
	lsl	x11, x10, #3
	sub	x20, x26, x11
	sub	x22, x22, x11
	sub	x11, x26, #32
	add	x12, x24, x27, lsl #3
	sub	x12, x12, #32
	mov	x13, x10
LBB51_13:                               ; =>This Inner Loop Header: Depth=1
	ldp	q1, q0, [x11]
	ldp	q3, q2, [x11, #-32]
	stp	q1, q0, [x12]
	stp	q3, q2, [x12, #-32]
	sub	x11, x11, #64
	sub	x12, x12, #64
	sub	x13, x13, #8
	cbnz	x13, LBB51_13
; %bb.14:
	cmp	x9, x10
	b.eq	LBB51_16
LBB51_15:                               ; =>This Inner Loop Header: Depth=1
	ldr	d0, [x20, #-8]!
	str	d0, [x22, #-8]!
	cmp	x20, x21
	b.ne	LBB51_15
LBB51_16:
	stp	x22, x8, [x19]
	str	x25, [x19, #16]
	cbz	x21, LBB51_18
; %bb.17:
	mov	x0, x21
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	b	__ZdlPv
LBB51_18:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
LBB51_19:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
LBB51_20:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEmRKd ; -- Begin function _ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEmRKd
	.globl	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEmRKd
	.weak_def_can_be_hidden	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEmRKd
	.p2align	2
__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEmRKd: ; @_ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEmRKd
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x21, x2
	mov	x22, x1
	mov	x19, x0
	ldp	x24, x8, [x0, #8]
	mov	x23, x24
	sub	x9, x8, x24
	cmp	x1, x9, asr #3
	b.ls	LBB52_5
; %bb.1:
	ldr	x20, [x19]
	sub	x26, x24, x20
	asr	x25, x26, #3
	add	x9, x25, x22
	lsr	x10, x9, #61
	cbnz	x10, LBB52_33
; %bb.2:
	mov	x10, #9223372036854775800
	sub	x8, x8, x20
	asr	x11, x8, #2
	cmp	x11, x9
	csel	x9, x11, x9, hi
	cmp	x8, x10
	mov	x8, #2305843009213693951
	csel	x27, x9, x8, lo
	cbz	x27, LBB52_15
; %bb.3:
	lsr	x8, x27, #61
	cbnz	x8, LBB52_34
; %bb.4:
	lsl	x0, x27, #3
	bl	__Znwm
	b	LBB52_16
LBB52_5:
	cbz	x22, LBB52_14
; %bb.6:
	add	x8, x24, x22, lsl #3
	sub	x9, x22, #1
	and	x9, x9, #0x1fffffffffffffff
	cmp	x9, #15
	b.lo	LBB52_12
; %bb.7:
	add	x10, x21, #8
	cmp	x24, x10
	b.hs	LBB52_9
; %bb.8:
	add	x10, x24, x22, lsl #3
	cmp	x10, x21
	b.hi	LBB52_12
LBB52_9:
	add	x9, x9, #1
	and	x10, x9, #0x3ffffffffffffff8
	add	x23, x24, x10, lsl #3
	ldr	d0, [x21]
	dup.2d	v0, v0[0]
	add	x11, x24, #32
	mov	x12, x10
LBB52_10:                               ; =>This Inner Loop Header: Depth=1
	stp	q0, q0, [x11, #-32]
	stp	q0, q0, [x11], #64
	subs	x12, x12, #8
	b.ne	LBB52_10
; %bb.11:
	cmp	x9, x10
	b.eq	LBB52_13
LBB52_12:                               ; =>This Inner Loop Header: Depth=1
	ldr	d0, [x21]
	str	d0, [x23], #8
	cmp	x23, x8
	b.ne	LBB52_12
LBB52_13:
	mov	x23, x8
LBB52_14:
	str	x23, [x19, #8]
	b	LBB52_32
LBB52_15:
	mov	x0, #0
LBB52_16:
	add	x8, x0, x25, lsl #3
	add	x9, x8, x22, lsl #3
	sub	x10, x22, #1
	and	x11, x10, #0x1fffffffffffffff
	mov	x10, x8
	cmp	x11, #19
	b.lo	LBB52_22
; %bb.17:
	add	x10, x21, #8
	cmp	x8, x10
	b.hs	LBB52_19
; %bb.18:
	add	x10, x26, x22, lsl #3
	add	x10, x0, x10
	cmp	x10, x21
	mov	x10, x8
	b.hi	LBB52_22
LBB52_19:
	add	x11, x11, #1
	and	x12, x11, #0x3ffffffffffffff8
	add	x10, x8, x12, lsl #3
	ldr	d0, [x21]
	dup.2d	v0, v0[0]
	add	x13, x0, x25, lsl #3
	add	x13, x13, #32
	mov	x14, x12
LBB52_20:                               ; =>This Inner Loop Header: Depth=1
	stp	q0, q0, [x13, #-32]
	stp	q0, q0, [x13], #64
	subs	x14, x14, #8
	b.ne	LBB52_20
; %bb.21:
	cmp	x11, x12
	b.eq	LBB52_23
LBB52_22:                               ; =>This Inner Loop Header: Depth=1
	ldr	d0, [x21]
	str	d0, [x10], #8
	cmp	x10, x9
	b.ne	LBB52_22
LBB52_23:
	add	x10, x0, x27, lsl #3
	subs	x11, x24, x20
	b.eq	LBB52_30
; %bb.24:
	sub	x11, x11, #8
	cmp	x11, #88
	b.lo	LBB52_29
; %bb.25:
	add	x12, x26, x0
	sub	x12, x24, x12
	cmp	x12, #64
	b.lo	LBB52_29
; %bb.26:
	lsr	x11, x11, #3
	add	x11, x11, #1
	and	x12, x11, #0x3ffffffffffffff8
	lsl	x13, x12, #3
	sub	x23, x24, x13
	sub	x8, x8, x13
	sub	x13, x24, #32
	add	x14, x0, x25, lsl #3
	sub	x14, x14, #32
	mov	x15, x12
LBB52_27:                               ; =>This Inner Loop Header: Depth=1
	ldp	q1, q0, [x13]
	ldp	q3, q2, [x13, #-32]
	stp	q1, q0, [x14]
	stp	q3, q2, [x14, #-32]
	sub	x13, x13, #64
	sub	x14, x14, #64
	sub	x15, x15, #8
	cbnz	x15, LBB52_27
; %bb.28:
	cmp	x11, x12
	b.eq	LBB52_30
LBB52_29:                               ; =>This Inner Loop Header: Depth=1
	ldr	d0, [x23, #-8]!
	str	d0, [x8, #-8]!
	cmp	x23, x20
	b.ne	LBB52_29
LBB52_30:
	stp	x8, x9, [x19]
	str	x10, [x19, #16]
	cbz	x20, LBB52_32
; %bb.31:
	mov	x0, x20
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	b	__ZdlPv
LBB52_32:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
LBB52_33:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
LBB52_34:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev ; -- Begin function _ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	.globl	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	.p2align	2
__ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev: ; @_ZNSt3__16vectorINS0_INS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEENS1_IS7_EEE16__destroy_vectorclB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	ldr	x20, [x0]
	ldr	x21, [x20]
	cbz	x21, LBB53_18
; %bb.1:
	mov	x19, x0
	ldr	x23, [x20, #8]
	mov	x0, x21
	cmp	x23, x21
	b.eq	LBB53_20
; %bb.2:
	mov	x22, x23
	b	LBB53_6
LBB53_3:                                ;   in Loop: Header=BB53_6 Depth=1
	ldr	x0, [x22]
LBB53_4:                                ;   in Loop: Header=BB53_6 Depth=1
	stur	x24, [x23, #-16]
	bl	__ZdlPv
LBB53_5:                                ;   in Loop: Header=BB53_6 Depth=1
	mov	x23, x22
	cmp	x22, x21
	b.eq	LBB53_19
LBB53_6:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB53_12 Depth 2
                                        ;       Child Loop BB53_16 Depth 3
	ldr	x24, [x22, #-24]!
	cbz	x24, LBB53_5
; %bb.7:                                ;   in Loop: Header=BB53_6 Depth=1
	ldur	x26, [x23, #-16]
	mov	x0, x24
	cmp	x26, x24
	b.eq	LBB53_4
; %bb.8:                                ;   in Loop: Header=BB53_6 Depth=1
	mov	x25, x26
	b	LBB53_12
LBB53_9:                                ;   in Loop: Header=BB53_12 Depth=2
	ldr	x0, [x25]
LBB53_10:                               ;   in Loop: Header=BB53_12 Depth=2
	stur	x27, [x26, #-16]
	bl	__ZdlPv
LBB53_11:                               ;   in Loop: Header=BB53_12 Depth=2
	mov	x26, x25
	cmp	x25, x24
	b.eq	LBB53_3
LBB53_12:                               ;   Parent Loop BB53_6 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB53_16 Depth 3
	ldr	x27, [x25, #-24]!
	cbz	x27, LBB53_11
; %bb.13:                               ;   in Loop: Header=BB53_12 Depth=2
	ldur	x8, [x26, #-16]
	mov	x0, x27
	cmp	x8, x27
	b.eq	LBB53_10
; %bb.14:                               ;   in Loop: Header=BB53_12 Depth=2
	mov	x28, x8
	b	LBB53_16
LBB53_15:                               ;   in Loop: Header=BB53_16 Depth=3
	mov	x8, x28
	cmp	x28, x27
	b.eq	LBB53_9
LBB53_16:                               ;   Parent Loop BB53_6 Depth=1
                                        ;     Parent Loop BB53_12 Depth=2
                                        ; =>    This Inner Loop Header: Depth=3
	ldr	x0, [x28, #-24]!
	cbz	x0, LBB53_15
; %bb.17:                               ;   in Loop: Header=BB53_16 Depth=3
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB53_15
LBB53_18:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
LBB53_19:
	ldr	x8, [x19]
	ldr	x0, [x8]
LBB53_20:
	str	x21, [x20, #8]
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__16vectorIdNS_9allocatorIdEEE18__assign_with_sizeB8ue170006IPdS5_EEvT_T0_l ; -- Begin function _ZNSt3__16vectorIdNS_9allocatorIdEEE18__assign_with_sizeB8ue170006IPdS5_EEvT_T0_l
	.weak_def_can_be_hidden	__ZNSt3__16vectorIdNS_9allocatorIdEEE18__assign_with_sizeB8ue170006IPdS5_EEvT_T0_l
	.p2align	2
__ZNSt3__16vectorIdNS_9allocatorIdEEE18__assign_with_sizeB8ue170006IPdS5_EEvT_T0_l: ; @_ZNSt3__16vectorIdNS_9allocatorIdEEE18__assign_with_sizeB8ue170006IPdS5_EEvT_T0_l
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x23, x3
	mov	x21, x2
	mov	x22, x1
	mov	x19, x0
	ldr	x8, [x0, #16]
	ldr	x20, [x0]
	sub	x9, x8, x20
	cmp	x3, x9, asr #3
	b.ls	LBB54_8
; %bb.1:
	cbz	x20, LBB54_3
; %bb.2:
	str	x20, [x19, #8]
	mov	x0, x20
	bl	__ZdlPv
	mov	x8, #0
	stp	xzr, xzr, [x19]
	str	xzr, [x19, #16]
LBB54_3:
	lsr	x9, x23, #61
	cbnz	x9, LBB54_17
; %bb.4:
	asr	x9, x8, #2
	cmp	x9, x23
	csel	x9, x9, x23, hi
	mov	x10, #9223372036854775800
	mov	x11, #2305843009213693951
	cmp	x8, x10
	csel	x8, x9, x11, lo
	lsr	x9, x8, #61
	cbnz	x9, LBB54_17
; %bb.5:
	lsl	x23, x8, #3
	mov	x0, x23
	bl	__Znwm
	mov	x20, x0
	str	x0, [x19]
	mov	x24, x19
	str	x0, [x24, #8]!
	add	x8, x0, x23
	str	x8, [x19, #16]
	subs	x21, x21, x22
	b.eq	LBB54_7
; %bb.6:
	mov	x0, x20
	mov	x1, x22
	mov	x2, x21
	bl	_memcpy
LBB54_7:
	mov	x19, x24
	b	LBB54_16
LBB54_8:
	ldr	x8, [x19, #8]!
	sub	x2, x8, x20
	asr	x9, x2, #3
	cmp	x9, x23
	b.hs	LBB54_13
; %bb.9:
	add	x23, x22, x9, lsl #3
	cmp	x8, x20
	b.eq	LBB54_11
; %bb.10:
	mov	x0, x20
	mov	x1, x22
	bl	_memmove
	ldr	x20, [x19]
LBB54_11:
	subs	x21, x21, x23
	b.eq	LBB54_16
; %bb.12:
	mov	x0, x20
	mov	x1, x23
	b	LBB54_15
LBB54_13:
	subs	x21, x21, x22
	b.eq	LBB54_16
; %bb.14:
	mov	x0, x20
	mov	x1, x22
LBB54_15:
	mov	x2, x21
	bl	_memmove
LBB54_16:
	add	x8, x20, x21
	str	x8, [x19]
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB54_17:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_ ; -- Begin function _ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_
	.globl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_
	.p2align	2
__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_: ; @_ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_
Lfunc_begin22:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception22
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x0
	stp	xzr, xzr, [x0]
	str	xzr, [x0, #16]
	cbz	x1, LBB55_7
; %bb.1:
	mov	x8, #-6148914691236517206
	movk	x8, #43691
	movk	x8, #2730, lsl #48
	cmp	x1, x8
	b.hs	LBB55_8
; %bb.2:
	mov	x20, x2
	add	x8, x1, x1, lsl #1
	lsl	x21, x8, #3
Ltmp569:
	mov	x0, x21
	bl	__Znwm
Ltmp570:
; %bb.3:
	mov	x22, x0
	stp	x0, x0, [x19]
	add	x23, x0, x21
	str	x23, [x19, #16]
LBB55_4:                                ; =>This Inner Loop Header: Depth=1
Ltmp571:
	mov	x0, x22
	mov	x1, x20
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
Ltmp572:
; %bb.5:                                ;   in Loop: Header=BB55_4 Depth=1
	add	x22, x22, #24
	subs	x21, x21, #24
	b.ne	LBB55_4
; %bb.6:
	str	x23, [x19, #8]
LBB55_7:
	mov	x0, x19
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB55_8:
Ltmp574:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev
Ltmp575:
; %bb.9:
	brk	#0x1
LBB55_10:
Ltmp576:
	mov	x20, x0
	b	LBB55_12
LBB55_11:
Ltmp573:
	mov	x20, x0
	str	x22, [x19, #8]
LBB55_12:
	ldr	x1, [x19]
	cbz	x1, LBB55_14
; %bb.13:
	add	x0, x19, #8
	mov	x2, x19
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_.cold.1
LBB55_14:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end22:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table55:
Lexception22:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end22-Lcst_begin22
Lcst_begin22:
	.uleb128 Ltmp569-Lfunc_begin22          ; >> Call Site 1 <<
	.uleb128 Ltmp570-Ltmp569                ;   Call between Ltmp569 and Ltmp570
	.uleb128 Ltmp576-Lfunc_begin22          ;     jumps to Ltmp576
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp571-Lfunc_begin22          ; >> Call Site 2 <<
	.uleb128 Ltmp572-Ltmp571                ;   Call between Ltmp571 and Ltmp572
	.uleb128 Ltmp573-Lfunc_begin22          ;     jumps to Ltmp573
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp574-Lfunc_begin22          ; >> Call Site 3 <<
	.uleb128 Ltmp575-Ltmp574                ;   Call between Ltmp574 and Ltmp575
	.uleb128 Ltmp576-Lfunc_begin22          ;     jumps to Ltmp576
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp575-Lfunc_begin22          ; >> Call Site 4 <<
	.uleb128 Lfunc_end22-Ltmp575            ;   Call between Ltmp575 and Lfunc_end22
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end22:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEE16__destroy_vectorEED1B8ue170006Ev ; -- Begin function _ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEE16__destroy_vectorEED1B8ue170006Ev
	.globl	__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEE16__destroy_vectorEED1B8ue170006Ev
	.weak_def_can_be_hidden	__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEE16__destroy_vectorEED1B8ue170006Ev
	.p2align	2
__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEE16__destroy_vectorEED1B8ue170006Ev: ; @_ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEE16__destroy_vectorEED1B8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x19, x0
	ldrb	w8, [x0, #8]
	cbnz	w8, LBB56_15
; %bb.1:
	ldr	x20, [x19]
	ldr	x21, [x20]
	cbz	x21, LBB56_15
; %bb.2:
	ldr	x23, [x20, #8]
	mov	x0, x21
	cmp	x23, x21
	b.eq	LBB56_14
; %bb.3:
	mov	x22, x23
	b	LBB56_7
LBB56_4:                                ;   in Loop: Header=BB56_7 Depth=1
	ldr	x0, [x22]
LBB56_5:                                ;   in Loop: Header=BB56_7 Depth=1
	stur	x24, [x23, #-16]
	bl	__ZdlPv
LBB56_6:                                ;   in Loop: Header=BB56_7 Depth=1
	mov	x23, x22
	cmp	x22, x21
	b.eq	LBB56_13
LBB56_7:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB56_11 Depth 2
	ldr	x24, [x22, #-24]!
	cbz	x24, LBB56_6
; %bb.8:                                ;   in Loop: Header=BB56_7 Depth=1
	ldur	x8, [x23, #-16]
	mov	x0, x24
	cmp	x8, x24
	b.eq	LBB56_5
; %bb.9:                                ;   in Loop: Header=BB56_7 Depth=1
	mov	x25, x8
	b	LBB56_11
LBB56_10:                               ;   in Loop: Header=BB56_11 Depth=2
	mov	x8, x25
	cmp	x25, x24
	b.eq	LBB56_4
LBB56_11:                               ;   Parent Loop BB56_7 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	x0, [x25, #-24]!
	cbz	x0, LBB56_10
; %bb.12:                               ;   in Loop: Header=BB56_11 Depth=2
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB56_10
LBB56_13:
	ldr	x8, [x19]
	ldr	x0, [x8]
LBB56_14:
	str	x21, [x20, #8]
	bl	__ZdlPv
LBB56_15:
	mov	x0, x19
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m ; -- Begin function _ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m
	.p2align	2
__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m: ; @_ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m
Lfunc_begin23:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception23
; %bb.0:
	sub	sp, sp, #80
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	str	x0, [sp]
	strb	wzr, [sp, #8]
	cbz	x3, LBB57_9
; %bb.1:
	mov	x23, x3
	mov	x19, x0
	mov	x8, #-6148914691236517206
	movk	x8, #43691
	movk	x8, #2730, lsl #48
	cmp	x3, x8
	b.hs	LBB57_10
; %bb.2:
	mov	x21, x2
	mov	x22, x1
	add	x8, x23, x23, lsl #1
	lsl	x0, x8, #3
Ltmp577:
	bl	__Znwm
Ltmp578:
; %bb.3:
	mov	x20, x0
	stp	x0, x0, [x19]
	mov	w8, #24
	madd	x8, x23, x8, x0
	str	x8, [x19, #16]
	cmp	x22, x21
	b.eq	LBB57_8
; %bb.4:
	mov	x24, #0
LBB57_5:                                ; =>This Inner Loop Header: Depth=1
	add	x23, x20, x24
	add	x1, x22, x24
Ltmp579:
	mov	x0, x23
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_
Ltmp580:
; %bb.6:                                ;   in Loop: Header=BB57_5 Depth=1
	add	x24, x24, #24
	add	x8, x22, x24
	cmp	x8, x21
	b.ne	LBB57_5
; %bb.7:
	add	x20, x20, x24
LBB57_8:
	str	x20, [x19, #8]
LBB57_9:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #80
	ret
LBB57_10:
Ltmp582:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE20__throw_length_errorB8ue170006Ev
Ltmp583:
; %bb.11:
	brk	#0x1
LBB57_12:
Ltmp584:
	mov	x21, x0
	b	LBB57_16
LBB57_13:
Ltmp581:
	mov	x21, x0
	cmp	x23, x20
	b.eq	LBB57_15
; %bb.14:
	mov	x0, x23
	mov	x1, x20
	bl	__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m.cold.1
LBB57_15:
	str	x20, [x19, #8]
LBB57_16:
	mov	x0, sp
	bl	__ZNSt3__128__exception_guard_exceptionsINS_6vectorINS1_INS1_IdNS_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEE16__destroy_vectorEED1B8ue170006Ev
	mov	x0, x21
	bl	__Unwind_Resume
Lfunc_end23:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table57:
Lexception23:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end23-Lcst_begin23
Lcst_begin23:
	.uleb128 Ltmp577-Lfunc_begin23          ; >> Call Site 1 <<
	.uleb128 Ltmp578-Ltmp577                ;   Call between Ltmp577 and Ltmp578
	.uleb128 Ltmp584-Lfunc_begin23          ;     jumps to Ltmp584
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp579-Lfunc_begin23          ; >> Call Site 2 <<
	.uleb128 Ltmp580-Ltmp579                ;   Call between Ltmp579 and Ltmp580
	.uleb128 Ltmp581-Lfunc_begin23          ;     jumps to Ltmp581
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp582-Lfunc_begin23          ; >> Call Site 3 <<
	.uleb128 Ltmp583-Ltmp582                ;   Call between Ltmp582 and Ltmp583
	.uleb128 Ltmp584-Lfunc_begin23          ;     jumps to Ltmp584
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp583-Lfunc_begin23          ; >> Call Site 4 <<
	.uleb128 Lfunc_end23-Ltmp583            ;   Call between Ltmp583 and Lfunc_end23
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end23:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN4ReLUD1Ev                   ; -- Begin function _ZN4ReLUD1Ev
	.weak_def_can_be_hidden	__ZN4ReLUD1Ev
	.p2align	2
__ZN4ReLUD1Ev:                          ; @_ZN4ReLUD1Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh163:
	adrp	x8, __ZTV4ReLU@GOTPAGE
Lloh164:
	ldr	x8, [x8, __ZTV4ReLU@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #8]
	cbz	x0, LBB58_2
; %bb.1:
	str	x0, [x19, #16]
	bl	__ZdlPv
LBB58_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh163, Lloh164
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN4ReLUD0Ev                   ; -- Begin function _ZN4ReLUD0Ev
	.weak_def_can_be_hidden	__ZN4ReLUD0Ev
	.p2align	2
__ZN4ReLUD0Ev:                          ; @_ZN4ReLUD0Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh165:
	adrp	x8, __ZTV4ReLU@GOTPAGE
Lloh166:
	ldr	x8, [x8, __ZTV4ReLU@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #8]
	cbz	x0, LBB59_2
; %bb.1:
	str	x0, [x19, #16]
	bl	__ZdlPv
LBB59_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	b	__ZdlPv
	.loh AdrpLdrGot	Lloh165, Lloh166
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN4ReLU7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE ; -- Begin function _ZN4ReLU7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.weak_def_can_be_hidden	__ZN4ReLU7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.p2align	2
__ZN4ReLU7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE: ; @_ZN4ReLU7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
Lfunc_begin24:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception24
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x22, x1
	mov	x20, x0
	mov	x19, x8
	mov	x21, x0
	ldp	x9, x11, [x21, #8]!
	ldp	x8, x10, [x1]
	sub	x10, x10, x8
	asr	x10, x10, #3
	sub	x11, x11, x9
	asr	x11, x11, #3
	subs	x1, x10, x11
	b.ls	LBB60_2
; %bb.1:
	mov	x0, x21
	bl	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEm
	ldr	x8, [x22]
	b	LBB60_4
LBB60_2:
	b.hs	LBB60_4
; %bb.3:
	add	x9, x9, x10, lsl #3
	str	x9, [x20, #16]
LBB60_4:
	ldr	x10, [x22, #8]
	cmp	x10, x8
	b.eq	LBB60_14
; %bb.5:
	mov	x9, #0
	sub	x10, x10, x8
	asr	x10, x10, #3
	ldr	x21, [x21]
	cmp	x10, #1
	csinc	x10, x10, xzr, hi
	cmp	x10, #8
	b.lo	LBB60_10
; %bb.6:
	sub	x11, x21, x8
	cmp	x11, #64
	b.lo	LBB60_10
; %bb.7:
	mov	x11, #0
	and	x9, x10, #0xfffffffffffffff8
	add	x12, x8, #32
	movi.2d	v0, #0000000000000000
	mov	x13, x9
LBB60_8:                                ; =>This Inner Loop Header: Depth=1
	add	x14, x12, x11
	ldp	q1, q2, [x14, #-32]
	ldp	q3, q4, [x14]
	fmaxnm.2d	v1, v1, v0
	fmaxnm.2d	v2, v2, v0
	fmaxnm.2d	v3, v3, v0
	fmaxnm.2d	v4, v4, v0
	add	x14, x21, x11
	stp	q1, q2, [x14]
	stp	q3, q4, [x14, #32]
	add	x11, x11, #64
	subs	x13, x13, #8
	b.ne	LBB60_8
; %bb.9:
	cmp	x10, x9
	b.eq	LBB60_12
LBB60_10:
	movi	d0, #0000000000000000
LBB60_11:                               ; =>This Inner Loop Header: Depth=1
	lsl	x11, x9, #3
	ldr	d1, [x8, x11]
	fmaxnm	d1, d1, d0
	str	d1, [x21, x11]
	add	x9, x9, #1
	cmp	x10, x9
	b.ne	LBB60_11
LBB60_12:
	stp	xzr, xzr, [x19]
	str	xzr, [x19, #16]
	ldr	x8, [x20, #16]
	subs	x20, x8, x21
	b.ne	LBB60_15
LBB60_13:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB60_14:
	ldr	x21, [x21]
	stp	xzr, xzr, [x19]
	str	xzr, [x19, #16]
	ldr	x8, [x20, #16]
	subs	x20, x8, x21
	b.eq	LBB60_13
LBB60_15:
	tbnz	x20, #63, LBB60_18
; %bb.16:
Ltmp585:
	mov	x0, x20
	bl	__Znwm
Ltmp586:
; %bb.17:
	asr	x8, x20, #3
	str	x0, [x19]
	add	x22, x0, x8, lsl #3
	str	x22, [x19, #16]
	mov	x1, x21
	mov	x2, x20
	bl	_memcpy
	str	x22, [x19, #8]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB60_18:
Ltmp587:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp588:
; %bb.19:
	brk	#0x1
LBB60_20:
Ltmp589:
	mov	x20, x0
	ldr	x0, [x19]
	cbz	x0, LBB60_22
; %bb.21:
	str	x0, [x19, #8]
	bl	__ZdlPv
LBB60_22:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end24:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table60:
Lexception24:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end24-Lcst_begin24
Lcst_begin24:
	.uleb128 Lfunc_begin24-Lfunc_begin24    ; >> Call Site 1 <<
	.uleb128 Ltmp585-Lfunc_begin24          ;   Call between Lfunc_begin24 and Ltmp585
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp585-Lfunc_begin24          ; >> Call Site 2 <<
	.uleb128 Ltmp586-Ltmp585                ;   Call between Ltmp585 and Ltmp586
	.uleb128 Ltmp589-Lfunc_begin24          ;     jumps to Ltmp589
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp586-Lfunc_begin24          ; >> Call Site 3 <<
	.uleb128 Ltmp587-Ltmp586                ;   Call between Ltmp586 and Ltmp587
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp587-Lfunc_begin24          ; >> Call Site 4 <<
	.uleb128 Ltmp588-Ltmp587                ;   Call between Ltmp587 and Ltmp588
	.uleb128 Ltmp589-Lfunc_begin24          ;     jumps to Ltmp589
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp588-Lfunc_begin24          ; >> Call Site 5 <<
	.uleb128 Lfunc_end24-Ltmp588            ;   Call between Ltmp588 and Lfunc_end24
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end24:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN4ReLU8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd ; -- Begin function _ZN4ReLU8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.weak_def_can_be_hidden	__ZN4ReLU8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.p2align	2
__ZN4ReLU8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd: ; @_ZN4ReLU8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
Lfunc_begin25:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception25
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x20, x8
	ldp	x23, x8, [x1]
	stp	xzr, xzr, [x20, #8]
	str	xzr, [x20]
	subs	x22, x8, x23
	b.eq	LBB61_7
; %bb.1:
	tbnz	x22, #63, LBB61_8
; %bb.2:
Ltmp590:
	mov	x21, x0
	mov	x0, x22
	bl	__Znwm
Ltmp591:
; %bb.3:
	mov	x19, x0
	asr	x24, x22, #3
	str	x0, [x20]
	add	x8, x0, x24, lsl #3
	str	x8, [x20, #16]
	mov	x1, x22
	bl	_bzero
	add	x8, x19, x22
	str	x8, [x20, #8]
	ldr	x8, [x21, #8]
	cmp	x24, #1
	csinc	x9, x24, xzr, hi
	b	LBB61_5
LBB61_4:                                ;   in Loop: Header=BB61_5 Depth=1
	str	d0, [x19], #8
	add	x8, x8, #8
	add	x23, x23, #8
	subs	x9, x9, #1
	b.eq	LBB61_7
LBB61_5:                                ; =>This Inner Loop Header: Depth=1
	ldr	d1, [x8]
	movi	d0, #0000000000000000
	fcmp	d1, #0.0
	b.le	LBB61_4
; %bb.6:                                ;   in Loop: Header=BB61_5 Depth=1
	ldr	d0, [x23]
	b	LBB61_4
LBB61_7:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB61_8:
Ltmp592:
	mov	x0, x20
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp593:
; %bb.9:
	brk	#0x1
LBB61_10:
Ltmp594:
	mov	x19, x0
	ldr	x0, [x20]
	cbz	x0, LBB61_12
; %bb.11:
	str	x0, [x20, #8]
	bl	__ZdlPv
LBB61_12:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end25:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table61:
Lexception25:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end25-Lcst_begin25
Lcst_begin25:
	.uleb128 Ltmp590-Lfunc_begin25          ; >> Call Site 1 <<
	.uleb128 Ltmp591-Ltmp590                ;   Call between Ltmp590 and Ltmp591
	.uleb128 Ltmp594-Lfunc_begin25          ;     jumps to Ltmp594
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp591-Lfunc_begin25          ; >> Call Site 2 <<
	.uleb128 Ltmp592-Ltmp591                ;   Call between Ltmp591 and Ltmp592
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp592-Lfunc_begin25          ; >> Call Site 3 <<
	.uleb128 Ltmp593-Ltmp592                ;   Call between Ltmp592 and Ltmp593
	.uleb128 Ltmp594-Lfunc_begin25          ;     jumps to Ltmp594
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp593-Lfunc_begin25          ; >> Call Site 4 <<
	.uleb128 Lfunc_end25-Ltmp593            ;   Call between Ltmp593 and Lfunc_end25
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end25:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN9MaxPool2DD1Ev              ; -- Begin function _ZN9MaxPool2DD1Ev
	.weak_def_can_be_hidden	__ZN9MaxPool2DD1Ev
	.p2align	2
__ZN9MaxPool2DD1Ev:                     ; @_ZN9MaxPool2DD1Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh167:
	adrp	x8, __ZTV9MaxPool2D@GOTPAGE
Lloh168:
	ldr	x8, [x8, __ZTV9MaxPool2D@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #72]
	cbz	x0, LBB62_2
; %bb.1:
	str	x0, [x19, #80]
	bl	__ZdlPv
LBB62_2:
	ldr	x0, [x19, #48]
	cbz	x0, LBB62_4
; %bb.3:
	str	x0, [x19, #56]
	bl	__ZdlPv
LBB62_4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh167, Lloh168
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN9MaxPool2DD0Ev              ; -- Begin function _ZN9MaxPool2DD0Ev
	.weak_def_can_be_hidden	__ZN9MaxPool2DD0Ev
	.p2align	2
__ZN9MaxPool2DD0Ev:                     ; @_ZN9MaxPool2DD0Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh169:
	adrp	x8, __ZTV9MaxPool2D@GOTPAGE
Lloh170:
	ldr	x8, [x8, __ZTV9MaxPool2D@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #72]
	cbz	x0, LBB63_2
; %bb.1:
	str	x0, [x19, #80]
	bl	__ZdlPv
LBB63_2:
	ldr	x0, [x19, #48]
	cbz	x0, LBB63_4
; %bb.3:
	str	x0, [x19, #56]
	bl	__ZdlPv
LBB63_4:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	b	__ZdlPv
	.loh AdrpLdrGot	Lloh169, Lloh170
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN9MaxPool2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE ; -- Begin function _ZN9MaxPool2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.weak_def_can_be_hidden	__ZN9MaxPool2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.p2align	2
__ZN9MaxPool2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE: ; @_ZN9MaxPool2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
Lfunc_begin26:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception26
; %bb.0:
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x20, x1
	mov	x21, x0
	mov	x19, x8
	add	x0, x0, #72
	cmp	x0, x1
	b.eq	LBB64_2
; %bb.1:
	ldp	x1, x2, [x20]
	sub	x8, x2, x1
	asr	x3, x8, #3
	bl	__ZNSt3__16vectorIdNS_9allocatorIdEEE18__assign_with_sizeB8ue170006IPdS5_EEvT_T0_l
LBB64_2:
	ldr	x24, [x21, #24]
	ldp	x8, x9, [x21, #96]
	mul	x8, x8, x24
	stp	xzr, xzr, [x19, #8]
	mul	x25, x8, x9
	str	xzr, [x19]
	cbz	x25, LBB64_8
; %bb.3:
	lsr	x8, x25, #61
	cbnz	x8, LBB64_36
; %bb.4:
	lsl	x22, x25, #3
Ltmp595:
	mov	x0, x22
	bl	__Znwm
Ltmp596:
; %bb.5:
	mov	x23, x0
	str	x0, [x19]
	add	x26, x0, x25, lsl #3
	str	x26, [x19, #16]
	mov	x1, x22
	bl	_bzero
	str	x26, [x19, #8]
	mov	x22, x21
	ldp	x8, x9, [x22, #48]!
	sub	x9, x9, x8
	asr	x9, x9, #3
	subs	x1, x25, x9
	b.ls	LBB64_9
LBB64_6:
Ltmp600:
	mov	x0, x22
	bl	__ZNSt3__16vectorImNS_9allocatorImEEE8__appendEm
Ltmp601:
; %bb.7:
	ldr	x24, [x21, #24]
	b	LBB64_11
LBB64_8:
	mov	x23, #0
	mov	x22, x21
	ldp	x8, x9, [x22, #48]!
	sub	x9, x9, x8
	asr	x9, x9, #3
	subs	x1, x25, x9
	b.hi	LBB64_6
LBB64_9:
	b.hs	LBB64_11
; %bb.10:
	add	x8, x8, x25, lsl #3
	str	x8, [x21, #56]
LBB64_11:
	cbz	x24, LBB64_35
; %bb.12:
	ldr	x12, [x21, #96]
	cbz	x12, LBB64_35
; %bb.13:
	mov	x8, #0
	mov	x9, x12
	b	LBB64_16
LBB64_14:                               ;   in Loop: Header=BB64_16 Depth=1
	ldr	x24, [x21, #24]
	mov	x9, x12
LBB64_15:                               ;   in Loop: Header=BB64_16 Depth=1
	add	x8, x8, #1
	cmp	x8, x24
	b.hs	LBB64_35
LBB64_16:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB64_21 Depth 2
                                        ;       Child Loop BB64_25 Depth 3
                                        ;         Child Loop BB64_28 Depth 4
                                        ;           Child Loop BB64_31 Depth 5
	cbz	x9, LBB64_15
; %bb.17:                               ;   in Loop: Header=BB64_16 Depth=1
	ldr	x11, [x21, #104]
	cbz	x11, LBB64_15
; %bb.18:                               ;   in Loop: Header=BB64_16 Depth=1
	mov	x9, #0
	ldr	x10, [x19]
	b	LBB64_21
LBB64_19:                               ;   in Loop: Header=BB64_21 Depth=2
	ldr	x12, [x21, #96]
LBB64_20:                               ;   in Loop: Header=BB64_21 Depth=2
	add	x9, x9, #1
	cmp	x9, x12
	b.hs	LBB64_14
LBB64_21:                               ;   Parent Loop BB64_16 Depth=1
                                        ; =>  This Loop Header: Depth=2
                                        ;       Child Loop BB64_25 Depth 3
                                        ;         Child Loop BB64_28 Depth 4
                                        ;           Child Loop BB64_31 Depth 5
	cbz	x11, LBB64_20
; %bb.22:                               ;   in Loop: Header=BB64_21 Depth=2
	mov	x12, #0
	ldr	x13, [x22]
	b	LBB64_25
LBB64_23:                               ;   in Loop: Header=BB64_25 Depth=3
	mov	x14, #0
	mov	x15, #-4503599627370497
	fmov	d0, x15
LBB64_24:                               ;   in Loop: Header=BB64_25 Depth=3
	ldr	x15, [x21, #96]
	madd	x15, x15, x8, x9
	madd	x11, x15, x11, x12
	lsl	x11, x11, #3
	str	d0, [x10, x11]
	str	x14, [x13, x11]
	add	x12, x12, #1
	ldr	x11, [x21, #104]
	cmp	x12, x11
	b.hs	LBB64_19
LBB64_25:                               ;   Parent Loop BB64_16 Depth=1
                                        ;     Parent Loop BB64_21 Depth=2
                                        ; =>    This Loop Header: Depth=3
                                        ;         Child Loop BB64_28 Depth 4
                                        ;           Child Loop BB64_31 Depth 5
	ldr	x15, [x21, #32]
	cbz	x15, LBB64_23
; %bb.26:                               ;   in Loop: Header=BB64_25 Depth=3
	mov	x16, #0
	mov	x14, #0
	ldr	x4, [x21, #40]
	mul	x17, x4, x9
	ldr	x0, [x21, #8]
	ldp	x1, x2, [x20]
	sub	x2, x2, x1
	asr	x2, x2, #3
	mul	x3, x9, x4
	madd	x3, x8, x0, x3
	mul	x4, x4, x12
	mov	x5, #-4503599627370497
	fmov	d0, x5
	lsl	x5, x3, #3
	b	LBB64_28
LBB64_27:                               ;   in Loop: Header=BB64_28 Depth=4
	add	x16, x16, #1
	add	x3, x3, #1
	add	x5, x5, #8
	cmp	x16, x15
	b.eq	LBB64_24
LBB64_28:                               ;   Parent Loop BB64_16 Depth=1
                                        ;     Parent Loop BB64_21 Depth=2
                                        ;       Parent Loop BB64_25 Depth=3
                                        ; =>      This Loop Header: Depth=4
                                        ;           Child Loop BB64_31 Depth 5
	add	x6, x16, x17
	cmp	x6, x0
	b.hs	LBB64_27
; %bb.29:                               ;   in Loop: Header=BB64_28 Depth=4
	ldr	x6, [x21, #16]
	mul	x7, x6, x3
	madd	x23, x6, x5, x1
	mov	x24, x4
	mov	x25, x15
	b	LBB64_31
LBB64_30:                               ;   in Loop: Header=BB64_31 Depth=5
	add	x24, x24, #1
	subs	x25, x25, #1
	b.eq	LBB64_27
LBB64_31:                               ;   Parent Loop BB64_16 Depth=1
                                        ;     Parent Loop BB64_21 Depth=2
                                        ;       Parent Loop BB64_25 Depth=3
                                        ;         Parent Loop BB64_28 Depth=4
                                        ; =>        This Inner Loop Header: Depth=5
	cmp	x24, x6
	b.hs	LBB64_30
; %bb.32:                               ;   in Loop: Header=BB64_31 Depth=5
	add	x26, x7, x24
	cmp	x26, x2
	b.hs	LBB64_30
; %bb.33:                               ;   in Loop: Header=BB64_31 Depth=5
	ldr	d1, [x23, x24, lsl #3]
	fcmp	d1, d0
	b.le	LBB64_30
; %bb.34:                               ;   in Loop: Header=BB64_31 Depth=5
	fmov	d0, d1
	mov	x14, x26
	b	LBB64_30
LBB64_35:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	ret
LBB64_36:
Ltmp597:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp598:
; %bb.37:
	brk	#0x1
LBB64_38:
Ltmp602:
	mov	x20, x0
	cbnz	x23, LBB64_40
	b	LBB64_41
LBB64_39:
Ltmp599:
	mov	x20, x0
	ldr	x23, [x19]
	cbz	x23, LBB64_41
LBB64_40:
	str	x23, [x19, #8]
	mov	x0, x23
	bl	__ZdlPv
LBB64_41:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end26:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table64:
Lexception26:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end26-Lcst_begin26
Lcst_begin26:
	.uleb128 Lfunc_begin26-Lfunc_begin26    ; >> Call Site 1 <<
	.uleb128 Ltmp595-Lfunc_begin26          ;   Call between Lfunc_begin26 and Ltmp595
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp595-Lfunc_begin26          ; >> Call Site 2 <<
	.uleb128 Ltmp596-Ltmp595                ;   Call between Ltmp595 and Ltmp596
	.uleb128 Ltmp599-Lfunc_begin26          ;     jumps to Ltmp599
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp596-Lfunc_begin26          ; >> Call Site 3 <<
	.uleb128 Ltmp600-Ltmp596                ;   Call between Ltmp596 and Ltmp600
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp600-Lfunc_begin26          ; >> Call Site 4 <<
	.uleb128 Ltmp601-Ltmp600                ;   Call between Ltmp600 and Ltmp601
	.uleb128 Ltmp602-Lfunc_begin26          ;     jumps to Ltmp602
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp597-Lfunc_begin26          ; >> Call Site 5 <<
	.uleb128 Ltmp598-Ltmp597                ;   Call between Ltmp597 and Ltmp598
	.uleb128 Ltmp599-Lfunc_begin26          ;     jumps to Ltmp599
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp598-Lfunc_begin26          ; >> Call Site 6 <<
	.uleb128 Lfunc_end26-Ltmp598            ;   Call between Ltmp598 and Lfunc_end26
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end26:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN9MaxPool2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd ; -- Begin function _ZN9MaxPool2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.weak_def_can_be_hidden	__ZN9MaxPool2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.p2align	2
__ZN9MaxPool2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd: ; @_ZN9MaxPool2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
Lfunc_begin27:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception27
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x22, x1
	mov	x20, x0
	mov	x21, x8
	ldp	x10, x8, [x0, #16]
	ldr	x9, [x0, #8]
	mul	x8, x9, x8
	stp	xzr, xzr, [x21, #8]
	mul	x24, x8, x10
	str	xzr, [x21]
	cbz	x24, LBB65_4
; %bb.1:
	lsr	x8, x24, #61
	cbnz	x8, LBB65_8
; %bb.2:
	lsl	x23, x24, #3
Ltmp603:
	mov	x0, x23
	bl	__Znwm
Ltmp604:
; %bb.3:
	mov	x19, x0
	str	x0, [x21]
	add	x24, x0, x24, lsl #3
	str	x24, [x21, #16]
	mov	x1, x23
	bl	_bzero
	str	x24, [x21, #8]
	ldp	x8, x9, [x22]
	subs	x9, x9, x8
	b.ne	LBB65_5
	b	LBB65_7
LBB65_4:
	mov	x19, #0
	ldp	x8, x9, [x22]
	subs	x9, x9, x8
	b.eq	LBB65_7
LBB65_5:
	asr	x10, x9, #3
	ldr	x9, [x20, #48]
	cmp	x10, #1
	csinc	x10, x10, xzr, hi
LBB65_6:                                ; =>This Inner Loop Header: Depth=1
	ldr	d0, [x8], #8
	ldr	x11, [x9], #8
	lsl	x11, x11, #3
	ldr	d1, [x19, x11]
	fadd	d0, d0, d1
	str	d0, [x19, x11]
	subs	x10, x10, #1
	b.ne	LBB65_6
LBB65_7:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
LBB65_8:
Ltmp605:
	mov	x0, x21
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp606:
; %bb.9:
	brk	#0x1
LBB65_10:
Ltmp607:
	mov	x19, x0
	ldr	x0, [x21]
	cbz	x0, LBB65_12
; %bb.11:
	str	x0, [x21, #8]
	bl	__ZdlPv
LBB65_12:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end27:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table65:
Lexception27:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end27-Lcst_begin27
Lcst_begin27:
	.uleb128 Ltmp603-Lfunc_begin27          ; >> Call Site 1 <<
	.uleb128 Ltmp604-Ltmp603                ;   Call between Ltmp603 and Ltmp604
	.uleb128 Ltmp607-Lfunc_begin27          ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp604-Lfunc_begin27          ; >> Call Site 2 <<
	.uleb128 Ltmp605-Ltmp604                ;   Call between Ltmp604 and Ltmp605
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp605-Lfunc_begin27          ; >> Call Site 3 <<
	.uleb128 Ltmp606-Ltmp605                ;   Call between Ltmp605 and Ltmp606
	.uleb128 Ltmp607-Lfunc_begin27          ;     jumps to Ltmp607
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp606-Lfunc_begin27          ; >> Call Site 4 <<
	.uleb128 Lfunc_end27-Ltmp606            ;   Call between Ltmp606 and Lfunc_end27
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end27:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__16vectorImNS_9allocatorImEEE8__appendEm ; -- Begin function _ZNSt3__16vectorImNS_9allocatorImEEE8__appendEm
	.globl	__ZNSt3__16vectorImNS_9allocatorImEEE8__appendEm
	.weak_def_can_be_hidden	__ZNSt3__16vectorImNS_9allocatorImEEE8__appendEm
	.p2align	2
__ZNSt3__16vectorImNS_9allocatorImEEE8__appendEm: ; @_ZNSt3__16vectorImNS_9allocatorImEEE8__appendEm
	.cfi_startproc
; %bb.0:
	stp	x28, x27, [sp, #-96]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x23, x1
	mov	x19, x0
	ldp	x26, x8, [x0, #8]
	mov	x20, x26
	sub	x9, x8, x26
	cmp	x1, x9, asr #3
	b.ls	LBB66_5
; %bb.1:
	ldr	x21, [x19]
	sub	x28, x26, x21
	asr	x27, x28, #3
	add	x9, x27, x23
	lsr	x10, x9, #61
	cbnz	x10, LBB66_19
; %bb.2:
	mov	x10, #9223372036854775800
	sub	x8, x8, x21
	asr	x11, x8, #2
	cmp	x11, x9
	csel	x9, x11, x9, hi
	cmp	x8, x10
	mov	x8, #2305843009213693951
	csel	x25, x9, x8, lo
	cbz	x25, LBB66_8
; %bb.3:
	lsr	x8, x25, #61
	cbnz	x8, LBB66_20
; %bb.4:
	lsl	x0, x25, #3
	bl	__Znwm
	mov	x24, x0
	b	LBB66_9
LBB66_5:
	cbz	x23, LBB66_7
; %bb.6:
	lsl	x21, x23, #3
	mov	x0, x20
	mov	x1, x21
	bl	_bzero
	add	x20, x26, x21
LBB66_7:
	str	x20, [x19, #8]
	b	LBB66_18
LBB66_8:
	mov	x24, #0
LBB66_9:
	add	x22, x24, x27, lsl #3
	lsl	x23, x23, #3
	add	x25, x24, x25, lsl #3
	mov	x0, x22
	mov	x1, x23
	bl	_bzero
	add	x8, x22, x23
	subs	x9, x26, x21
	b.eq	LBB66_16
; %bb.10:
	sub	x9, x9, #8
	cmp	x9, #88
	b.lo	LBB66_15
; %bb.11:
	sub	x10, x26, x24
	sub	x10, x10, x28
	cmp	x10, #64
	b.lo	LBB66_15
; %bb.12:
	lsr	x9, x9, #3
	add	x9, x9, #1
	and	x10, x9, #0x3ffffffffffffff8
	lsl	x11, x10, #3
	sub	x20, x26, x11
	sub	x22, x22, x11
	sub	x11, x26, #32
	add	x12, x24, x27, lsl #3
	sub	x12, x12, #32
	mov	x13, x10
LBB66_13:                               ; =>This Inner Loop Header: Depth=1
	ldp	q1, q0, [x11]
	ldp	q3, q2, [x11, #-32]
	stp	q1, q0, [x12]
	stp	q3, q2, [x12, #-32]
	sub	x11, x11, #64
	sub	x12, x12, #64
	sub	x13, x13, #8
	cbnz	x13, LBB66_13
; %bb.14:
	cmp	x9, x10
	b.eq	LBB66_16
LBB66_15:                               ; =>This Inner Loop Header: Depth=1
	ldr	x9, [x20, #-8]!
	str	x9, [x22, #-8]!
	cmp	x20, x21
	b.ne	LBB66_15
LBB66_16:
	stp	x22, x8, [x19]
	str	x25, [x19, #16]
	cbz	x21, LBB66_18
; %bb.17:
	mov	x0, x21
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	b	__ZdlPv
LBB66_18:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp], #96             ; 16-byte Folded Reload
	ret
LBB66_19:
	mov	x0, x19
	bl	__ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ue170006Ev
LBB66_20:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
	.cfi_endproc
                                        ; -- End function
	.private_extern	__ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ue170006Ev ; -- Begin function _ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ue170006Ev
	.globl	__ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ue170006Ev
	.weak_def_can_be_hidden	__ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ue170006Ev
	.p2align	2
__ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ue170006Ev: ; @_ZNKSt3__16vectorImNS_9allocatorImEEE20__throw_length_errorB8ue170006Ev
	.cfi_startproc
; %bb.0:
	stp	x29, x30, [sp, #-16]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 16
	mov	x29, sp
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
Lloh171:
	adrp	x0, l_.str.13@PAGE
Lloh172:
	add	x0, x0, l_.str.13@PAGEOFF
	bl	__ZNSt3__120__throw_length_errorB8ue170006EPKc
	.loh AdrpAdd	Lloh171, Lloh172
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN7FlattenD1Ev                ; -- Begin function _ZN7FlattenD1Ev
	.weak_def_can_be_hidden	__ZN7FlattenD1Ev
	.p2align	2
__ZN7FlattenD1Ev:                       ; @_ZN7FlattenD1Ev
	.cfi_startproc
; %bb.0:
	ret
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN7FlattenD0Ev                ; -- Begin function _ZN7FlattenD0Ev
	.weak_def_can_be_hidden	__ZN7FlattenD0Ev
	.p2align	2
__ZN7FlattenD0Ev:                       ; @_ZN7FlattenD0Ev
	.cfi_startproc
; %bb.0:
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN7Flatten7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE ; -- Begin function _ZN7Flatten7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.weak_def_can_be_hidden	__ZN7Flatten7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.p2align	2
__ZN7Flatten7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE: ; @_ZN7Flatten7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
Lfunc_begin28:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception28
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x8
	stp	xzr, xzr, [x8]
	str	xzr, [x8, #16]
	ldp	x20, x8, [x1]
	subs	x21, x8, x20
	b.eq	LBB70_4
; %bb.1:
	tbnz	x21, #63, LBB70_5
; %bb.2:
Ltmp608:
	mov	x0, x21
	bl	__Znwm
Ltmp609:
; %bb.3:
	asr	x8, x21, #3
	str	x0, [x19]
	add	x22, x0, x8, lsl #3
	str	x22, [x19, #16]
	mov	x1, x20
	mov	x2, x21
	bl	_memcpy
	str	x22, [x19, #8]
LBB70_4:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB70_5:
Ltmp610:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp611:
; %bb.6:
	brk	#0x1
LBB70_7:
Ltmp612:
	mov	x20, x0
	ldr	x0, [x19]
	cbz	x0, LBB70_9
; %bb.8:
	str	x0, [x19, #8]
	bl	__ZdlPv
LBB70_9:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end28:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table70:
Lexception28:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end28-Lcst_begin28
Lcst_begin28:
	.uleb128 Ltmp608-Lfunc_begin28          ; >> Call Site 1 <<
	.uleb128 Ltmp609-Ltmp608                ;   Call between Ltmp608 and Ltmp609
	.uleb128 Ltmp612-Lfunc_begin28          ;     jumps to Ltmp612
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp609-Lfunc_begin28          ; >> Call Site 2 <<
	.uleb128 Ltmp610-Ltmp609                ;   Call between Ltmp609 and Ltmp610
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp610-Lfunc_begin28          ; >> Call Site 3 <<
	.uleb128 Ltmp611-Ltmp610                ;   Call between Ltmp610 and Ltmp611
	.uleb128 Ltmp612-Lfunc_begin28          ;     jumps to Ltmp612
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp611-Lfunc_begin28          ; >> Call Site 4 <<
	.uleb128 Lfunc_end28-Ltmp611            ;   Call between Ltmp611 and Lfunc_end28
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end28:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN7Flatten8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd ; -- Begin function _ZN7Flatten8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.weak_def_can_be_hidden	__ZN7Flatten8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.p2align	2
__ZN7Flatten8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd: ; @_ZN7Flatten8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
Lfunc_begin29:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception29
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x8
	stp	xzr, xzr, [x8]
	str	xzr, [x8, #16]
	ldp	x20, x8, [x1]
	subs	x21, x8, x20
	b.eq	LBB71_4
; %bb.1:
	tbnz	x21, #63, LBB71_5
; %bb.2:
Ltmp613:
	mov	x0, x21
	bl	__Znwm
Ltmp614:
; %bb.3:
	asr	x8, x21, #3
	str	x0, [x19]
	add	x22, x0, x8, lsl #3
	str	x22, [x19, #16]
	mov	x1, x20
	mov	x2, x21
	bl	_memcpy
	str	x22, [x19, #8]
LBB71_4:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB71_5:
Ltmp615:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp616:
; %bb.6:
	brk	#0x1
LBB71_7:
Ltmp617:
	mov	x20, x0
	ldr	x0, [x19]
	cbz	x0, LBB71_9
; %bb.8:
	str	x0, [x19, #8]
	bl	__ZdlPv
LBB71_9:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end29:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table71:
Lexception29:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end29-Lcst_begin29
Lcst_begin29:
	.uleb128 Ltmp613-Lfunc_begin29          ; >> Call Site 1 <<
	.uleb128 Ltmp614-Ltmp613                ;   Call between Ltmp613 and Ltmp614
	.uleb128 Ltmp617-Lfunc_begin29          ;     jumps to Ltmp617
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp614-Lfunc_begin29          ; >> Call Site 2 <<
	.uleb128 Ltmp615-Ltmp614                ;   Call between Ltmp614 and Ltmp615
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp615-Lfunc_begin29          ; >> Call Site 3 <<
	.uleb128 Ltmp616-Ltmp615                ;   Call between Ltmp615 and Ltmp616
	.uleb128 Ltmp617-Lfunc_begin29          ;     jumps to Ltmp617
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp616-Lfunc_begin29          ; >> Call Site 4 <<
	.uleb128 Lfunc_end29-Ltmp616            ;   Call between Ltmp616 and Lfunc_end29
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end29:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN5DenseD1Ev                  ; -- Begin function _ZN5DenseD1Ev
	.weak_def_can_be_hidden	__ZN5DenseD1Ev
	.p2align	2
__ZN5DenseD1Ev:                         ; @_ZN5DenseD1Ev
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
Lloh173:
	adrp	x8, __ZTV5Dense@GOTPAGE
Lloh174:
	ldr	x8, [x8, __ZTV5Dense@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #56]
	cbz	x0, LBB72_2
; %bb.1:
	str	x0, [x19, #64]
	bl	__ZdlPv
LBB72_2:
	ldr	x0, [x19, #32]
	cbz	x0, LBB72_4
; %bb.3:
	str	x0, [x19, #40]
	bl	__ZdlPv
LBB72_4:
	ldr	x20, [x19, #8]
	cbz	x20, LBB72_12
; %bb.5:
	ldr	x8, [x19, #16]
	mov	x0, x20
	cmp	x8, x20
	b.eq	LBB72_11
; %bb.6:
	mov	x21, x8
	b	LBB72_8
LBB72_7:                                ;   in Loop: Header=BB72_8 Depth=1
	mov	x8, x21
	cmp	x21, x20
	b.eq	LBB72_10
LBB72_8:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB72_7
; %bb.9:                                ;   in Loop: Header=BB72_8 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB72_7
LBB72_10:
	ldr	x0, [x19, #8]
LBB72_11:
	str	x20, [x19, #16]
	bl	__ZdlPv
LBB72_12:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh173, Lloh174
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN5DenseD0Ev                  ; -- Begin function _ZN5DenseD0Ev
	.weak_def_can_be_hidden	__ZN5DenseD0Ev
	.p2align	2
__ZN5DenseD0Ev:                         ; @_ZN5DenseD0Ev
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x0
Lloh175:
	adrp	x8, __ZTV5Dense@GOTPAGE
Lloh176:
	ldr	x8, [x8, __ZTV5Dense@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #56]
	cbz	x0, LBB73_2
; %bb.1:
	str	x0, [x19, #64]
	bl	__ZdlPv
LBB73_2:
	ldr	x0, [x19, #32]
	cbz	x0, LBB73_4
; %bb.3:
	str	x0, [x19, #40]
	bl	__ZdlPv
LBB73_4:
	ldr	x20, [x19, #8]
	cbz	x20, LBB73_12
; %bb.5:
	ldr	x8, [x19, #16]
	mov	x0, x20
	cmp	x8, x20
	b.eq	LBB73_11
; %bb.6:
	mov	x21, x8
	b	LBB73_8
LBB73_7:                                ;   in Loop: Header=BB73_8 Depth=1
	mov	x8, x21
	cmp	x21, x20
	b.eq	LBB73_10
LBB73_8:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB73_7
; %bb.9:                                ;   in Loop: Header=BB73_8 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB73_7
LBB73_10:
	ldr	x0, [x19, #8]
LBB73_11:
	str	x20, [x19, #16]
	bl	__ZdlPv
LBB73_12:
	mov	x0, x19
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	b	__ZdlPv
	.loh AdrpLdrGot	Lloh175, Lloh176
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN5Dense7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE ; -- Begin function _ZN5Dense7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.weak_def_can_be_hidden	__ZN5Dense7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.p2align	2
__ZN5Dense7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE: ; @_ZN5Dense7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
Lfunc_begin30:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception30
; %bb.0:
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x22, x1
	mov	x21, x0
	mov	x20, x8
	ldp	x9, x8, [x1]
	sub	x8, x8, x9
	asr	x1, x8, #3
	ldr	x8, [x0, #80]
	cmp	x1, x8
	b.eq	LBB74_2
; %bb.1:
	ldr	x2, [x21, #88]
	ldr	x8, [x21]
	ldr	x8, [x8, #32]
	mov	x0, x21
	blr	x8
LBB74_2:
	add	x0, x21, #56
	cmp	x0, x22
	b.eq	LBB74_4
; %bb.3:
	ldp	x1, x2, [x22]
	sub	x8, x2, x1
	asr	x3, x8, #3
	bl	__ZNSt3__16vectorIdNS_9allocatorIdEEE18__assign_with_sizeB8ue170006IPdS5_EEvT_T0_l
LBB74_4:
	ldr	x24, [x21, #88]
	stp	xzr, xzr, [x20, #8]
	str	xzr, [x20]
	cbz	x24, LBB74_18
; %bb.5:
	lsr	x8, x24, #61
	cbnz	x8, LBB74_22
; %bb.6:
	lsl	x23, x24, #3
Ltmp618:
	mov	x0, x23
	bl	__Znwm
Ltmp619:
; %bb.7:
	mov	x19, x0
	str	x0, [x20]
	add	x25, x0, x24, lsl #3
	str	x25, [x20, #16]
	mov	x1, x23
	bl	_bzero
	str	x25, [x20, #8]
	ldr	x9, [x21, #80]
	ldr	x8, [x21, #32]
	cbz	x9, LBB74_12
; %bb.8:
	mov	x10, #0
	ldr	x11, [x22]
	ldr	x12, [x21, #8]
	mov	w13, #24
LBB74_9:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB74_10 Depth 2
	mul	x14, x10, x13
	ldr	x14, [x12, x14]
	ldr	d0, [x19, x10, lsl #3]
	mov	x15, x11
	mov	x16, x9
LBB74_10:                               ;   Parent Loop BB74_9 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	d1, [x14], #8
	ldr	d2, [x15], #8
	fmadd	d0, d1, d2, d0
	str	d0, [x19, x10, lsl #3]
	subs	x16, x16, #1
	b.ne	LBB74_10
; %bb.11:                               ;   in Loop: Header=BB74_9 Depth=1
	lsl	x14, x10, #3
	ldr	d1, [x8, x14]
	fadd	d0, d1, d0
	str	d0, [x19, x14]
	add	x10, x10, #1
	cmp	x10, x24
	b.ne	LBB74_9
	b	LBB74_18
LBB74_12:
	cmp	x24, #8
	b.lo	LBB74_15
; %bb.13:
	add	x9, x8, x23
	cmp	x19, x9
	b.hs	LBB74_19
; %bb.14:
	add	x9, x19, x23
	cmp	x8, x9
	b.hs	LBB74_19
LBB74_15:
	mov	x9, #0
LBB74_16:
	sub	x10, x24, x9
	lsl	x9, x9, #3
	add	x8, x8, x9
	add	x9, x19, x9
LBB74_17:                               ; =>This Inner Loop Header: Depth=1
	ldr	d0, [x8], #8
	ldr	d1, [x9]
	fadd	d0, d0, d1
	str	d0, [x9], #8
	subs	x10, x10, #1
	b.ne	LBB74_17
LBB74_18:
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	ret
LBB74_19:
	and	x9, x24, #0xfffffffffffffff8
	add	x10, x8, #32
	add	x11, x19, #32
	mov	x12, x9
LBB74_20:                               ; =>This Inner Loop Header: Depth=1
	ldp	q0, q1, [x10, #-32]
	ldp	q2, q3, [x10], #64
	ldp	q4, q5, [x11, #-32]
	ldp	q6, q7, [x11]
	fadd.2d	v0, v0, v4
	fadd.2d	v1, v1, v5
	fadd.2d	v2, v2, v6
	fadd.2d	v3, v3, v7
	stp	q0, q1, [x11, #-32]
	stp	q2, q3, [x11], #64
	subs	x12, x12, #8
	b.ne	LBB74_20
; %bb.21:
	cmp	x24, x9
	b.eq	LBB74_18
	b	LBB74_16
LBB74_22:
Ltmp620:
	mov	x0, x20
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp621:
; %bb.23:
	brk	#0x1
LBB74_24:
Ltmp622:
	mov	x19, x0
	ldr	x0, [x20]
	cbz	x0, LBB74_26
; %bb.25:
	str	x0, [x20, #8]
	bl	__ZdlPv
LBB74_26:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end30:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table74:
Lexception30:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end30-Lcst_begin30
Lcst_begin30:
	.uleb128 Lfunc_begin30-Lfunc_begin30    ; >> Call Site 1 <<
	.uleb128 Ltmp618-Lfunc_begin30          ;   Call between Lfunc_begin30 and Ltmp618
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp618-Lfunc_begin30          ; >> Call Site 2 <<
	.uleb128 Ltmp619-Ltmp618                ;   Call between Ltmp618 and Ltmp619
	.uleb128 Ltmp622-Lfunc_begin30          ;     jumps to Ltmp622
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp619-Lfunc_begin30          ; >> Call Site 3 <<
	.uleb128 Ltmp620-Ltmp619                ;   Call between Ltmp619 and Ltmp620
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp620-Lfunc_begin30          ; >> Call Site 4 <<
	.uleb128 Ltmp621-Ltmp620                ;   Call between Ltmp620 and Ltmp621
	.uleb128 Ltmp622-Lfunc_begin30          ;     jumps to Ltmp622
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp621-Lfunc_begin30          ; >> Call Site 5 <<
	.uleb128 Lfunc_end30-Ltmp621            ;   Call between Ltmp621 and Lfunc_end30
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end30:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN5Dense8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd ; -- Begin function _ZN5Dense8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.weak_def_can_be_hidden	__ZN5Dense8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.p2align	2
__ZN5Dense8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd: ; @_ZN5Dense8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
Lfunc_begin31:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception31
; %bb.0:
	sub	sp, sp, #96
	.cfi_def_cfa_offset 96
	stp	x26, x25, [sp, #16]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #32]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #48]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #64]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #80]             ; 16-byte Folded Spill
	add	x29, sp, #80
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
                                        ; kill: def $d0 killed $d0 def $q0
	mov	x23, x1
	mov	x21, x0
	ldr	x24, [x0, #80]
	stp	xzr, xzr, [x8, #8]
	str	xzr, [x8]
	cbz	x24, LBB75_23
; %bb.1:
	mov	x22, x8
	str	q0, [sp]                        ; 16-byte Folded Spill
	lsr	x8, x24, #61
	cbnz	x8, LBB75_33
; %bb.2:
	lsl	x20, x24, #3
Ltmp623:
	mov	x0, x20
	bl	__Znwm
Ltmp624:
; %bb.3:
	mov	x19, x0
	str	x0, [x22]
	add	x25, x0, x24, lsl #3
	str	x25, [x22, #16]
	mov	x1, x20
	bl	_bzero
	str	x25, [x22, #8]
	ldr	x8, [x21, #88]
	ldr	q7, [sp]                        ; 16-byte Folded Reload
	cbz	x8, LBB75_32
; %bb.4:
	ldr	x9, [x23]
	ldr	x10, [x21, #32]
	fneg	d0, d7
	ldr	x11, [x21, #8]
	ldr	x12, [x21, #56]
	add	x13, x19, x20
	add	x14, x12, x20
	cmp	x19, x14
	ccmp	x12, x13, #2, lo
	cset	w15, lo
	cmp	x24, #8
	b.lo	LBB75_7
; %bb.5:
	mov	x16, #0
	and	x17, x24, #0xfffffffffffffffc
	add	x0, x19, #16
	add	x1, x12, #16
	mov	w2, #24
	b	LBB75_15
LBB75_6:                                ;   in Loop: Header=BB75_7 Depth=1
	ldr	d1, [x9], #8
	ldr	d2, [x10]
	fmadd	d1, d0, d1, d2
	str	d1, [x10], #8
	add	x11, x11, #24
	subs	x8, x8, #1
	b.eq	LBB75_32
LBB75_7:                                ; =>This Inner Loop Header: Depth=1
	ldr	x13, [x11]
	ldr	d1, [x9]
	ldr	d2, [x13]
	ldr	d3, [x19]
	fmadd	d1, d1, d2, d3
	str	d1, [x19]
	ldr	d1, [x9]
	ldr	d2, [x12]
	ldr	d3, [x13]
	fneg	d1, d1
	fmul	d1, d1, d7
	fmadd	d1, d1, d2, d3
	str	d1, [x13]
	cmp	x24, #1
	b.eq	LBB75_6
; %bb.8:                                ;   in Loop: Header=BB75_7 Depth=1
	ldr	d1, [x9]
	ldr	d2, [x13, #8]
	ldr	d3, [x19, #8]
	fmadd	d1, d1, d2, d3
	str	d1, [x19, #8]
	ldr	d1, [x9]
	ldr	d2, [x12, #8]
	ldr	d3, [x13, #8]
	fneg	d1, d1
	fmul	d1, d1, d7
	fmadd	d1, d1, d2, d3
	str	d1, [x13, #8]
	cmp	x24, #2
	b.eq	LBB75_6
; %bb.9:                                ;   in Loop: Header=BB75_7 Depth=1
	ldr	d1, [x9]
	ldr	d2, [x13, #16]
	ldr	d3, [x19, #16]
	fmadd	d1, d1, d2, d3
	str	d1, [x19, #16]
	ldr	d1, [x9]
	ldr	d2, [x12, #16]
	ldr	d3, [x13, #16]
	fneg	d1, d1
	fmul	d1, d1, d7
	fmadd	d1, d1, d2, d3
	str	d1, [x13, #16]
	cmp	x24, #3
	b.eq	LBB75_6
; %bb.10:                               ;   in Loop: Header=BB75_7 Depth=1
	ldr	d1, [x9]
	ldr	d2, [x13, #24]
	ldr	d3, [x19, #24]
	fmadd	d1, d1, d2, d3
	str	d1, [x19, #24]
	ldr	d1, [x9]
	ldr	d2, [x12, #24]
	ldr	d3, [x13, #24]
	fneg	d1, d1
	fmul	d1, d1, d7
	fmadd	d1, d1, d2, d3
	str	d1, [x13, #24]
	cmp	x24, #4
	b.eq	LBB75_6
; %bb.11:                               ;   in Loop: Header=BB75_7 Depth=1
	ldr	d1, [x9]
	ldr	d2, [x13, #32]
	ldr	d3, [x19, #32]
	fmadd	d1, d1, d2, d3
	str	d1, [x19, #32]
	ldr	d1, [x9]
	ldr	d2, [x12, #32]
	ldr	d3, [x13, #32]
	fneg	d1, d1
	fmul	d1, d1, d7
	fmadd	d1, d1, d2, d3
	str	d1, [x13, #32]
	cmp	x24, #5
	b.eq	LBB75_6
; %bb.12:                               ;   in Loop: Header=BB75_7 Depth=1
	ldr	d1, [x9]
	ldr	d2, [x13, #40]
	ldr	d3, [x19, #40]
	fmadd	d1, d1, d2, d3
	str	d1, [x19, #40]
	ldr	d1, [x9]
	ldr	d2, [x12, #40]
	ldr	d3, [x13, #40]
	fneg	d1, d1
	fmul	d1, d1, d7
	fmadd	d1, d1, d2, d3
	str	d1, [x13, #40]
	cmp	x24, #6
	b.eq	LBB75_6
; %bb.13:                               ;   in Loop: Header=BB75_7 Depth=1
	ldr	d1, [x9]
	ldr	d2, [x13, #48]
	ldr	d3, [x19, #48]
	fmadd	d1, d1, d2, d3
	str	d1, [x19, #48]
	ldr	d1, [x9]
	ldr	d2, [x12, #48]
	ldr	d3, [x13, #48]
	fneg	d1, d1
	fmul	d1, d1, d7
	fmadd	d1, d1, d2, d3
	str	d1, [x13, #48]
	b	LBB75_6
LBB75_14:                               ;   in Loop: Header=BB75_15 Depth=1
	ldr	d1, [x9, x3]
	ldr	d2, [x10, x3]
	fmadd	d1, d0, d1, d2
	str	d1, [x10, x3]
	add	x16, x16, #1
	cmp	x16, x8
	b.eq	LBB75_32
LBB75_15:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB75_19 Depth 2
                                        ;     Child Loop BB75_22 Depth 2
	mov	x6, #0
	mul	x3, x16, x2
	ldr	x4, [x11, x3]
	add	x3, x9, x16, lsl #3
	add	x5, x3, #8
	add	x7, x4, x20
	cmp	x19, x7
	ccmp	x4, x13, #2, lo
	cset	w21, lo
	cmp	x19, x5
	ccmp	x3, x13, #2, lo
	cset	w22, lo
	orr	w21, w21, w22
	orr	w21, w21, w15
	cmp	x4, x5
	ccmp	x3, x7, #2, lo
	cset	w5, lo
	cmp	x4, x14
	ccmp	x12, x7, #2, lo
	cset	w7, lo
	lsl	x3, x16, #3
	tbnz	w21, #0, LBB75_21
; %bb.16:                               ;   in Loop: Header=BB75_15 Depth=1
	tbnz	w5, #0, LBB75_21
; %bb.17:                               ;   in Loop: Header=BB75_15 Depth=1
	tbnz	w7, #0, LBB75_21
; %bb.18:                               ;   in Loop: Header=BB75_15 Depth=1
	add	x5, x9, x16, lsl #3
	ld1r.2d	{ v1 }, [x5]
	fneg.2d	v2, v1
	fmul.2d	v2, v2, v7[0]
	add	x5, x4, #16
	mov	x6, x17
	mov	x7, x1
	mov	x21, x0
LBB75_19:                               ;   Parent Loop BB75_15 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldp	q3, q4, [x5, #-16]
	ldp	q5, q6, [x21, #-16]
	fmla.2d	v5, v3, v1
	fmla.2d	v6, v4, v1
	stp	q5, q6, [x21, #-16]
	ldp	q5, q6, [x7, #-16]
	fmla.2d	v3, v5, v2
	fmla.2d	v4, v6, v2
	stp	q3, q4, [x5, #-16]
	add	x5, x5, #32
	add	x21, x21, #32
	add	x7, x7, #32
	subs	x6, x6, #4
	b.ne	LBB75_19
; %bb.20:                               ;   in Loop: Header=BB75_15 Depth=1
	mov	x6, x17
	cmp	x24, x17
	b.eq	LBB75_14
LBB75_21:                               ;   in Loop: Header=BB75_15 Depth=1
	sub	x5, x24, x6
	lsl	x21, x6, #3
	add	x6, x12, x21
	add	x7, x19, x21
	add	x4, x4, x21
LBB75_22:                               ;   Parent Loop BB75_15 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	ldr	d1, [x9, x3]
	ldr	d2, [x4]
	ldr	d3, [x7]
	fmadd	d1, d1, d2, d3
	str	d1, [x7], #8
	ldr	d1, [x9, x3]
	ldr	d2, [x6], #8
	ldr	d3, [x4]
	fneg	d1, d1
	fmul	d1, d1, d7
	fmadd	d1, d1, d2, d3
	str	d1, [x4], #8
	subs	x5, x5, #1
	b.ne	LBB75_22
	b	LBB75_14
LBB75_23:
	ldr	x8, [x21, #88]
	cbz	x8, LBB75_32
; %bb.24:
	ldr	x10, [x23]
	ldr	x9, [x21, #32]
	fneg	d0, d0
	cmp	x8, #8
	b.lo	LBB75_29
; %bb.25:
	lsl	x11, x8, #3
	add	x12, x9, x11
	add	x11, x10, x11
	cmp	x9, x11
	ccmp	x10, x12, #2, lo
	b.lo	LBB75_29
; %bb.26:
	and	x11, x8, #0xfffffffffffffff8
	dup.2d	v1, v0[0]
	add	x12, x10, #32
	add	x13, x9, #32
	mov	x14, x11
LBB75_27:                               ; =>This Inner Loop Header: Depth=1
	ldp	q2, q3, [x12, #-32]
	ldp	q4, q5, [x12], #64
	ldp	q6, q7, [x13, #-32]
	ldp	q16, q17, [x13]
	fmla.2d	v6, v2, v1
	fmla.2d	v7, v3, v1
	fmla.2d	v16, v4, v1
	fmla.2d	v17, v5, v1
	stp	q6, q7, [x13, #-32]
	stp	q16, q17, [x13], #64
	subs	x14, x14, #8
	b.ne	LBB75_27
; %bb.28:
	cmp	x8, x11
	b.ne	LBB75_30
	b	LBB75_32
LBB75_29:
	mov	x11, #0
LBB75_30:
	sub	x8, x8, x11
	lsl	x11, x11, #3
	add	x10, x10, x11
	add	x9, x9, x11
LBB75_31:                               ; =>This Inner Loop Header: Depth=1
	ldr	d1, [x10], #8
	ldr	d2, [x9]
	fmadd	d1, d0, d1, d2
	str	d1, [x9], #8
	subs	x8, x8, #1
	b.ne	LBB75_31
LBB75_32:
	ldp	x29, x30, [sp, #80]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #64]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #48]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #32]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #16]             ; 16-byte Folded Reload
	add	sp, sp, #96
	ret
LBB75_33:
Ltmp625:
	mov	x0, x22
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp626:
; %bb.34:
	brk	#0x1
LBB75_35:
Ltmp627:
	mov	x19, x0
	ldr	x0, [x22]
	cbz	x0, LBB75_37
; %bb.36:
	str	x0, [x22, #8]
	bl	__ZdlPv
LBB75_37:
	mov	x0, x19
	bl	__Unwind_Resume
Lfunc_end31:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table75:
Lexception31:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end31-Lcst_begin31
Lcst_begin31:
	.uleb128 Ltmp623-Lfunc_begin31          ; >> Call Site 1 <<
	.uleb128 Ltmp624-Ltmp623                ;   Call between Ltmp623 and Ltmp624
	.uleb128 Ltmp627-Lfunc_begin31          ;     jumps to Ltmp627
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp624-Lfunc_begin31          ; >> Call Site 2 <<
	.uleb128 Ltmp625-Ltmp624                ;   Call between Ltmp624 and Ltmp625
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp625-Lfunc_begin31          ; >> Call Site 3 <<
	.uleb128 Ltmp626-Ltmp625                ;   Call between Ltmp625 and Ltmp626
	.uleb128 Ltmp627-Lfunc_begin31          ;     jumps to Ltmp627
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp626-Lfunc_begin31          ; >> Call Site 4 <<
	.uleb128 Lfunc_end31-Ltmp626            ;   Call between Ltmp626 and Lfunc_end31
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end31:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN5Dense10initializeEmm       ; -- Begin function _ZN5Dense10initializeEmm
	.weak_def_can_be_hidden	__ZN5Dense10initializeEmm
	.p2align	2
__ZN5Dense10initializeEmm:              ; @_ZN5Dense10initializeEmm
	.cfi_startproc
; %bb.0:
	str	x1, [x0, #80]
	cbz	x2, LBB76_2
; %bb.1:
	str	x2, [x0, #88]
	b	__ZN5Dense11xavier_initEmm
LBB76_2:
	ldr	x2, [x0, #88]
	b	__ZN5Dense11xavier_initEmm
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN5Dense11xavier_initEmm      ; -- Begin function _ZN5Dense11xavier_initEmm
	.weak_def_can_be_hidden	__ZN5Dense11xavier_initEmm
	.p2align	2
__ZN5Dense11xavier_initEmm:             ; @_ZN5Dense11xavier_initEmm
Lfunc_begin32:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception32
; %bb.0:
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	sub	sp, sp, #2544
	mov	x19, x2
	mov	x20, x1
	mov	x21, x0
	mov	w8, #12
	strb	w8, [sp, #55]
	mov	w8, #25710
	movk	w8, #28015, lsl #16
	str	w8, [sp, #40]
Lloh177:
	adrp	x8, l_.str.16@PAGE
Lloh178:
	add	x8, x8, l_.str.16@PAGEOFF
Lloh179:
	ldr	x8, [x8]
	str	x8, [sp, #32]
	strb	wzr, [sp, #44]
Ltmp628:
	sub	x0, x29, #72
	add	x1, sp, #32
	bl	__ZNSt3__113random_deviceC1ERKNS_12basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEE
Ltmp629:
; %bb.1:
	ldrsb	w8, [sp, #55]
	tbz	w8, #31, LBB77_3
; %bb.2:
	ldr	x0, [sp, #32]
	bl	__ZdlPv
LBB77_3:
Ltmp631:
	sub	x0, x29, #72
	bl	__ZNSt3__113random_deviceclEv
Ltmp632:
; %bb.4:
	str	w0, [sp, #32]
	mov	w8, #1
	mov	w9, #35173
	movk	w9, #27655, lsl #16
	add	x10, sp, #32
LBB77_5:                                ; =>This Inner Loop Header: Depth=1
	eor	w11, w0, w0, lsr #30
	madd	w0, w11, w9, w8
	str	w0, [x10, x8, lsl #2]
	add	x8, x8, #1
	cmp	x8, #624
	b.ne	LBB77_5
; %bb.6:
	stp	xzr, xzr, [sp, #8]
	str	xzr, [sp, #24]
	cbz	x20, LBB77_10
; %bb.7:
	lsr	x8, x20, #61
	cbnz	x8, LBB77_34
; %bb.8:
	lsl	x22, x20, #3
Ltmp634:
	mov	x0, x22
	bl	__Znwm
Ltmp635:
; %bb.9:
	mov	x23, x0
	add	x8, x0, x20, lsl #3
	str	x0, [sp, #8]
	str	x8, [sp, #24]
	mov	x1, x22
	bl	_bzero
	add	x8, x23, x22
	str	x8, [sp, #16]
	b	LBB77_11
LBB77_10:
	mov	x23, #0
LBB77_11:
	add	x22, x21, #8
	ldp	x9, x8, [x21, #8]
	sub	x10, x8, x9
	asr	x10, x10, #3
	mov	x11, #-6148914691236517206
	movk	x11, #43691
	mul	x10, x10, x11
	cmp	x10, x19
	b.hs	LBB77_14
; %bb.12:
	sub	x1, x19, x10
Ltmp639:
	add	x2, sp, #8
	mov	x0, x22
	bl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE8__appendEmRKS3_
Ltmp640:
; %bb.13:
	ldr	x23, [sp, #8]
	b	LBB77_21
LBB77_14:
	b.ls	LBB77_21
; %bb.15:
	mov	w10, #24
	madd	x24, x19, x10, x9
	cmp	x8, x24
	b.eq	LBB77_20
; %bb.16:
	mov	x25, x8
	b	LBB77_18
LBB77_17:                               ;   in Loop: Header=BB77_18 Depth=1
	mov	x8, x25
	cmp	x25, x24
	b.eq	LBB77_20
LBB77_18:                               ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x25, #-24]!
	cbz	x0, LBB77_17
; %bb.19:                               ;   in Loop: Header=BB77_18 Depth=1
	stur	x0, [x8, #-16]
	bl	__ZdlPv
	b	LBB77_17
LBB77_20:
	str	x24, [x21, #16]
LBB77_21:
	cbz	x23, LBB77_23
; %bb.22:
	str	x23, [sp, #16]
	mov	x0, x23
	bl	__ZdlPv
LBB77_23:
	mov	x0, x21
	ldp	x8, x9, [x0, #32]!
	str	xzr, [sp, #8]
	sub	x9, x9, x8
	asr	x9, x9, #3
	cmp	x9, x19
	b.hs	LBB77_25
; %bb.24:
	sub	x1, x19, x9
Ltmp642:
	add	x2, sp, #8
	bl	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEmRKd
Ltmp643:
	b	LBB77_28
LBB77_25:
	b.ls	LBB77_27
; %bb.26:
	add	x8, x8, x19, lsl #3
	str	x8, [x21, #40]
LBB77_27:
	cbz	x19, LBB77_33
LBB77_28:
	cbz	x20, LBB77_33
; %bb.29:
	mov	x8, #0
	mov	x1, #0
	add	x9, x19, x20
	ucvtf	d0, x9
	fmov	d1, #6.00000000
	fdiv	d0, d1, d0
	fsqrt	d1, d0
	fneg	d0, d1
	fadd	d1, d1, d1
	mov	w9, #-272236544
	mov	w10, #22144
	movk	w10, #40236, lsl #16
	mov	w11, #45279
	movk	w11, #39176, lsl #16
	mov	w12, #24
	mov	x13, #3361
	movk	x13, #8402, lsl #16
	movk	x13, #53773, lsl #32
	movk	x13, #3360, lsl #48
	ldr	x14, [x22]
	mov	w15, #624
	add	x16, sp, #32
	mov	x17, #4751297606875873280
	mov	x0, #4318952042648305664
LBB77_30:                               ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB77_31 Depth 2
	mul	x2, x8, x12
	ldr	x2, [x14, x2]
	mov	x3, x20
LBB77_31:                               ;   Parent Loop BB77_30 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	add	x4, x1, #1
	lsr	x5, x4, #4
	umulh	x5, x5, x13
	lsr	x5, x5, #1
	msub	x4, x5, x15, x4
	lsl	x5, x1, #2
	ldr	w6, [x16, x5]
	and	w6, w6, #0x80000000
	lsl	x7, x4, #2
	ldr	w21, [x16, x7]
	and	w22, w21, #0x7ffffffe
	add	x1, x1, #397
	lsr	x23, x1, #4
	orr	w6, w22, w6
	umulh	x22, x23, x13
	lsr	x22, x22, #1
	msub	x1, x22, x15, x1
	ldr	w1, [x16, x1, lsl #2]
	eor	w1, w1, w6, lsr #1
	sbfx	w6, w21, #0, #1
	and	w6, w6, w11
	eor	w1, w1, w6
	str	w1, [x16, x5]
	eor	w1, w1, w1, lsr #11
	and	w5, w10, w1, lsl #7
	eor	w5, w5, w1
	add	x1, x4, #1
	lsr	x6, x1, #4
	umulh	x6, x6, x13
	and	w21, w9, w5, lsl #15
	lsr	x6, x6, #1
	msub	x1, x6, x15, x1
	ldr	w6, [x16, x7]
	and	w6, w6, #0x80000000
	eor	w5, w21, w5
	ldr	w21, [x16, x1, lsl #2]
	and	w22, w21, #0x7ffffffe
	add	x4, x4, #397
	lsr	x23, x4, #4
	orr	w6, w22, w6
	umulh	x22, x23, x13
	lsr	x22, x22, #1
	msub	x4, x22, x15, x4
	ldr	w4, [x16, x4, lsl #2]
	eor	w4, w4, w6, lsr #1
	sbfx	w6, w21, #0, #1
	and	w6, w6, w11
	eor	w4, w4, w6
	eor	w6, w4, w4, lsr #11
	and	w21, w10, w6, lsl #7
	eor	w5, w5, w5, lsr #18
	eor	w6, w21, w6
	and	w21, w9, w6, lsl #15
	eor	w6, w21, w6
	eor	w6, w6, w6, lsr #18
	ucvtf	d2, w5
	ucvtf	d3, w6
	fmov	d4, x17
	fmadd	d2, d3, d4, d2
	str	w4, [x16, x7]
	fmov	d3, x0
	fmul	d2, d2, d3
	fmadd	d2, d1, d2, d0
	str	d2, [x2], #8
	subs	x3, x3, #1
	b.ne	LBB77_31
; %bb.32:                               ;   in Loop: Header=BB77_30 Depth=1
	add	x8, x8, #1
	cmp	x8, x19
	b.ne	LBB77_30
LBB77_33:
	sub	x0, x29, #72
	bl	__ZNSt3__113random_deviceD1Ev
	add	sp, sp, #2544
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	ret
LBB77_34:
Ltmp636:
	add	x0, sp, #8
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp637:
; %bb.35:
	brk	#0x1
LBB77_36:
Ltmp644:
	b	LBB77_39
LBB77_37:
Ltmp641:
	b	LBB77_44
LBB77_38:
Ltmp633:
LBB77_39:
	mov	x19, x0
	b	LBB77_46
LBB77_40:
Ltmp630:
	mov	x19, x0
	ldrsb	w8, [sp, #55]
	tbz	w8, #31, LBB77_42
; %bb.41:
	ldr	x0, [sp, #32]
	bl	__ZdlPv
LBB77_42:
	mov	x0, x19
	bl	__Unwind_Resume
LBB77_43:
Ltmp638:
LBB77_44:
	mov	x19, x0
	ldr	x0, [sp, #8]
	cbz	x0, LBB77_46
; %bb.45:
	str	x0, [sp, #16]
	bl	__ZdlPv
LBB77_46:
	sub	x0, x29, #72
	bl	__ZNSt3__113random_deviceD1Ev
	mov	x0, x19
	bl	__Unwind_Resume
	.loh AdrpAddLdr	Lloh177, Lloh178, Lloh179
Lfunc_end32:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table77:
Lexception32:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end32-Lcst_begin32
Lcst_begin32:
	.uleb128 Ltmp628-Lfunc_begin32          ; >> Call Site 1 <<
	.uleb128 Ltmp629-Ltmp628                ;   Call between Ltmp628 and Ltmp629
	.uleb128 Ltmp630-Lfunc_begin32          ;     jumps to Ltmp630
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp631-Lfunc_begin32          ; >> Call Site 2 <<
	.uleb128 Ltmp632-Ltmp631                ;   Call between Ltmp631 and Ltmp632
	.uleb128 Ltmp633-Lfunc_begin32          ;     jumps to Ltmp633
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp634-Lfunc_begin32          ; >> Call Site 3 <<
	.uleb128 Ltmp635-Ltmp634                ;   Call between Ltmp634 and Ltmp635
	.uleb128 Ltmp638-Lfunc_begin32          ;     jumps to Ltmp638
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp635-Lfunc_begin32          ; >> Call Site 4 <<
	.uleb128 Ltmp639-Ltmp635                ;   Call between Ltmp635 and Ltmp639
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp639-Lfunc_begin32          ; >> Call Site 5 <<
	.uleb128 Ltmp640-Ltmp639                ;   Call between Ltmp639 and Ltmp640
	.uleb128 Ltmp641-Lfunc_begin32          ;     jumps to Ltmp641
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp642-Lfunc_begin32          ; >> Call Site 6 <<
	.uleb128 Ltmp643-Ltmp642                ;   Call between Ltmp642 and Ltmp643
	.uleb128 Ltmp644-Lfunc_begin32          ;     jumps to Ltmp644
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp636-Lfunc_begin32          ; >> Call Site 7 <<
	.uleb128 Ltmp637-Ltmp636                ;   Call between Ltmp636 and Ltmp637
	.uleb128 Ltmp638-Lfunc_begin32          ;     jumps to Ltmp638
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp637-Lfunc_begin32          ; >> Call Site 8 <<
	.uleb128 Lfunc_end32-Ltmp637            ;   Call between Ltmp637 and Lfunc_end32
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end32:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.private_extern	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE8__appendEmRKS3_ ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE8__appendEmRKS3_
	.globl	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE8__appendEmRKS3_
	.weak_def_can_be_hidden	__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE8__appendEmRKS3_
	.p2align	2
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE8__appendEmRKS3_: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE8__appendEmRKS3_
Lfunc_begin33:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception33
; %bb.0:
	sub	sp, sp, #144
	.cfi_def_cfa_offset 144
	stp	x28, x27, [sp, #48]             ; 16-byte Folded Spill
	stp	x26, x25, [sp, #64]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #80]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #96]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #112]            ; 16-byte Folded Spill
	stp	x29, x30, [sp, #128]            ; 16-byte Folded Spill
	add	x29, sp, #128
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset w27, -88
	.cfi_offset w28, -96
	mov	x20, x2
	mov	x21, x1
	mov	x19, x0
	mov	x8, x0
	ldr	x10, [x8, #16]!
	ldur	x11, [x8, #-8]
	sub	x9, x10, x11
	asr	x9, x9, #3
	mov	x12, #-6148914691236517206
	movk	x12, #43691
	mul	x9, x9, x12
	cmp	x9, x1
	b.hs	LBB78_5
; %bb.1:
	mov	x9, #-6148914691236517206
	movk	x9, #2730, lsl #48
	ldr	x13, [x19]
	sub	x11, x11, x13
	asr	x11, x11, #3
	mul	x22, x11, x12
	add	x11, x22, x21
	cmp	x11, x9
	b.hi	LBB78_36
; %bb.2:
	sub	x10, x10, x13
	asr	x10, x10, #3
	mov	x12, #-6148914691236517206
	movk	x12, #43691
	mul	x10, x10, x12
	lsl	x12, x10, #1
	cmp	x12, x11
	csel	x11, x12, x11, hi
	mov	x12, #6148914691236517205
	movk	x12, #1365, lsl #48
	cmp	x10, x12
	csel	x23, x11, x9, lo
	str	x8, [sp, #40]
	cbz	x23, LBB78_14
; %bb.3:
	cmp	x23, x9
	b.hi	LBB78_37
; %bb.4:
	add	x8, x23, x23, lsl #1
	lsl	x0, x8, #3
	bl	__Znwm
	b	LBB78_15
LBB78_5:
	cbz	x21, LBB78_12
; %bb.6:
	mov	w8, #24
	madd	x25, x21, x8, x11
	add	x24, x11, #8
	add	x8, x21, x21, lsl #1
	lsl	x26, x8, #3
	b	LBB78_9
LBB78_7:                                ;   in Loop: Header=BB78_9 Depth=1
	asr	x8, x23, #3
	stp	x0, x0, [x24, #-8]
	add	x21, x0, x8, lsl #3
	str	x21, [x24, #8]
	mov	x1, x22
	mov	x2, x23
	bl	_memcpy
	str	x21, [x24]
LBB78_8:                                ;   in Loop: Header=BB78_9 Depth=1
	add	x24, x24, #24
	subs	x26, x26, #24
	b.eq	LBB78_13
LBB78_9:                                ; =>This Inner Loop Header: Depth=1
	mov	x21, x24
	str	xzr, [x21, #-8]!
	stp	xzr, xzr, [x24]
	ldp	x22, x8, [x20]
	subs	x23, x8, x22
	b.eq	LBB78_8
; %bb.10:                               ;   in Loop: Header=BB78_9 Depth=1
	tbnz	x23, #63, LBB78_34
; %bb.11:                               ;   in Loop: Header=BB78_9 Depth=1
Ltmp645:
	mov	x0, x23
	bl	__Znwm
Ltmp646:
	b	LBB78_7
LBB78_12:
	mov	x25, x11
LBB78_13:
	str	x25, [x19, #8]
	b	LBB78_32
LBB78_14:
	mov	x0, #0
LBB78_15:
	mov	w8, #24
	madd	x24, x22, x8, x0
	stp	x0, x24, [sp, #8]
	madd	x8, x23, x8, x0
	str	x8, [sp, #32]
	add	x8, x21, x21, lsl #1
	lsl	x27, x8, #3
	add	x25, x24, x27
	add	x26, x24, #8
	b	LBB78_18
LBB78_16:                               ;   in Loop: Header=BB78_18 Depth=1
	asr	x8, x23, #3
	stp	x0, x0, [x26, #-8]
	add	x21, x0, x8, lsl #3
	str	x21, [x26, #8]
	mov	x1, x22
	mov	x2, x23
	bl	_memcpy
	str	x21, [x26]
LBB78_17:                               ;   in Loop: Header=BB78_18 Depth=1
	add	x26, x26, #24
	subs	x27, x27, #24
	b.eq	LBB78_21
LBB78_18:                               ; =>This Inner Loop Header: Depth=1
	mov	x21, x26
	str	xzr, [x21, #-8]!
	stp	xzr, xzr, [x26]
	ldp	x22, x8, [x20]
	subs	x23, x8, x22
	b.eq	LBB78_17
; %bb.19:                               ;   in Loop: Header=BB78_18 Depth=1
	tbnz	x23, #63, LBB78_33
; %bb.20:                               ;   in Loop: Header=BB78_18 Depth=1
Ltmp651:
	mov	x0, x23
	bl	__Znwm
Ltmp652:
	b	LBB78_16
LBB78_21:
	str	x25, [sp, #24]
	ldp	x8, x0, [x19]
	cmp	x0, x8
	b.eq	LBB78_24
LBB78_22:                               ; =>This Inner Loop Header: Depth=1
	str	xzr, [x24, #-24]!
	stp	xzr, xzr, [x24, #8]
	ldr	x9, [x0, #-24]!
	str	x9, [x24]
	ldr	x9, [x0, #8]
	str	x9, [x24, #8]
	ldr	x9, [x0, #16]
	str	x9, [x24, #16]
	stp	xzr, xzr, [x0]
	str	xzr, [x0, #16]
	cmp	x0, x8
	b.ne	LBB78_22
; %bb.23:
	ldp	x20, x0, [x19]
	ldp	x25, x8, [sp, #24]
	stp	x24, x25, [x19]
	str	x8, [x19, #16]
	cmp	x0, x20
	b.ne	LBB78_25
	b	LBB78_30
LBB78_24:
	mov	x20, x0
	stp	x24, x25, [x19]
	ldr	x8, [sp, #32]
	str	x8, [x19, #16]
	cmp	x0, x0
	b.eq	LBB78_30
LBB78_25:
	mov	x19, x0
	b	LBB78_27
LBB78_26:                               ;   in Loop: Header=BB78_27 Depth=1
	mov	x0, x19
	cmp	x19, x20
	b.eq	LBB78_29
LBB78_27:                               ; =>This Inner Loop Header: Depth=1
	ldr	x8, [x19, #-24]!
	cbz	x8, LBB78_26
; %bb.28:                               ;   in Loop: Header=BB78_27 Depth=1
	stur	x8, [x0, #-16]
	mov	x0, x8
	bl	__ZdlPv
	b	LBB78_26
LBB78_29:
	mov	x0, x20
LBB78_30:
	cbz	x0, LBB78_32
; %bb.31:
	bl	__ZdlPv
LBB78_32:
	ldp	x29, x30, [sp, #128]            ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #112]            ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #96]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #80]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #64]             ; 16-byte Folded Reload
	ldp	x28, x27, [sp, #48]             ; 16-byte Folded Reload
	add	sp, sp, #144
	ret
LBB78_33:
Ltmp654:
	mov	x0, x21
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp655:
	b	LBB78_35
LBB78_34:
Ltmp648:
	mov	x0, x21
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp649:
LBB78_35:
	brk	#0x1
LBB78_36:
	mov	x0, x19
	bl	__ZNKSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEE20__throw_length_errorB8ue170006Ev
LBB78_37:
	bl	__ZSt28__throw_bad_array_new_lengthB8ue170006v
LBB78_38:
Ltmp647:
	b	LBB78_40
LBB78_39:
Ltmp650:
LBB78_40:
	mov	x20, x0
	ldr	x0, [x21]
	cbz	x0, LBB78_42
; %bb.41:
	str	x0, [x24]
	bl	__ZdlPv
LBB78_42:
	str	x21, [x19, #8]
	mov	x0, x20
	bl	__Unwind_Resume
LBB78_43:
Ltmp653:
	b	LBB78_45
LBB78_44:
Ltmp656:
LBB78_45:
	mov	x20, x0
	ldr	x0, [x21]
	cbz	x0, LBB78_47
; %bb.46:
	str	x0, [x26]
	bl	__ZdlPv
LBB78_47:
	str	x21, [sp, #24]
	add	x0, sp, #8
	bl	__ZNSt3__114__split_bufferINS_6vectorIdNS_9allocatorIdEEEERNS2_IS4_EEED1Ev
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end33:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table78:
Lexception33:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end33-Lcst_begin33
Lcst_begin33:
	.uleb128 Lfunc_begin33-Lfunc_begin33    ; >> Call Site 1 <<
	.uleb128 Ltmp645-Lfunc_begin33          ;   Call between Lfunc_begin33 and Ltmp645
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp645-Lfunc_begin33          ; >> Call Site 2 <<
	.uleb128 Ltmp646-Ltmp645                ;   Call between Ltmp645 and Ltmp646
	.uleb128 Ltmp647-Lfunc_begin33          ;     jumps to Ltmp647
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp646-Lfunc_begin33          ; >> Call Site 3 <<
	.uleb128 Ltmp651-Ltmp646                ;   Call between Ltmp646 and Ltmp651
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp651-Lfunc_begin33          ; >> Call Site 4 <<
	.uleb128 Ltmp652-Ltmp651                ;   Call between Ltmp651 and Ltmp652
	.uleb128 Ltmp653-Lfunc_begin33          ;     jumps to Ltmp653
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp654-Lfunc_begin33          ; >> Call Site 5 <<
	.uleb128 Ltmp655-Ltmp654                ;   Call between Ltmp654 and Ltmp655
	.uleb128 Ltmp656-Lfunc_begin33          ;     jumps to Ltmp656
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp648-Lfunc_begin33          ; >> Call Site 6 <<
	.uleb128 Ltmp649-Ltmp648                ;   Call between Ltmp648 and Ltmp649
	.uleb128 Ltmp650-Lfunc_begin33          ;     jumps to Ltmp650
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp649-Lfunc_begin33          ; >> Call Site 7 <<
	.uleb128 Lfunc_end33-Ltmp649            ;   Call between Ltmp649 and Lfunc_end33
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end33:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN7SoftmaxD1Ev                ; -- Begin function _ZN7SoftmaxD1Ev
	.weak_def_can_be_hidden	__ZN7SoftmaxD1Ev
	.p2align	2
__ZN7SoftmaxD1Ev:                       ; @_ZN7SoftmaxD1Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh180:
	adrp	x8, __ZTV7Softmax@GOTPAGE
Lloh181:
	ldr	x8, [x8, __ZTV7Softmax@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #8]
	cbz	x0, LBB79_2
; %bb.1:
	str	x0, [x19, #16]
	bl	__ZdlPv
LBB79_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	ret
	.loh AdrpLdrGot	Lloh180, Lloh181
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN7SoftmaxD0Ev                ; -- Begin function _ZN7SoftmaxD0Ev
	.weak_def_can_be_hidden	__ZN7SoftmaxD0Ev
	.p2align	2
__ZN7SoftmaxD0Ev:                       ; @_ZN7SoftmaxD0Ev
	.cfi_startproc
; %bb.0:
	stp	x20, x19, [sp, #-32]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 32
	stp	x29, x30, [sp, #16]             ; 16-byte Folded Spill
	add	x29, sp, #16
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	mov	x19, x0
Lloh182:
	adrp	x8, __ZTV7Softmax@GOTPAGE
Lloh183:
	ldr	x8, [x8, __ZTV7Softmax@GOTPAGEOFF]
	add	x8, x8, #16
	str	x8, [x0]
	ldr	x0, [x0, #8]
	cbz	x0, LBB80_2
; %bb.1:
	str	x0, [x19, #16]
	bl	__ZdlPv
LBB80_2:
	mov	x0, x19
	ldp	x29, x30, [sp, #16]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp], #32             ; 16-byte Folded Reload
	b	__ZdlPv
	.loh AdrpLdrGot	Lloh182, Lloh183
	.cfi_endproc
                                        ; -- End function
	.globl	__ZN7Softmax7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE ; -- Begin function _ZN7Softmax7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.weak_def_can_be_hidden	__ZN7Softmax7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.p2align	2
__ZN7Softmax7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE: ; @_ZN7Softmax7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
Lfunc_begin34:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception34
; %bb.0:
	sub	sp, sp, #112
	.cfi_def_cfa_offset 112
	stp	d9, d8, [sp, #16]               ; 16-byte Folded Spill
	stp	x26, x25, [sp, #32]             ; 16-byte Folded Spill
	stp	x24, x23, [sp, #48]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #64]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #80]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #96]             ; 16-byte Folded Spill
	add	x29, sp, #96
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	.cfi_offset b8, -88
	.cfi_offset b9, -96
	mov	x22, x1
	mov	x20, x0
	mov	x19, x8
	mov	x21, x0
	ldp	x8, x10, [x21, #8]!
	ldp	x23, x9, [x1]
	sub	x9, x9, x23
	asr	x9, x9, #3
	sub	x10, x10, x8
	asr	x10, x10, #3
	subs	x1, x9, x10
	b.ls	LBB81_2
; %bb.1:
	mov	x0, x21
	bl	__ZNSt3__16vectorIdNS_9allocatorIdEEE8__appendEm
	ldr	x23, [x22]
	b	LBB81_4
LBB81_2:
	b.hs	LBB81_4
; %bb.3:
	add	x8, x8, x9, lsl #3
	str	x8, [x20, #16]
LBB81_4:
	ldr	x8, [x22, #8]
	add	x10, x23, #8
	cmp	x23, x8
	ccmp	x10, x8, #4, ne
	mov	x9, x23
	b.eq	LBB81_7
; %bb.5:
	ldr	d0, [x23]
	mov	x9, x23
	mov	x11, x10
LBB81_6:                                ; =>This Inner Loop Header: Depth=1
	ldr	d1, [x11], #8
	fcmp	d0, d1
	fcsel	d0, d1, d0, mi
	csel	x9, x10, x9, mi
	mov	x10, x11
	cmp	x11, x8
	b.ne	LBB81_6
LBB81_7:
	cmp	x23, x8
	b.eq	LBB81_12
; %bb.8:
	ldr	d8, [x9]
	sub	x8, x8, x23
	asr	x8, x8, #3
	ldr	x24, [x21]
	cmp	x8, #1
	csinc	x22, x8, xzr, hi
	movi	d5, #0000000000000000
	mov	x25, x22
LBB81_9:                                ; =>This Inner Loop Header: Depth=1
	str	q5, [sp]                        ; 16-byte Folded Spill
	ldr	d0, [x23], #8
	fsub	d0, d0, d8
	bl	_exp
	ldr	q5, [sp]                        ; 16-byte Folded Reload
	str	d0, [x24], #8
	fadd	d5, d5, d0
	subs	x25, x25, #1
	b.ne	LBB81_9
; %bb.10:
	ldr	x21, [x21]
	cmp	x22, #8
	b.hs	LBB81_13
; %bb.11:
	mov	x8, #0
	b	LBB81_16
LBB81_12:
	ldr	x21, [x21]
	b	LBB81_17
LBB81_13:
	and	x8, x22, #0xfffffffffffffff8
	dup.2d	v0, v5[0]
	add	x9, x21, #32
	mov	x10, x8
LBB81_14:                               ; =>This Inner Loop Header: Depth=1
	ldp	q1, q2, [x9, #-32]
	ldp	q3, q4, [x9]
	fdiv.2d	v1, v1, v0
	fdiv.2d	v2, v2, v0
	fdiv.2d	v3, v3, v0
	fdiv.2d	v4, v4, v0
	stp	q1, q2, [x9, #-32]
	stp	q3, q4, [x9], #64
	subs	x10, x10, #8
	b.ne	LBB81_14
LBB81_15:
	cmp	x22, x8
	b.eq	LBB81_17
LBB81_16:
	lsl	x9, x8, #3
	ldr	d0, [x21, x9]
	fdiv	d0, d0, d5
	str	d0, [x21, x9]
	add	x8, x8, #1
	b	LBB81_15
LBB81_17:
	stp	xzr, xzr, [x19]
	str	xzr, [x19, #16]
	ldr	x8, [x20, #16]
	subs	x20, x8, x21
	b.eq	LBB81_21
; %bb.18:
	tbnz	x20, #63, LBB81_22
; %bb.19:
Ltmp657:
	mov	x0, x20
	bl	__Znwm
Ltmp658:
; %bb.20:
	asr	x8, x20, #3
	str	x0, [x19]
	add	x22, x0, x8, lsl #3
	str	x22, [x19, #16]
	mov	x1, x21
	mov	x2, x20
	bl	_memcpy
	str	x22, [x19, #8]
LBB81_21:
	ldp	x29, x30, [sp, #96]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #80]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #64]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #48]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp, #32]             ; 16-byte Folded Reload
	ldp	d9, d8, [sp, #16]               ; 16-byte Folded Reload
	add	sp, sp, #112
	ret
LBB81_22:
Ltmp659:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp660:
; %bb.23:
	brk	#0x1
LBB81_24:
Ltmp661:
	mov	x20, x0
	ldr	x0, [x19]
	cbz	x0, LBB81_26
; %bb.25:
	str	x0, [x19, #8]
	bl	__ZdlPv
LBB81_26:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end34:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table81:
Lexception34:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end34-Lcst_begin34
Lcst_begin34:
	.uleb128 Lfunc_begin34-Lfunc_begin34    ; >> Call Site 1 <<
	.uleb128 Ltmp657-Lfunc_begin34          ;   Call between Lfunc_begin34 and Ltmp657
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp657-Lfunc_begin34          ; >> Call Site 2 <<
	.uleb128 Ltmp658-Ltmp657                ;   Call between Ltmp657 and Ltmp658
	.uleb128 Ltmp661-Lfunc_begin34          ;     jumps to Ltmp661
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp658-Lfunc_begin34          ; >> Call Site 3 <<
	.uleb128 Ltmp659-Ltmp658                ;   Call between Ltmp658 and Ltmp659
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp659-Lfunc_begin34          ; >> Call Site 4 <<
	.uleb128 Ltmp660-Ltmp659                ;   Call between Ltmp659 and Ltmp660
	.uleb128 Ltmp661-Lfunc_begin34          ;     jumps to Ltmp661
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp660-Lfunc_begin34          ; >> Call Site 5 <<
	.uleb128 Lfunc_end34-Ltmp660            ;   Call between Ltmp660 and Lfunc_end34
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end34:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.globl	__ZN7Softmax8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd ; -- Begin function _ZN7Softmax8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.weak_def_can_be_hidden	__ZN7Softmax8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.p2align	2
__ZN7Softmax8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd: ; @_ZN7Softmax8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
Lfunc_begin35:
	.cfi_startproc
	.cfi_personality 155, ___gxx_personality_v0
	.cfi_lsda 16, Lexception35
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x8
	stp	xzr, xzr, [x8]
	str	xzr, [x8, #16]
	ldp	x20, x8, [x1]
	subs	x21, x8, x20
	b.eq	LBB82_4
; %bb.1:
	tbnz	x21, #63, LBB82_5
; %bb.2:
Ltmp662:
	mov	x0, x21
	bl	__Znwm
Ltmp663:
; %bb.3:
	asr	x8, x21, #3
	str	x0, [x19]
	add	x22, x0, x8, lsl #3
	str	x22, [x19, #16]
	mov	x1, x20
	mov	x2, x21
	bl	_memcpy
	str	x22, [x19, #8]
LBB82_4:
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #16]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp], #48             ; 16-byte Folded Reload
	ret
LBB82_5:
Ltmp664:
	mov	x0, x19
	bl	__ZNKSt3__16vectorIdNS_9allocatorIdEEE20__throw_length_errorB8ue170006Ev
Ltmp665:
; %bb.6:
	brk	#0x1
LBB82_7:
Ltmp666:
	mov	x20, x0
	ldr	x0, [x19]
	cbz	x0, LBB82_9
; %bb.8:
	str	x0, [x19, #8]
	bl	__ZdlPv
LBB82_9:
	mov	x0, x20
	bl	__Unwind_Resume
Lfunc_end35:
	.cfi_endproc
	.section	__TEXT,__gcc_except_tab
	.p2align	2, 0x0
GCC_except_table82:
Lexception35:
	.byte	255                             ; @LPStart Encoding = omit
	.byte	255                             ; @TType Encoding = omit
	.byte	1                               ; Call site Encoding = uleb128
	.uleb128 Lcst_end35-Lcst_begin35
Lcst_begin35:
	.uleb128 Ltmp662-Lfunc_begin35          ; >> Call Site 1 <<
	.uleb128 Ltmp663-Ltmp662                ;   Call between Ltmp662 and Ltmp663
	.uleb128 Ltmp666-Lfunc_begin35          ;     jumps to Ltmp666
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp663-Lfunc_begin35          ; >> Call Site 2 <<
	.uleb128 Ltmp664-Ltmp663                ;   Call between Ltmp663 and Ltmp664
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp664-Lfunc_begin35          ; >> Call Site 3 <<
	.uleb128 Ltmp665-Ltmp664                ;   Call between Ltmp664 and Ltmp665
	.uleb128 Ltmp666-Lfunc_begin35          ;     jumps to Ltmp666
	.byte	0                               ;   On action: cleanup
	.uleb128 Ltmp665-Lfunc_begin35          ; >> Call Site 4 <<
	.uleb128 Lfunc_end35-Ltmp665            ;   Call between Ltmp665 and Lfunc_end35
	.byte	0                               ;     has no landing pad
	.byte	0                               ;   On action: cleanup
Lcst_end35:
	.p2align	2, 0x0
                                        ; -- End function
	.section	__TEXT,__text,regular,pure_instructions
	.p2align	2                               ; -- Begin function _ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb.cold.1
__ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb.cold.1: ; @_ZN10DataLoader15load_mnist_dataERKNSt3__112basic_stringIcNS0_11char_traitsIcEENS0_9allocatorIcEEEEbdb.cold.1
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	mov	x19, x1
	mov	x20, x0
	ldr	x8, [x0, #8]
	mov	x0, x1
	cmp	x8, x1
	b.eq	LBB83_6
; %bb.1:
	mov	x21, x8
LBB83_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x21, #-24]!
	cbz	x0, LBB83_4
; %bb.3:                                ;   in Loop: Header=BB83_2 Depth=1
	bl	_OUTLINED_FUNCTION_1
LBB83_4:                                ;   in Loop: Header=BB83_2 Depth=1
	mov	x8, x21
	cmp	x21, x19
	b.ne	LBB83_2
; %bb.5:
	ldr	x0, [x20]
LBB83_6:
	str	x19, [x20, #8]
	bl	__ZdlPv
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	b	_OUTLINED_FUNCTION_3
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm.cold.1
__ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm.cold.1: ; @_ZN10DataLoader19images_to_cnn_inputERKNSt3__16vectorINS1_INS1_IdNS0_9allocatorIdEEEENS2_IS4_EEEENS2_IS6_EEEEmmm.cold.1
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	bl	_OUTLINED_FUNCTION_0
	b.eq	LBB84_6
; %bb.1:
	mov	x21, x2
	mov	x22, x8
LBB84_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, #-24]!
	cbz	x0, LBB84_4
; %bb.3:                                ;   in Loop: Header=BB84_2 Depth=1
	bl	_OUTLINED_FUNCTION_1
LBB84_4:                                ;   in Loop: Header=BB84_2 Depth=1
	mov	x8, x22
	cmp	x22, x19
	b.ne	LBB84_2
; %bb.5:
	ldr	x0, [x21]
LBB84_6:
	str	x19, [x20]
	bl	__ZdlPv
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	b	_OUTLINED_FUNCTION_3
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_.cold.1
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_.cold.1: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2ERKS5_.cold.1
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	bl	_OUTLINED_FUNCTION_0
	b.eq	LBB85_6
; %bb.1:
	mov	x21, x2
	mov	x22, x8
LBB85_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, #-24]!
	cbz	x0, LBB85_4
; %bb.3:                                ;   in Loop: Header=BB85_2 Depth=1
	bl	_OUTLINED_FUNCTION_1
LBB85_4:                                ;   in Loop: Header=BB85_2 Depth=1
	mov	x8, x22
	cmp	x22, x19
	b.ne	LBB85_2
; %bb.5:
	ldr	x0, [x21]
LBB85_6:
	str	x19, [x20]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	b	_OUTLINED_FUNCTION_2
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_.cold.1
__ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_.cold.1: ; @_ZNSt3__16vectorINS0_IdNS_9allocatorIdEEEENS1_IS3_EEEC2INS_11__wrap_iterIPS3_EELi0EEET_SA_.cold.1
	.cfi_startproc
; %bb.0:
	stp	x22, x21, [sp, #-48]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 48
	stp	x20, x19, [sp, #16]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #32]             ; 16-byte Folded Spill
	add	x29, sp, #32
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	bl	_OUTLINED_FUNCTION_0
	b.eq	LBB86_6
; %bb.1:
	mov	x21, x2
	mov	x22, x8
LBB86_2:                                ; =>This Inner Loop Header: Depth=1
	ldr	x0, [x22, #-24]!
	cbz	x0, LBB86_4
; %bb.3:                                ;   in Loop: Header=BB86_2 Depth=1
	bl	_OUTLINED_FUNCTION_1
LBB86_4:                                ;   in Loop: Header=BB86_2 Depth=1
	mov	x8, x22
	cmp	x22, x19
	b.ne	LBB86_2
; %bb.5:
	ldr	x0, [x21]
LBB86_6:
	str	x19, [x20]
	ldp	x29, x30, [sp, #32]             ; 16-byte Folded Reload
	b	_OUTLINED_FUNCTION_2
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_.cold.1
__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_.cold.1: ; @_ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEEC1EmRKS5_.cold.1
	.cfi_startproc
; %bb.0:
	stp	x26, x25, [sp, #-80]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 80
	stp	x24, x23, [sp, #16]             ; 16-byte Folded Spill
	stp	x22, x21, [sp, #32]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #48]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #64]             ; 16-byte Folded Spill
	add	x29, sp, #64
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	.cfi_offset w25, -72
	.cfi_offset w26, -80
	mov	x19, x1
	mov	x20, x0
	ldr	x22, [x0]
	mov	x0, x1
	cmp	x22, x1
	b.eq	LBB87_11
; %bb.1:
	mov	x21, x2
LBB87_2:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB87_4 Depth 2
	mov	x23, x22
	ldr	x24, [x22, #-24]!
	cbz	x24, LBB87_9
; %bb.3:                                ;   in Loop: Header=BB87_2 Depth=1
	ldur	x8, [x23, #-16]
	mov	x0, x24
	cmp	x8, x24
	b.eq	LBB87_8
LBB87_4:                                ;   Parent Loop BB87_2 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x25, x8
	ldr	x0, [x25, #-24]!
	cbz	x0, LBB87_6
; %bb.5:                                ;   in Loop: Header=BB87_4 Depth=2
	bl	_OUTLINED_FUNCTION_1
LBB87_6:                                ;   in Loop: Header=BB87_4 Depth=2
	mov	x8, x25
	cmp	x25, x24
	b.ne	LBB87_4
; %bb.7:                                ;   in Loop: Header=BB87_2 Depth=1
	ldr	x0, [x22]
LBB87_8:                                ;   in Loop: Header=BB87_2 Depth=1
	stur	x24, [x23, #-16]
	bl	__ZdlPv
LBB87_9:                                ;   in Loop: Header=BB87_2 Depth=1
	cmp	x22, x19
	b.ne	LBB87_2
; %bb.10:
	ldr	x0, [x21]
LBB87_11:
	str	x19, [x20]
	ldp	x29, x30, [sp, #64]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #48]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #32]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp, #16]             ; 16-byte Folded Reload
	ldp	x26, x25, [sp], #80             ; 16-byte Folded Reload
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function _ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m.cold.1
__ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m.cold.1: ; @_ZNSt3__16vectorINS0_INS0_IdNS_9allocatorIdEEEENS1_IS3_EEEENS1_IS5_EEE16__init_with_sizeB8ue170006IPS5_S9_EEvT_T0_m.cold.1
	.cfi_startproc
; %bb.0:
	stp	x24, x23, [sp, #-64]!           ; 16-byte Folded Spill
	.cfi_def_cfa_offset 64
	stp	x22, x21, [sp, #16]             ; 16-byte Folded Spill
	stp	x20, x19, [sp, #32]             ; 16-byte Folded Spill
	stp	x29, x30, [sp, #48]             ; 16-byte Folded Spill
	add	x29, sp, #48
	.cfi_def_cfa w29, 16
	.cfi_offset w30, -8
	.cfi_offset w29, -16
	.cfi_offset w19, -24
	.cfi_offset w20, -32
	.cfi_offset w21, -40
	.cfi_offset w22, -48
	.cfi_offset w23, -56
	.cfi_offset w24, -64
	mov	x19, x1
	mov	x20, x0
	mov	x21, x0
LBB88_1:                                ; =>This Loop Header: Depth=1
                                        ;     Child Loop BB88_3 Depth 2
	ldr	x22, [x21, #-24]!
	cbz	x22, LBB88_8
; %bb.2:                                ;   in Loop: Header=BB88_1 Depth=1
	ldur	x8, [x20, #-16]
	mov	x0, x22
	cmp	x8, x22
	b.eq	LBB88_7
LBB88_3:                                ;   Parent Loop BB88_1 Depth=1
                                        ; =>  This Inner Loop Header: Depth=2
	mov	x23, x8
	ldr	x0, [x23, #-24]!
	cbz	x0, LBB88_5
; %bb.4:                                ;   in Loop: Header=BB88_3 Depth=2
	bl	_OUTLINED_FUNCTION_1
LBB88_5:                                ;   in Loop: Header=BB88_3 Depth=2
	mov	x8, x23
	cmp	x23, x22
	b.ne	LBB88_3
; %bb.6:                                ;   in Loop: Header=BB88_1 Depth=1
	ldr	x0, [x21]
LBB88_7:                                ;   in Loop: Header=BB88_1 Depth=1
	stur	x22, [x20, #-16]
	bl	__ZdlPv
LBB88_8:                                ;   in Loop: Header=BB88_1 Depth=1
	mov	x20, x21
	cmp	x21, x19
	b.ne	LBB88_1
; %bb.9:
	ldp	x29, x30, [sp, #48]             ; 16-byte Folded Reload
	ldp	x20, x19, [sp, #32]             ; 16-byte Folded Reload
	ldp	x22, x21, [sp, #16]             ; 16-byte Folded Reload
	ldp	x24, x23, [sp], #64             ; 16-byte Folded Reload
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_0
_OUTLINED_FUNCTION_0:                   ; @OUTLINED_FUNCTION_0 Function
	.cfi_startproc
; %bb.0:
	mov	x19, x1
	mov	x20, x0
	ldr	x8, [x0]
	mov	x0, x1
	cmp	x8, x1
	ret
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_1
_OUTLINED_FUNCTION_1:                   ; @OUTLINED_FUNCTION_1 Thunk
	.cfi_startproc
; %bb.0:
	stur	x0, [x8, #-16]
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_2
_OUTLINED_FUNCTION_2:                   ; @OUTLINED_FUNCTION_2 Tail Call
	.cfi_startproc
; %bb.0:
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	b	__ZdlPv
	.cfi_endproc
                                        ; -- End function
	.p2align	2                               ; -- Begin function OUTLINED_FUNCTION_3
_OUTLINED_FUNCTION_3:                   ; @OUTLINED_FUNCTION_3 Tail Call
	.cfi_startproc
; %bb.0:
	ldp	x20, x19, [sp, #16]
	ldp	x22, x21, [sp], #48
	ret
	.cfi_endproc
                                        ; -- End function
	.section	__TEXT,__cstring,cstring_literals
l_.str:                                 ; @.str
	.asciz	"Invalid test data"

l_.str.1:                               ; @.str.1
	.asciz	"Usage: "

l_.str.2:                               ; @.str.2
	.asciz	" <path-to-mnist-csv>"

l_.str.3:                               ; @.str.3
	.asciz	"Loading dataset from: "

l_.str.4:                               ; @.str.4
	.asciz	"Loaded "

l_.str.5:                               ; @.str.5
	.asciz	" training samples"

l_.str.6:                               ; @.str.6
	.asciz	" test samples"

l_.str.7:                               ; @.str.7
	.asciz	"Model created successfully"

l_.str.8:                               ; @.str.8
	.asciz	"Training completed in "

l_.str.9:                               ; @.str.9
	.asciz	" seconds"

l_.str.10:                              ; @.str.10
	.asciz	"Test accuracy: "

l_.str.11:                              ; @.str.11
	.asciz	"%"

l_.str.12:                              ; @.str.12
	.asciz	"Error: "

l_.str.13:                              ; @.str.13
	.asciz	"vector"

l_.str.14:                              ; @.str.14
	.asciz	"Failed to open file: "

l_.str.15:                              ; @.str.15
	.asciz	"basic_string"

	.section	__DATA,__const
	.globl	__ZTV6Conv2D                    ; @_ZTV6Conv2D
	.weak_def_can_be_hidden	__ZTV6Conv2D
	.p2align	3, 0x0
__ZTV6Conv2D:
	.quad	0
	.quad	__ZTI6Conv2D
	.quad	__ZN6Conv2DD1Ev
	.quad	__ZN6Conv2DD0Ev
	.quad	__ZN6Conv2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.quad	__ZN6Conv2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.quad	__ZN5Layer10initializeEmm

	.private_extern	__ZTS6Conv2D            ; @_ZTS6Conv2D
	.section	__TEXT,__const
	.globl	__ZTS6Conv2D
	.weak_definition	__ZTS6Conv2D
__ZTS6Conv2D:
	.asciz	"6Conv2D"

	.private_extern	__ZTS5Layer             ; @_ZTS5Layer
	.globl	__ZTS5Layer
	.weak_definition	__ZTS5Layer
__ZTS5Layer:
	.asciz	"5Layer"

	.private_extern	__ZTI5Layer             ; @_ZTI5Layer
	.section	__DATA,__const
	.globl	__ZTI5Layer
	.weak_definition	__ZTI5Layer
	.p2align	3, 0x0
__ZTI5Layer:
	.quad	__ZTVN10__cxxabiv117__class_type_infoE+16
	.quad	__ZTS5Layer-9223372036854775808

	.private_extern	__ZTI6Conv2D            ; @_ZTI6Conv2D
	.globl	__ZTI6Conv2D
	.weak_definition	__ZTI6Conv2D
	.p2align	3, 0x0
__ZTI6Conv2D:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS6Conv2D-9223372036854775808
	.quad	__ZTI5Layer

	.section	__TEXT,__cstring,cstring_literals
l_.str.16:                              ; @.str.16
	.asciz	"/dev/urandom"

	.section	__DATA,__const
	.globl	__ZTV4ReLU                      ; @_ZTV4ReLU
	.weak_def_can_be_hidden	__ZTV4ReLU
	.p2align	3, 0x0
__ZTV4ReLU:
	.quad	0
	.quad	__ZTI4ReLU
	.quad	__ZN4ReLUD1Ev
	.quad	__ZN4ReLUD0Ev
	.quad	__ZN4ReLU7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.quad	__ZN4ReLU8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.quad	__ZN5Layer10initializeEmm

	.private_extern	__ZTS4ReLU              ; @_ZTS4ReLU
	.section	__TEXT,__const
	.globl	__ZTS4ReLU
	.weak_definition	__ZTS4ReLU
__ZTS4ReLU:
	.asciz	"4ReLU"

	.private_extern	__ZTI4ReLU              ; @_ZTI4ReLU
	.section	__DATA,__const
	.globl	__ZTI4ReLU
	.weak_definition	__ZTI4ReLU
	.p2align	3, 0x0
__ZTI4ReLU:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS4ReLU-9223372036854775808
	.quad	__ZTI5Layer

	.globl	__ZTV9MaxPool2D                 ; @_ZTV9MaxPool2D
	.weak_def_can_be_hidden	__ZTV9MaxPool2D
	.p2align	3, 0x0
__ZTV9MaxPool2D:
	.quad	0
	.quad	__ZTI9MaxPool2D
	.quad	__ZN9MaxPool2DD1Ev
	.quad	__ZN9MaxPool2DD0Ev
	.quad	__ZN9MaxPool2D7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.quad	__ZN9MaxPool2D8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.quad	__ZN5Layer10initializeEmm

	.private_extern	__ZTS9MaxPool2D         ; @_ZTS9MaxPool2D
	.section	__TEXT,__const
	.globl	__ZTS9MaxPool2D
	.weak_definition	__ZTS9MaxPool2D
__ZTS9MaxPool2D:
	.asciz	"9MaxPool2D"

	.private_extern	__ZTI9MaxPool2D         ; @_ZTI9MaxPool2D
	.section	__DATA,__const
	.globl	__ZTI9MaxPool2D
	.weak_definition	__ZTI9MaxPool2D
	.p2align	3, 0x0
__ZTI9MaxPool2D:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS9MaxPool2D-9223372036854775808
	.quad	__ZTI5Layer

	.globl	__ZTV7Flatten                   ; @_ZTV7Flatten
	.weak_def_can_be_hidden	__ZTV7Flatten
	.p2align	3, 0x0
__ZTV7Flatten:
	.quad	0
	.quad	__ZTI7Flatten
	.quad	__ZN7FlattenD1Ev
	.quad	__ZN7FlattenD0Ev
	.quad	__ZN7Flatten7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.quad	__ZN7Flatten8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.quad	__ZN5Layer10initializeEmm

	.private_extern	__ZTS7Flatten           ; @_ZTS7Flatten
	.section	__TEXT,__const
	.globl	__ZTS7Flatten
	.weak_definition	__ZTS7Flatten
__ZTS7Flatten:
	.asciz	"7Flatten"

	.private_extern	__ZTI7Flatten           ; @_ZTI7Flatten
	.section	__DATA,__const
	.globl	__ZTI7Flatten
	.weak_definition	__ZTI7Flatten
	.p2align	3, 0x0
__ZTI7Flatten:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS7Flatten-9223372036854775808
	.quad	__ZTI5Layer

	.globl	__ZTV5Dense                     ; @_ZTV5Dense
	.weak_def_can_be_hidden	__ZTV5Dense
	.p2align	3, 0x0
__ZTV5Dense:
	.quad	0
	.quad	__ZTI5Dense
	.quad	__ZN5DenseD1Ev
	.quad	__ZN5DenseD0Ev
	.quad	__ZN5Dense7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.quad	__ZN5Dense8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.quad	__ZN5Dense10initializeEmm

	.private_extern	__ZTS5Dense             ; @_ZTS5Dense
	.section	__TEXT,__const
	.globl	__ZTS5Dense
	.weak_definition	__ZTS5Dense
__ZTS5Dense:
	.asciz	"5Dense"

	.private_extern	__ZTI5Dense             ; @_ZTI5Dense
	.section	__DATA,__const
	.globl	__ZTI5Dense
	.weak_definition	__ZTI5Dense
	.p2align	3, 0x0
__ZTI5Dense:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS5Dense-9223372036854775808
	.quad	__ZTI5Layer

	.globl	__ZTV7Softmax                   ; @_ZTV7Softmax
	.weak_def_can_be_hidden	__ZTV7Softmax
	.p2align	3, 0x0
__ZTV7Softmax:
	.quad	0
	.quad	__ZTI7Softmax
	.quad	__ZN7SoftmaxD1Ev
	.quad	__ZN7SoftmaxD0Ev
	.quad	__ZN7Softmax7forwardERKNSt3__16vectorIdNS0_9allocatorIdEEEE
	.quad	__ZN7Softmax8backwardERKNSt3__16vectorIdNS0_9allocatorIdEEEEd
	.quad	__ZN5Layer10initializeEmm

	.private_extern	__ZTS7Softmax           ; @_ZTS7Softmax
	.section	__TEXT,__const
	.globl	__ZTS7Softmax
	.weak_definition	__ZTS7Softmax
__ZTS7Softmax:
	.asciz	"7Softmax"

	.private_extern	__ZTI7Softmax           ; @_ZTI7Softmax
	.section	__DATA,__const
	.globl	__ZTI7Softmax
	.weak_definition	__ZTI7Softmax
	.p2align	3, 0x0
__ZTI7Softmax:
	.quad	__ZTVN10__cxxabiv120__si_class_type_infoE+16
	.quad	__ZTS7Softmax-9223372036854775808
	.quad	__ZTI5Layer

.subsections_via_symbols
