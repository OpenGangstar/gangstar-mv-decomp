/* _ZN4Data9MetroPathD1Ev
 * Data::MetroPath::~MetroPath()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59197
 * Address: 0x003240d1  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:MetroPath:Data::MetroPath
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59197
 * Status: analysis listing
 */

003240d0 <_ZN4Data9MetroPathD1Ev>:
  3240d0:	b510      	push	{r4, lr}
  3240d2:	4b09      	ldr	r3, [pc, #36]	(3240f8 <_ZN4Data9MetroPathD1Ev+0x28>)
  3240d4:	4a09      	ldr	r2, [pc, #36]	(3240fc <_ZN4Data9MetroPathD1Ev+0x2c>)
  3240d6:	1c04      	adds	r4, r0, #0
  3240d8:	447b      	add	r3, pc
  3240da:	589a      	ldr	r2, [r3, r2]
  3240dc:	3208      	adds	r2, #8
  3240de:	6002      	str	r2, [r0, #0]
  3240e0:	6880      	ldr	r0, [r0, #8]
  3240e2:	2800      	cmp	r0, #0
  3240e4:	d001      	beq.n	3240ea <_ZN4Data9MetroPathD1Ev+0x1a>
  3240e6:	f75d f997 	bl	281418 <_ZdaPv>
  3240ea:	6960      	ldr	r0, [r4, #20]
  3240ec:	2800      	cmp	r0, #0
  3240ee:	d001      	beq.n	3240f4 <_ZN4Data9MetroPathD1Ev+0x24>
  3240f0:	f75d f992 	bl	281418 <_ZdaPv>
  3240f4:	1c20      	adds	r0, r4, #0
  3240f6:	bd10      	pop	{r4, pc}
  3240f8:	0034faac 	.word	0x0034faac
  3240fc:	0000295c 	.word	0x0000295c
