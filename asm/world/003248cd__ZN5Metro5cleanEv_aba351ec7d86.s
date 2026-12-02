/* _ZN5Metro5cleanEv
 * Metro::clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48214
 * Address: 0x003248cd  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Metro
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48214
 * Status: analysis listing
 */

003248cc <_ZN5Metro5cleanEv>:
  3248cc:	b570      	push	{r4, r5, r6, lr}
  3248ce:	4d0f      	ldr	r5, [pc, #60]	(32490c <_ZN5Metro5cleanEv+0x40>)
  3248d0:	6986      	ldr	r6, [r0, #24]
  3248d2:	1c04      	adds	r4, r0, #0
  3248d4:	447d      	add	r5, pc
  3248d6:	2e00      	cmp	r6, #0
  3248d8:	d007      	beq.n	3248ea <_ZN5Metro5cleanEv+0x1e>
  3248da:	1c30      	adds	r0, r6, #0
  3248dc:	f787 fd0e 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  3248e0:	1c30      	adds	r0, r6, #0
  3248e2:	f75c fd9f 	bl	281424 <_ZdlPv>
  3248e6:	2300      	movs	r3, #0
  3248e8:	61a3      	str	r3, [r4, #24]
  3248ea:	6ae3      	ldr	r3, [r4, #44]
  3248ec:	2b00      	cmp	r3, #0
  3248ee:	d00b      	beq.n	324908 <_ZN5Metro5cleanEv+0x3c>
  3248f0:	2290      	movs	r2, #144
  3248f2:	5898      	ldr	r0, [r3, r2]
  3248f4:	f75c fd96 	bl	281424 <_ZdlPv>
  3248f8:	4b05      	ldr	r3, [pc, #20]	(324910 <_ZN5Metro5cleanEv+0x44>)
  3248fa:	6ae1      	ldr	r1, [r4, #44]
  3248fc:	58eb      	ldr	r3, [r5, r3]
  3248fe:	6818      	ldr	r0, [r3, #0]
  324900:	f248 f92e 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  324904:	2300      	movs	r3, #0
  324906:	62e3      	str	r3, [r4, #44]
  324908:	bd70      	pop	{r4, r5, r6, pc}
  32490a:	46c0      	nop			(mov r8, r8)
  32490c:	0034f2b0 	.word	0x0034f2b0
  324910:	000012ac 	.word	0x000012ac
