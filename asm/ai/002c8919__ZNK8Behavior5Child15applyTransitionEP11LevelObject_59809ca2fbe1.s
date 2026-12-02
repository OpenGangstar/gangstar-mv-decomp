/* _ZNK8Behavior5Child15applyTransitionEP11LevelObject
 * Behavior::Child::applyTransition(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50112
 * Address: 0x002c8919  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50112
 * Status: analysis listing
 */

002c8918 <_ZNK8Behavior5Child15applyTransitionEP11LevelObject>:
  2c8918:	b570      	push	{r4, r5, r6, lr}
  2c891a:	1c04      	adds	r4, r0, #0
  2c891c:	6900      	ldr	r0, [r0, #16]
  2c891e:	1c0d      	adds	r5, r1, #0
  2c8920:	2800      	cmp	r0, #0
  2c8922:	d00c      	beq.n	2c893e <_ZNK8Behavior5Child15applyTransitionEP11LevelObject+0x26>
  2c8924:	2102      	movs	r1, #2
  2c8926:	f01f f8c5 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2c892a:	6923      	ldr	r3, [r4, #16]
  2c892c:	2100      	movs	r1, #0
  2c892e:	615d      	str	r5, [r3, #20]
  2c8930:	6920      	ldr	r0, [r4, #16]
  2c8932:	f01f fa39 	bl	2e7da8 <_ZN6Script6updateEi>
  2c8936:	6920      	ldr	r0, [r4, #16]
  2c8938:	2100      	movs	r1, #0
  2c893a:	f01f f8bb 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2c893e:	bd70      	pop	{r4, r5, r6, pc}
