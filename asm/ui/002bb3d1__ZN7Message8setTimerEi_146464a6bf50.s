/* _ZN7Message8setTimerEi
 * Message::setTimer(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64292
 * Address: 0x002bb3d1  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64292
 * Status: analysis listing
 */

002bb3d0 <_ZN7Message8setTimerEi>:
  2bb3d0:	1c4b      	adds	r3, r1, #1
  2bb3d2:	d004      	beq.n	2bb3de <_ZN7Message8setTimerEi+0xe>
  2bb3d4:	2200      	movs	r2, #0
  2bb3d6:	2395      	movs	r3, #149
  2bb3d8:	6681      	str	r1, [r0, #104]
  2bb3da:	54c2      	strb	r2, [r0, r3]
  2bb3dc:	4770      	bx	lr
  2bb3de:	2201      	movs	r2, #1
  2bb3e0:	2395      	movs	r3, #149
  2bb3e2:	54c2      	strb	r2, [r0, r3]
  2bb3e4:	e7fa      	b.n	2bb3dc <_ZN7Message8setTimerEi+0xc>
