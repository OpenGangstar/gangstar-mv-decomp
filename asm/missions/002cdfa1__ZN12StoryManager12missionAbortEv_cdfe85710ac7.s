/* _ZN12StoryManager12missionAbortEv
 * StoryManager::missionAbort()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51792
 * Address: 0x002cdfa1  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51792
 * Status: analysis listing
 */

002cdfa0 <_ZN12StoryManager12missionAbortEv>:
  2cdfa0:	b570      	push	{r4, r5, r6, lr}
  2cdfa2:	f03a fef1 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2cdfa6:	2101      	movs	r1, #1
  2cdfa8:	4249      	negs	r1, r1
  2cdfaa:	4c0a      	ldr	r4, [pc, #40]	(2cdfd4 <_ZN12StoryManager12missionAbortEv+0x34>)
  2cdfac:	f039 fca2 	bl	3078f4 <_ZN13ScriptManager20rewindRunningScriptsEi>
  2cdfb0:	4b09      	ldr	r3, [pc, #36]	(2cdfd8 <_ZN12StoryManager12missionAbortEv+0x38>)
  2cdfb2:	447c      	add	r4, pc
  2cdfb4:	58e6      	ldr	r6, [r4, r3]
  2cdfb6:	4b09      	ldr	r3, [pc, #36]	(2cdfdc <_ZN12StoryManager12missionAbortEv+0x3c>)
  2cdfb8:	6835      	ldr	r5, [r6, #0]
  2cdfba:	58e3      	ldr	r3, [r4, r3]
  2cdfbc:	6818      	ldr	r0, [r3, #0]
  2cdfbe:	f05a fe21 	bl	328c04 <_ZN6Player12switchPlayerEPS_>
  2cdfc2:	6833      	ldr	r3, [r6, #0]
  2cdfc4:	429d      	cmp	r5, r3
  2cdfc6:	d003      	beq.n	2cdfd0 <_ZN12StoryManager12missionAbortEv+0x30>
  2cdfc8:	682b      	ldr	r3, [r5, #0]
  2cdfca:	1c28      	adds	r0, r5, #0
  2cdfcc:	6cdb      	ldr	r3, [r3, #76]
  2cdfce:	4798      	blx	r3
  2cdfd0:	bd70      	pop	{r4, r5, r6, pc}
  2cdfd2:	46c0      	nop			(mov r8, r8)
  2cdfd4:	003a5bd2 	.word	0x003a5bd2
  2cdfd8:	00002844 	.word	0x00002844
  2cdfdc:	000032cc 	.word	0x000032cc
