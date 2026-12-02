/* _ZN26MissionConditionProtectNPC8evaluateEi
 * MissionConditionProtectNPC::evaluate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72476
 * Address: 0x002e6465  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:MissionConditionProtectNPC
 * Source file candidate: MissionConditionProtectNPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72476
 * Status: analysis listing
 */

002e6464 <_ZN26MissionConditionProtectNPC8evaluateEi>:
  2e6464:	b510      	push	{r4, lr}
  2e6466:	6840      	ldr	r0, [r0, #4]
  2e6468:	2388      	movs	r3, #136
  2e646a:	6802      	ldr	r2, [r0, #0]
  2e646c:	58d3      	ldr	r3, [r2, r3]
  2e646e:	4798      	blx	r3
  2e6470:	2301      	movs	r3, #1
  2e6472:	4058      	eors	r0, r3
  2e6474:	0600      	lsls	r0, r0, #24
  2e6476:	0e00      	lsrs	r0, r0, #24
  2e6478:	bd10      	pop	{r4, pc}
