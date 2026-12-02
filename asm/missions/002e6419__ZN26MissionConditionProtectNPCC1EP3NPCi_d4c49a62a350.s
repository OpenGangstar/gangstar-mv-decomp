/* _ZN26MissionConditionProtectNPCC1EP3NPCi
 * MissionConditionProtectNPC::MissionConditionProtectNPC(NPC*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67253
 * Address: 0x002e6419  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectNPC
 * Source file candidate: MissionConditionProtectNPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67253
 * Status: analysis listing
 */

002e6418 <_ZN26MissionConditionProtectNPCC1EP3NPCi>:
  2e6418:	b510      	push	{r4, lr}
  2e641a:	4b04      	ldr	r3, [pc, #16]	(2e642c <_ZN26MissionConditionProtectNPCC1EP3NPCi+0x14>)
  2e641c:	4c04      	ldr	r4, [pc, #16]	(2e6430 <_ZN26MissionConditionProtectNPCC1EP3NPCi+0x18>)
  2e641e:	6041      	str	r1, [r0, #4]
  2e6420:	447b      	add	r3, pc
  2e6422:	591c      	ldr	r4, [r3, r4]
  2e6424:	6082      	str	r2, [r0, #8]
  2e6426:	3408      	adds	r4, #8
  2e6428:	6004      	str	r4, [r0, #0]
  2e642a:	bd10      	pop	{r4, pc}
  2e642c:	0038d764 	.word	0x0038d764
  2e6430:	00001d30 	.word	0x00001d30
