/* _ZN10AnimObjectD1Ev
 * AnimObject::~AnimObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51900
 * Address: 0x003630b9  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51900
 * Status: analysis listing
 */

003630b8 <_ZN10AnimObjectD1Ev>:
  3630b8:	b510      	push	{r4, lr}
  3630ba:	4b05      	ldr	r3, [pc, #20]	(3630d0 <_ZN10AnimObjectD1Ev+0x18>)
  3630bc:	4a05      	ldr	r2, [pc, #20]	(3630d4 <_ZN10AnimObjectD1Ev+0x1c>)
  3630be:	1c04      	adds	r4, r0, #0
  3630c0:	447b      	add	r3, pc
  3630c2:	589a      	ldr	r2, [r3, r2]
  3630c4:	3208      	adds	r2, #8
  3630c6:	6002      	str	r2, [r0, #0]
  3630c8:	f7ff ffa2 	bl	363010 <_ZN10AnimObject6UnloadEv>
  3630cc:	1c20      	adds	r0, r4, #0
  3630ce:	bd10      	pop	{r4, pc}
  3630d0:	00310ac4 	.word	0x00310ac4
  3630d4:	000032e0 	.word	0x000032e0
