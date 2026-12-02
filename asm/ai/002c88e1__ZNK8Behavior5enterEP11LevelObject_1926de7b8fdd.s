/* _ZNK8Behavior5enterEP11LevelObject
 * Behavior::enter(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53724
 * Address: 0x002c88e1  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53724
 * Status: analysis listing
 */

002c88e0 <_ZNK8Behavior5enterEP11LevelObject>:
  2c88e0:	b570      	push	{r4, r5, r6, lr}
  2c88e2:	1c04      	adds	r4, r0, #0
  2c88e4:	69c0      	ldr	r0, [r0, #28]
  2c88e6:	1c0d      	adds	r5, r1, #0
  2c88e8:	2800      	cmp	r0, #0
  2c88ea:	d00c      	beq.n	2c8906 <_ZNK8Behavior5enterEP11LevelObject+0x26>
  2c88ec:	2102      	movs	r1, #2
  2c88ee:	f01f f8e1 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2c88f2:	69e3      	ldr	r3, [r4, #28]
  2c88f4:	2100      	movs	r1, #0
  2c88f6:	615d      	str	r5, [r3, #20]
  2c88f8:	69e0      	ldr	r0, [r4, #28]
  2c88fa:	f01f fa55 	bl	2e7da8 <_ZN6Script6updateEi>
  2c88fe:	69e0      	ldr	r0, [r4, #28]
  2c8900:	2100      	movs	r1, #0
  2c8902:	f01f f8d7 	bl	2e7ab4 <_ZN6Script5resetENS_6eStateE>
  2c8906:	6ae0      	ldr	r0, [r4, #44]
  2c8908:	2800      	cmp	r0, #0
  2c890a:	d003      	beq.n	2c8914 <_ZNK8Behavior5enterEP11LevelObject+0x34>
  2c890c:	6803      	ldr	r3, [r0, #0]
  2c890e:	1c29      	adds	r1, r5, #0
  2c8910:	689b      	ldr	r3, [r3, #8]
  2c8912:	4798      	blx	r3
  2c8914:	bd70      	pop	{r4, r5, r6, pc}
