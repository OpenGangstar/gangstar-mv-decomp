/* _ZNK11LevelObject15getFrameActionsEv
 * LevelObject::getFrameActions() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61902
 * Address: 0x0029f589  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61902
 * Status: analysis listing
 */

0029f588 <_ZNK11LevelObject15getFrameActionsEv>:
  29f588:	8d00      	ldrh	r0, [r0, #40]
  29f58a:	2303      	movs	r3, #3
  29f58c:	4018      	ands	r0, r3
  29f58e:	2803      	cmp	r0, #3
  29f590:	d000      	beq.n	29f594 <_ZNK11LevelObject15getFrameActionsEv+0xc>
  29f592:	4770      	bx	lr
  29f594:	2001      	movs	r0, #1
  29f596:	4240      	negs	r0, r0
  29f598:	e7fb      	b.n	29f592 <_ZNK11LevelObject15getFrameActionsEv+0xa>
