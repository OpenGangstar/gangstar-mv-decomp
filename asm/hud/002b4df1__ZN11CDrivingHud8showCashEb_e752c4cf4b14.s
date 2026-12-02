/* _ZN11CDrivingHud8showCashEb
 * CDrivingHud::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64159
 * Address: 0x002b4df1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CDrivingHud
 * Source file candidate: CDrivingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64159
 * Status: analysis listing
 */

002b4df0 <_ZN11CDrivingHud8showCashEb>:
  2b4df0:	2900      	cmp	r1, #0
  2b4df2:	d104      	bne.n	2b4dfe <_ZN11CDrivingHud8showCashEb+0xe>
  2b4df4:	6882      	ldr	r2, [r0, #8]
  2b4df6:	4b05      	ldr	r3, [pc, #20]	(2b4e0c <_ZN11CDrivingHud8showCashEb+0x1c>)
  2b4df8:	4013      	ands	r3, r2
  2b4dfa:	6083      	str	r3, [r0, #8]
  2b4dfc:	4770      	bx	lr
  2b4dfe:	6882      	ldr	r2, [r0, #8]
  2b4e00:	2380      	movs	r3, #128
  2b4e02:	019b      	lsls	r3, r3, #6
  2b4e04:	4313      	orrs	r3, r2
  2b4e06:	6083      	str	r3, [r0, #8]
  2b4e08:	e7f8      	b.n	2b4dfc <_ZN11CDrivingHud8showCashEb+0xc>
  2b4e0a:	46c0      	nop			(mov r8, r8)
  2b4e0c:	ffffdfff 	.word	0xffffdfff
