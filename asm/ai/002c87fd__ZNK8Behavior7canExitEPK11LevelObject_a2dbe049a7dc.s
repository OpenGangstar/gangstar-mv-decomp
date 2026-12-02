/* _ZNK8Behavior7canExitEPK11LevelObject
 * Behavior::canExit(LevelObject const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55902
 * Address: 0x002c87fd  Size: 0x36
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:Behavior
 * Source file candidate: Behavior.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55902
 * Status: analysis listing
 */

002c87fc <_ZNK8Behavior7canExitEPK11LevelObject>:
  2c87fc:	b530      	push	{r4, r5, lr}
  2c87fe:	6883      	ldr	r3, [r0, #8]
  2c8800:	b083      	sub	sp, #12
  2c8802:	1c04      	adds	r4, r0, #0
  2c8804:	1c0d      	adds	r5, r1, #0
  2c8806:	9301      	str	r3, [sp, #4]
  2c8808:	2b00      	cmp	r3, #0
  2c880a:	d007      	beq.n	2c881c <_ZNK8Behavior7canExitEPK11LevelObject+0x20>
  2c880c:	a801      	add	r0, sp, #4
  2c880e:	2200      	movs	r2, #0
  2c8810:	f001 f97e 	bl	2c9b10 <_ZN9Predicate8evaluateERPiPK11LevelObjectb>
  2c8814:	1c03      	adds	r3, r0, #0
  2c8816:	2000      	movs	r0, #0
  2c8818:	2b00      	cmp	r3, #0
  2c881a:	d008      	beq.n	2c882e <_ZNK8Behavior7canExitEPK11LevelObject+0x32>
  2c881c:	6ae2      	ldr	r2, [r4, #44]
  2c881e:	2001      	movs	r0, #1
  2c8820:	2a00      	cmp	r2, #0
  2c8822:	d004      	beq.n	2c882e <_ZNK8Behavior7canExitEPK11LevelObject+0x32>
  2c8824:	6813      	ldr	r3, [r2, #0]
  2c8826:	1c10      	adds	r0, r2, #0
  2c8828:	1c29      	adds	r1, r5, #0
  2c882a:	685b      	ldr	r3, [r3, #4]
  2c882c:	4798      	blx	r3
  2c882e:	b003      	add	sp, #12
  2c8830:	bd30      	pop	{r4, r5, pc}
