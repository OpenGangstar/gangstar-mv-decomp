/* _ZNK15TouchScreenBase17getSwipeDirectionEl
 * TouchScreenBase::getSwipeDirection(long) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69354
 * Address: 0x0036777d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenBase
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69354
 * Status: analysis listing
 */

0036777c <_ZNK15TouchScreenBase17getSwipeDirectionEl>:
  36777c:	00cb      	lsls	r3, r1, #3
  36777e:	1a59      	subs	r1, r3, r1
  367780:	00c9      	lsls	r1, r1, #3
  367782:	1840      	adds	r0, r0, r1
  367784:	1c03      	adds	r3, r0, #0
  367786:	3330      	adds	r3, #48
  367788:	791b      	ldrb	r3, [r3, #4]
  36778a:	2b00      	cmp	r3, #0
  36778c:	d006      	beq.n	36779c <_ZNK15TouchScreenBase17getSwipeDirectionEl+0x20>
  36778e:	1c03      	adds	r3, r0, #0
  367790:	3328      	adds	r3, #40
  367792:	781b      	ldrb	r3, [r3, #0]
  367794:	2b00      	cmp	r3, #0
  367796:	d001      	beq.n	36779c <_ZNK15TouchScreenBase17getSwipeDirectionEl+0x20>
  367798:	6b00      	ldr	r0, [r0, #48]
  36779a:	e000      	b.n	36779e <_ZNK15TouchScreenBase17getSwipeDirectionEl+0x22>
  36779c:	2000      	movs	r0, #0
  36779e:	4770      	bx	lr
