/* _ZN13EvNPCAttackedD0Ev
 * EvNPCAttacked::~EvNPCAttacked()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50311
 * Address: 0x00325ee5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:EvNPCAttacked; source-marker subsystem differs:ai
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50311
 * Status: analysis listing
 */

00325ee4 <_ZN13EvNPCAttackedD0Ev>:
  325ee4:	b510      	push	{r4, lr}
  325ee6:	4b05      	ldr	r3, [pc, #20]	(325efc <_ZN13EvNPCAttackedD0Ev+0x18>)
  325ee8:	4a05      	ldr	r2, [pc, #20]	(325f00 <_ZN13EvNPCAttackedD0Ev+0x1c>)
  325eea:	1c04      	adds	r4, r0, #0
  325eec:	447b      	add	r3, pc
  325eee:	589a      	ldr	r2, [r3, r2]
  325ef0:	3208      	adds	r2, #8
  325ef2:	6002      	str	r2, [r0, #0]
  325ef4:	f75b fa96 	bl	281424 <_ZdlPv>
  325ef8:	1c20      	adds	r0, r4, #0
  325efa:	bd10      	pop	{r4, pc}
  325efc:	0034dc98 	.word	0x0034dc98
  325f00:	0000092c 	.word	0x0000092c
