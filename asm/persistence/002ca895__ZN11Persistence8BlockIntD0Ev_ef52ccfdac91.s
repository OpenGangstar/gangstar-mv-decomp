/* _ZN11Persistence8BlockIntD0Ev
 * Persistence::BlockInt::~BlockInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64308
 * Address: 0x002ca895  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64308
 * Status: analysis listing
 */

002ca894 <_ZN11Persistence8BlockIntD0Ev>:
  2ca894:	b510      	push	{r4, lr}
  2ca896:	4b05      	ldr	r3, [pc, #20]	(2ca8ac <_ZN11Persistence8BlockIntD0Ev+0x18>)
  2ca898:	4a05      	ldr	r2, [pc, #20]	(2ca8b0 <_ZN11Persistence8BlockIntD0Ev+0x1c>)
  2ca89a:	1c04      	adds	r4, r0, #0
  2ca89c:	447b      	add	r3, pc
  2ca89e:	589a      	ldr	r2, [r3, r2]
  2ca8a0:	3208      	adds	r2, #8
  2ca8a2:	6002      	str	r2, [r0, #0]
  2ca8a4:	f7b6 fdbe 	bl	281424 <_ZdlPv>
  2ca8a8:	1c20      	adds	r0, r4, #0
  2ca8aa:	bd10      	pop	{r4, pc}
  2ca8ac:	003a92e8 	.word	0x003a92e8
  2ca8b0:	00002d38 	.word	0x00002d38
