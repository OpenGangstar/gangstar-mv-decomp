/* _ZNK8Behavior4exitEP11LevelObject
 * Behavior::exit(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68899
 * Address: 0x002c886d  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68899
 * Status: analysis listing
 */

002c886c <_ZNK8Behavior4exitEP11LevelObject>:
  2c886c:	b570      	push	{r4, r5, r6, lr}
  2c886e:	1c04      	adds	r4, r0, #0
  2c8870:	6a40      	ldr	r0, [r0, #36]
  2c8872:	1c0d      	adds	r5, r1, #0
  2c8874:	2800      	cmp	r0, #0
  2c8876:	d00c      	beq.n	2c8892 <_ZNK8Behavior4exitEP11LevelObject+0x26>
  2c8878:	2102      	movs	r1, #2
  2c887a:	f01f f91b 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2c887e:	6a63      	ldr	r3, [r4, #36]
  2c8880:	2100      	movs	r1, #0
  2c8882:	615d      	str	r5, [r3, #20]
  2c8884:	6a60      	ldr	r0, [r4, #36]
  2c8886:	f01f fa8f 	bl	2e7da8 <_ZN6Script6updateEi>
  2c888a:	6a60      	ldr	r0, [r4, #36]
  2c888c:	2100      	movs	r1, #0
  2c888e:	f01f f911 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2c8892:	6ae0      	ldr	r0, [r4, #44]
  2c8894:	2800      	cmp	r0, #0
  2c8896:	d003      	beq.n	2c88a0 <_ZNK8Behavior4exitEP11LevelObject+0x34>
  2c8898:	6803      	ldr	r3, [r0, #0]
  2c889a:	1c29      	adds	r1, r5, #0
  2c889c:	691b      	ldr	r3, [r3, #16]
  2c889e:	4798      	blx	r3
  2c88a0:	bd70      	pop	{r4, r5, r6, pc}
