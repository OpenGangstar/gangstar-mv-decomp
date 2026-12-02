/* _ZN10AnimObjectD2Ev
 * AnimObject::~AnimObject()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50084
 * Address: 0x00363099  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50084
 * Status: analysis listing
 */

00363098 <_ZN10AnimObjectD2Ev>:
  363098:	b510      	push	{r4, lr}
  36309a:	4b05      	ldr	r3, [pc, #20]	(3630b0 <_ZN10AnimObjectD2Ev+0x18>)
  36309c:	4a05      	ldr	r2, [pc, #20]	(3630b4 <_ZN10AnimObjectD2Ev+0x1c>)
  36309e:	1c04      	adds	r4, r0, #0
  3630a0:	447b      	add	r3, pc
  3630a2:	589a      	ldr	r2, [r3, r2]
  3630a4:	3208      	adds	r2, #8
  3630a6:	6002      	str	r2, [r0, #0]
  3630a8:	f7ff ffb2 	bl	363010 <_ZN10AnimObject6UnloadEv>
  3630ac:	1c20      	adds	r0, r4, #0
  3630ae:	bd10      	pop	{r4, pc}
  3630b0:	00310ae4 	.word	0x00310ae4
  3630b4:	000032e0 	.word	0x000032e0
