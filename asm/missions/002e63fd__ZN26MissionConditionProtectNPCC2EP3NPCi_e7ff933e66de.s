/* _ZN26MissionConditionProtectNPCC2EP3NPCi
 * MissionConditionProtectNPC::MissionConditionProtectNPC(NPC*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71075
 * Address: 0x002e63fd  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectNPC
 * Source file candidate: MissionConditionProtectNPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71075
 * Status: analysis listing
 */

002e63fc <_ZN26MissionConditionProtectNPCC2EP3NPCi>:
  2e63fc:	b510      	push	{r4, lr}
  2e63fe:	4b04      	ldr	r3, [pc, #16]	(2e6410 <_ZN26MissionConditionProtectNPCC2EP3NPCi+0x14>)
  2e6400:	4c04      	ldr	r4, [pc, #16]	(2e6414 <_ZN26MissionConditionProtectNPCC2EP3NPCi+0x18>)
  2e6402:	6041      	str	r1, [r0, #4]
  2e6404:	447b      	add	r3, pc
  2e6406:	591c      	ldr	r4, [r3, r4]
  2e6408:	6082      	str	r2, [r0, #8]
  2e640a:	3408      	adds	r4, #8
  2e640c:	6004      	str	r4, [r0, #0]
  2e640e:	bd10      	pop	{r4, pc}
  2e6410:	0038d780 	.word	0x0038d780
  2e6414:	00001d30 	.word	0x00001d30
