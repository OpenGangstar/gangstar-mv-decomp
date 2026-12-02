/* _ZN13EvNPCAttackedD1Ev
 * EvNPCAttacked::~EvNPCAttacked()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55012
 * Address: 0x00325235  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:EvNPCAttacked; source-marker subsystem differs:ai
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55012
 * Status: analysis listing
 */

00325234 <_ZN13EvNPCAttackedD1Ev>:
  325234:	4b03      	ldr	r3, [pc, #12]	(325244 <_ZN13EvNPCAttackedD1Ev+0x10>)
  325236:	4a04      	ldr	r2, [pc, #16]	(325248 <_ZN13EvNPCAttackedD1Ev+0x14>)
  325238:	447b      	add	r3, pc
  32523a:	589a      	ldr	r2, [r3, r2]
  32523c:	3208      	adds	r2, #8
  32523e:	6002      	str	r2, [r0, #0]
  325240:	4770      	bx	lr
  325242:	46c0      	nop			(mov r8, r8)
  325244:	0034e94c 	.word	0x0034e94c
  325248:	0000092c 	.word	0x0000092c
