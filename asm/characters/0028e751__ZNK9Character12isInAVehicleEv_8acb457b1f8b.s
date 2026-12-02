/* _ZNK9Character12isInAVehicleEv
 * Character::isInAVehicle() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62393
 * Address: 0x0028e751  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62393
 * Status: analysis listing
 */

0028e750 <_ZNK9Character12isInAVehicleEv>:
  28e750:	b570      	push	{r4, r5, r6, lr}
  28e752:	4d0e      	ldr	r5, [pc, #56]	(28e78c <_ZNK9Character12isInAVehicleEv+0x3c>)
  28e754:	1c04      	adds	r4, r0, #0
  28e756:	5943      	ldr	r3, [r0, r5]
  28e758:	055a      	lsls	r2, r3, #21
  28e75a:	d403      	bmi.n	28e764 <_ZNK9Character12isInAVehicleEv+0x14>
  28e75c:	2000      	movs	r0, #0
  28e75e:	019a      	lsls	r2, r3, #6
  28e760:	d40b      	bmi.n	28e77a <_ZNK9Character12isInAVehicleEv+0x2a>
  28e762:	bd70      	pop	{r4, r5, r6, pc}
  28e764:	6802      	ldr	r2, [r0, #0]
  28e766:	2386      	movs	r3, #134
  28e768:	005b      	lsls	r3, r3, #1
  28e76a:	58d3      	ldr	r3, [r2, r3]
  28e76c:	4798      	blx	r3
  28e76e:	1c03      	adds	r3, r0, #0
  28e770:	2001      	movs	r0, #1
  28e772:	2b00      	cmp	r3, #0
  28e774:	d1f5      	bne.n	28e762 <_ZNK9Character12isInAVehicleEv+0x12>
  28e776:	5963      	ldr	r3, [r4, r5]
  28e778:	e7f0      	b.n	28e75c <_ZNK9Character12isInAVehicleEv+0xc>
  28e77a:	6822      	ldr	r2, [r4, #0]
  28e77c:	2386      	movs	r3, #134
  28e77e:	005b      	lsls	r3, r3, #1
  28e780:	58d3      	ldr	r3, [r2, r3]
  28e782:	1c20      	adds	r0, r4, #0
  28e784:	4798      	blx	r3
  28e786:	1e43      	subs	r3, r0, #1
  28e788:	4198      	sbcs	r0, r3
  28e78a:	e7ea      	b.n	28e762 <_ZNK9Character12isInAVehicleEv+0x12>
  28e78c:	00000584 	.word	0x00000584
