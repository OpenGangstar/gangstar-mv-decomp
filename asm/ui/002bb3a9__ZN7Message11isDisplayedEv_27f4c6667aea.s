/* _ZN7Message11isDisplayedEv
 * Message::isDisplayed()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65793
 * Address: 0x002bb3a9  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Message
 * Source file candidate: Message.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65793
 * Status: analysis listing
 */

002bb3a8 <_ZN7Message11isDisplayedEv>:
  2bb3a8:	2294      	movs	r2, #148
  2bb3aa:	5c82      	ldrb	r2, [r0, r2]
  2bb3ac:	1c03      	adds	r3, r0, #0
  2bb3ae:	2a00      	cmp	r2, #0
  2bb3b0:	d003      	beq.n	2bb3ba <_ZN7Message11isDisplayedEv+0x12>
  2bb3b2:	2295      	movs	r2, #149
  2bb3b4:	5c82      	ldrb	r2, [r0, r2]
  2bb3b6:	2a00      	cmp	r2, #0
  2bb3b8:	d004      	beq.n	2bb3c4 <_ZN7Message11isDisplayedEv+0x1c>
  2bb3ba:	6ed8      	ldr	r0, [r3, #108]
  2bb3bc:	3001      	adds	r0, #1
  2bb3be:	1e43      	subs	r3, r0, #1
  2bb3c0:	4198      	sbcs	r0, r3
  2bb3c2:	4770      	bx	lr
  2bb3c4:	6e82      	ldr	r2, [r0, #104]
  2bb3c6:	2001      	movs	r0, #1
  2bb3c8:	2a00      	cmp	r2, #0
  2bb3ca:	dcfa      	bgt.n	2bb3c2 <_ZN7Message11isDisplayedEv+0x1a>
  2bb3cc:	e7f5      	b.n	2bb3ba <_ZN7Message11isDisplayedEv+0x12>
