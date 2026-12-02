/* _ZN11Persistence12BlockIntPairD0Ev
 * Persistence::BlockIntPair::~BlockIntPair()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59603
 * Address: 0x002ca8b5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59603
 * Status: analysis listing
 */

002ca8b4 <_ZN11Persistence12BlockIntPairD0Ev>:
  2ca8b4:	b510      	push	{r4, lr}
  2ca8b6:	4b05      	ldr	r3, [pc, #20]	(2ca8cc <_ZN11Persistence12BlockIntPairD0Ev+0x18>)
  2ca8b8:	4a05      	ldr	r2, [pc, #20]	(2ca8d0 <_ZN11Persistence12BlockIntPairD0Ev+0x1c>)
  2ca8ba:	1c04      	adds	r4, r0, #0
  2ca8bc:	447b      	add	r3, pc
  2ca8be:	589a      	ldr	r2, [r3, r2]
  2ca8c0:	3208      	adds	r2, #8
  2ca8c2:	6002      	str	r2, [r0, #0]
  2ca8c4:	f7b6 fdae 	bl	281424 <_ZdlPv>
  2ca8c8:	1c20      	adds	r0, r4, #0
  2ca8ca:	bd10      	pop	{r4, pc}
  2ca8cc:	003a92c8 	.word	0x003a92c8
  2ca8d0:	00002d38 	.word	0x00002d38
