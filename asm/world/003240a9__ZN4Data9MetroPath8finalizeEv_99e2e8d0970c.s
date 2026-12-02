/* _ZN4Data9MetroPath8finalizeEv
 * Data::MetroPath::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61267
 * Address: 0x003240a9  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: explicit Data record responsibility:MetroPath:Data::MetroPath
 * Source file candidate: Metro.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61267
 * Status: analysis listing
 */

003240a8 <_ZN4Data9MetroPath8finalizeEv>:
  3240a8:	b510      	push	{r4, lr}
  3240aa:	1c04      	adds	r4, r0, #0
  3240ac:	6880      	ldr	r0, [r0, #8]
  3240ae:	2800      	cmp	r0, #0
  3240b0:	d004      	beq.n	3240bc <_ZN4Data9MetroPath8finalizeEv+0x14>
  3240b2:	f75d f9b1 	bl	281418 <_ZdaPv>
  3240b6:	2300      	movs	r3, #0
  3240b8:	60a3      	str	r3, [r4, #8]
  3240ba:	6063      	str	r3, [r4, #4]
  3240bc:	6960      	ldr	r0, [r4, #20]
  3240be:	2800      	cmp	r0, #0
  3240c0:	d004      	beq.n	3240cc <_ZN4Data9MetroPath8finalizeEv+0x24>
  3240c2:	f75d f9a9 	bl	281418 <_ZdaPv>
  3240c6:	2300      	movs	r3, #0
  3240c8:	6163      	str	r3, [r4, #20]
  3240ca:	6123      	str	r3, [r4, #16]
  3240cc:	bd10      	pop	{r4, pc}
