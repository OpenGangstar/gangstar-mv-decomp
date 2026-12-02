/* _ZN6GSFade4ctorEPK12StateMachine
 * GSFade::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55287
 * Address: 0x0029985d  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:GSFade
 * Source file candidate: GSFade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55287
 * Status: analysis listing
 */

0029985c <_ZN6GSFade4ctorEPK12StateMachine>:
  29985c:	b570      	push	{r4, r5, r6, lr}
  29985e:	4c13      	ldr	r4, [pc, #76]	(2998ac <_ZN6GSFade4ctorEPK12StateMachine+0x50>)
  299860:	4b13      	ldr	r3, [pc, #76]	(2998b0 <_ZN6GSFade4ctorEPK12StateMachine+0x54>)
  299862:	1c05      	adds	r5, r0, #0
  299864:	447c      	add	r4, pc
  299866:	58e3      	ldr	r3, [r4, r3]
  299868:	6818      	ldr	r0, [r3, #0]
  29986a:	f0cd fce7 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  29986e:	f06f fa8b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  299872:	f06d fde1 	bl	307438 <_ZN13ScriptManager5pauseEv>
  299876:	4b0f      	ldr	r3, [pc, #60]	(2998b4 <_ZN6GSFade4ctorEPK12StateMachine+0x58>)
  299878:	58e3      	ldr	r3, [r4, r3]
  29987a:	6818      	ldr	r0, [r3, #0]
  29987c:	f01b ff3a 	bl	2b56f4 <_ZN11CHudManager4hideEv>
  299880:	f0bc fb2c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  299884:	f0bb fa90 	bl	354da8 <_ZN11MenuManager9hideTextsEv>
  299888:	2300      	movs	r3, #0
  29988a:	606b      	str	r3, [r5, #4]
  29988c:	23fa      	movs	r3, #250
  29988e:	60eb      	str	r3, [r5, #12]
  299890:	60ab      	str	r3, [r5, #8]
  299892:	4b09      	ldr	r3, [pc, #36]	(2998b8 <_ZN6GSFade4ctorEPK12StateMachine+0x5c>)
  299894:	58e3      	ldr	r3, [r4, r3]
  299896:	6818      	ldr	r0, [r3, #0]
  299898:	6803      	ldr	r3, [r0, #0]
  29989a:	6c5b      	ldr	r3, [r3, #68]
  29989c:	4798      	blx	r3
  29989e:	6128      	str	r0, [r5, #16]
  2998a0:	2800      	cmp	r0, #0
  2998a2:	d001      	beq.n	2998a8 <_ZN6GSFade4ctorEPK12StateMachine+0x4c>
  2998a4:	f0ae fa5a 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  2998a8:	bd70      	pop	{r4, r5, r6, pc}
  2998aa:	46c0      	nop			(mov r8, r8)
  2998ac:	003da320 	.word	0x003da320
  2998b0:	00000554 	.word	0x00000554
  2998b4:	000034a4 	.word	0x000034a4
  2998b8:	00002844 	.word	0x00002844
