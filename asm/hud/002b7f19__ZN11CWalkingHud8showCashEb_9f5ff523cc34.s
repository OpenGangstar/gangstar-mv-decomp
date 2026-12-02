/* _ZN11CWalkingHud8showCashEb
 * CWalkingHud::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56960
 * Address: 0x002b7f19  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CWalkingHud
 * Source file candidate: CWalkingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56960
 * Status: analysis listing
 */

002b7f18 <_ZN11CWalkingHud8showCashEb>:
  2b7f18:	2900      	cmp	r1, #0
  2b7f1a:	d104      	bne.n	2b7f26 <_ZN11CWalkingHud8showCashEb+0xe>
  2b7f1c:	6882      	ldr	r2, [r0, #8]
  2b7f1e:	4b05      	ldr	r3, [pc, #20]	(2b7f34 <_ZN11CWalkingHud8showCashEb+0x1c>)
  2b7f20:	4013      	ands	r3, r2
  2b7f22:	6083      	str	r3, [r0, #8]
  2b7f24:	4770      	bx	lr
  2b7f26:	6882      	ldr	r2, [r0, #8]
  2b7f28:	2380      	movs	r3, #128
  2b7f2a:	019b      	lsls	r3, r3, #6
  2b7f2c:	4313      	orrs	r3, r2
  2b7f2e:	6083      	str	r3, [r0, #8]
  2b7f30:	e7f8      	b.n	2b7f24 <_ZN11CWalkingHud8showCashEb+0xc>
  2b7f32:	46c0      	nop			(mov r8, r8)
  2b7f34:	ffffdfff 	.word	0xffffdfff
