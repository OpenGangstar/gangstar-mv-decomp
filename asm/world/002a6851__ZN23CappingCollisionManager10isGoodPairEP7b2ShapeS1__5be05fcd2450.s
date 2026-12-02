/* _ZN23CappingCollisionManager10isGoodPairEP7b2ShapeS1_
 * CappingCollisionManager::isGoodPair(b2Shape*, b2Shape*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65176
 * Address: 0x002a6851  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CappingCollisionManager; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65176
 * Status: analysis listing
 */

002a6850 <_ZN23CappingCollisionManager10isGoodPairEP7b2ShapeS1_>:
  2a6850:	b570      	push	{r4, r5, r6, lr}
  2a6852:	b082      	sub	sp, #8
  2a6854:	1c06      	adds	r6, r0, #0
  2a6856:	1c0d      	adds	r5, r1, #0
  2a6858:	1c13      	adds	r3, r2, #0
  2a685a:	4668      	mov	r0, sp
  2a685c:	1c31      	adds	r1, r6, #0
  2a685e:	1c2a      	adds	r2, r5, #0
  2a6860:	f7ff ff98 	bl	2a6794 <_ZN23CappingCollisionManager7arrangeEP7b2ShapeS1_>
  2a6864:	9b00      	ldr	r3, [sp, #0]
  2a6866:	2000      	movs	r0, #0
  2a6868:	2b00      	cmp	r3, #0
  2a686a:	d002      	beq.n	2a6872 <_ZN23CappingCollisionManager10isGoodPairEP7b2ShapeS1_+0x22>
  2a686c:	9801      	ldr	r0, [sp, #4]
  2a686e:	1e43      	subs	r3, r0, #1
  2a6870:	4198      	sbcs	r0, r3
  2a6872:	b002      	add	sp, #8
  2a6874:	bd70      	pop	{r4, r5, r6, pc}
