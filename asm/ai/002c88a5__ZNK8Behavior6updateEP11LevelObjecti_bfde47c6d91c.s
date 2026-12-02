/* _ZNK8Behavior6updateEP11LevelObjecti
 * Behavior::update(LevelObject*, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52390
 * Address: 0x002c88a5  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52390
 * Status: analysis listing
 */

002c88a4 <_ZNK8Behavior6updateEP11LevelObjecti>:
  2c88a4:	b570      	push	{r4, r5, r6, lr}
  2c88a6:	1c04      	adds	r4, r0, #0
  2c88a8:	6a00      	ldr	r0, [r0, #32]
  2c88aa:	1c0e      	adds	r6, r1, #0
  2c88ac:	1c15      	adds	r5, r2, #0
  2c88ae:	2800      	cmp	r0, #0
  2c88b0:	d00c      	beq.n	2c88cc <_ZNK8Behavior6updateEP11LevelObjecti+0x28>
  2c88b2:	2102      	movs	r1, #2
  2c88b4:	f01f f8fe 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2c88b8:	6a23      	ldr	r3, [r4, #32]
  2c88ba:	1c29      	adds	r1, r5, #0
  2c88bc:	615e      	str	r6, [r3, #20]
  2c88be:	6a20      	ldr	r0, [r4, #32]
  2c88c0:	f01f fa72 	bl	2e7da8 <_ZN6Script6updateEi>
  2c88c4:	6a20      	ldr	r0, [r4, #32]
  2c88c6:	2100      	movs	r1, #0
  2c88c8:	f01f f8f4 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2c88cc:	6ae0      	ldr	r0, [r4, #44]
  2c88ce:	2800      	cmp	r0, #0
  2c88d0:	d004      	beq.n	2c88dc <_ZNK8Behavior6updateEP11LevelObjecti+0x38>
  2c88d2:	6803      	ldr	r3, [r0, #0]
  2c88d4:	1c31      	adds	r1, r6, #0
  2c88d6:	1c2a      	adds	r2, r5, #0
  2c88d8:	68db      	ldr	r3, [r3, #12]
  2c88da:	4798      	blx	r3
  2c88dc:	bd70      	pop	{r4, r5, r6, pc}
