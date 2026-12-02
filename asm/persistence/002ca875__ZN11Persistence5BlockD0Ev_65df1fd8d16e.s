/* _ZN11Persistence5BlockD0Ev
 * Persistence::Block::~Block()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50000
 * Address: 0x002ca875  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:Persistence
 * Source file candidate: Persistence.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50000
 * Status: analysis listing
 */

002ca874 <_ZN11Persistence5BlockD0Ev>:
  2ca874:	b510      	push	{r4, lr}
  2ca876:	4b05      	ldr	r3, [pc, #20]	(2ca88c <_ZN11Persistence5BlockD0Ev+0x18>)
  2ca878:	4a05      	ldr	r2, [pc, #20]	(2ca890 <_ZN11Persistence5BlockD0Ev+0x1c>)
  2ca87a:	1c04      	adds	r4, r0, #0
  2ca87c:	447b      	add	r3, pc
  2ca87e:	589a      	ldr	r2, [r3, r2]
  2ca880:	3208      	adds	r2, #8
  2ca882:	6002      	str	r2, [r0, #0]
  2ca884:	f7b6 fdce 	bl	281424 <_ZdlPv>
  2ca888:	1c20      	adds	r0, r4, #0
  2ca88a:	bd10      	pop	{r4, pc}
  2ca88c:	003a9308 	.word	0x003a9308
  2ca890:	00002d38 	.word	0x00002d38
