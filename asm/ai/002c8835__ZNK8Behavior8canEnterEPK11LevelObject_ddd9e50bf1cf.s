/* _ZNK8Behavior8canEnterEPK11LevelObject
 * Behavior::canEnter(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52552
 * Address: 0x002c8835  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52552
 * Status: analysis listing
 */

002c8834 <_ZNK8Behavior8canEnterEPK11LevelObject>:
  2c8834:	b530      	push	{r4, r5, lr}
  2c8836:	6843      	ldr	r3, [r0, #4]
  2c8838:	b083      	sub	sp, #12
  2c883a:	1c04      	adds	r4, r0, #0
  2c883c:	1c0d      	adds	r5, r1, #0
  2c883e:	9301      	str	r3, [sp, #4]
  2c8840:	2b00      	cmp	r3, #0
  2c8842:	d007      	beq.n	2c8854 <_ZNK8Behavior8canEnterEPK11LevelObject+0x20>
  2c8844:	a801      	add	r0, sp, #4
  2c8846:	2200      	movs	r2, #0
  2c8848:	f001 f962 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c884c:	1c03      	adds	r3, r0, #0
  2c884e:	2000      	movs	r0, #0
  2c8850:	2b00      	cmp	r3, #0
  2c8852:	d008      	beq.n	2c8866 <_ZNK8Behavior8canEnterEPK11LevelObject+0x32>
  2c8854:	6ae2      	ldr	r2, [r4, #44]
  2c8856:	2001      	movs	r0, #1
  2c8858:	2a00      	cmp	r2, #0
  2c885a:	d004      	beq.n	2c8866 <_ZNK8Behavior8canEnterEPK11LevelObject+0x32>
  2c885c:	6813      	ldr	r3, [r2, #0]
  2c885e:	1c10      	adds	r0, r2, #0
  2c8860:	1c29      	adds	r1, r5, #0
  2c8862:	681b      	ldr	r3, [r3, #0]
  2c8864:	4798      	blx	r3
  2c8866:	b003      	add	sp, #12
  2c8868:	bd30      	pop	{r4, r5, pc}
