/* _ZN18SideMissionManager15isInSideMissionEv
 * SideMissionManager::isInSideMission()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64052
 * Address: 0x002e4301  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64052
 * Status: analysis listing
 */

002e4300 <_ZN18SideMissionManager15isInSideMissionEv>:
  2e4300:	b510      	push	{r4, lr}
  2e4302:	4b06      	ldr	r3, [pc, #24]	(2e431c <_ZN18SideMissionManager15isInSideMissionEv+0x1c>)
  2e4304:	4a06      	ldr	r2, [pc, #24]	(2e4320 <_ZN18SideMissionManager15isInSideMissionEv+0x20>)
  2e4306:	2000      	movs	r0, #0
  2e4308:	447b      	add	r3, pc
  2e430a:	589b      	ldr	r3, [r3, r2]
  2e430c:	681b      	ldr	r3, [r3, #0]
  2e430e:	2b00      	cmp	r3, #0
  2e4310:	d002      	beq.n	2e4318 <_ZN18SideMissionManager15isInSideMissionEv+0x18>
  2e4312:	1c18      	adds	r0, r3, #0
  2e4314:	f7ff f9fe 	bl	2e3714 <_ZN11SideMission10inProgressEv>
  2e4318:	bd10      	pop	{r4, pc}
  2e431a:	46c0      	nop			(mov r8, r8)
  2e431c:	0038f87c 	.word	0x0038f87c
  2e4320:	00001bf4 	.word	0x00001bf4
