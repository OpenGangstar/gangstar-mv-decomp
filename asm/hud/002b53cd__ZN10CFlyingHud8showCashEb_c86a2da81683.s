/* _ZN10CFlyingHud8showCashEb
 * CFlyingHud::showCash(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68100
 * Address: 0x002b53cd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CFlyingHud
 * Source file candidate: CFlyingHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68100
 * Status: analysis listing
 */

002b53cc <_ZN10CFlyingHud8showCashEb>:
  2b53cc:	2900      	cmp	r1, #0
  2b53ce:	d104      	bne.n	2b53da <_ZN10CFlyingHud8showCashEb+0xe>
  2b53d0:	6882      	ldr	r2, [r0, #8]
  2b53d2:	4b05      	ldr	r3, [pc, #20]	(2b53e8 <_ZN10CFlyingHud8showCashEb+0x1c>)
  2b53d4:	4013      	ands	r3, r2
  2b53d6:	6083      	str	r3, [r0, #8]
  2b53d8:	4770      	bx	lr
  2b53da:	6882      	ldr	r2, [r0, #8]
  2b53dc:	2380      	movs	r3, #128
  2b53de:	019b      	lsls	r3, r3, #6
  2b53e0:	4313      	orrs	r3, r2
  2b53e2:	6083      	str	r3, [r0, #8]
  2b53e4:	e7f8      	b.n	2b53d8 <_ZN10CFlyingHud8showCashEb+0xc>
  2b53e6:	46c0      	nop			(mov r8, r8)
  2b53e8:	ffffdfff 	.word	0xffffdfff
