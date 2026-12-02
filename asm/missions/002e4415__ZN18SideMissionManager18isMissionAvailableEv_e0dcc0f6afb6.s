/* _ZN18SideMissionManager18isMissionAvailableEv
 * SideMissionManager::isMissionAvailable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57349
 * Address: 0x002e4415  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMissionManager
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57349
 * Status: analysis listing
 */

002e4414 <_ZN18SideMissionManager18isMissionAvailableEv>:
  2e4414:	b510      	push	{r4, lr}
  2e4416:	4c0b      	ldr	r4, [pc, #44]	(2e4444 <_ZN18SideMissionManager18isMissionAvailableEv+0x30>)
  2e4418:	447c      	add	r4, pc
  2e441a:	f7ff ff71 	bl	2e4300 <_ZN18SideMissionManager15isInSideMissionEv>
  2e441e:	2800      	cmp	r0, #0
  2e4420:	d001      	beq.n	2e4426 <_ZN18SideMissionManager18isMissionAvailableEv+0x12>
  2e4422:	2000      	movs	r0, #0
  2e4424:	bd10      	pop	{r4, pc}
  2e4426:	f7e9 fc97 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2e442a:	6840      	ldr	r0, [r0, #4]
  2e442c:	f000 fc90 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  2e4430:	2804      	cmp	r0, #4
  2e4432:	d0f6      	beq.n	2e4422 <_ZN18SideMissionManager18isMissionAvailableEv+0xe>
  2e4434:	4b04      	ldr	r3, [pc, #16]	(2e4448 <_ZN18SideMissionManager18isMissionAvailableEv+0x34>)
  2e4436:	58e3      	ldr	r3, [r4, r3]
  2e4438:	681b      	ldr	r3, [r3, #0]
  2e443a:	1e58      	subs	r0, r3, #1
  2e443c:	4303      	orrs	r3, r0
  2e443e:	0fd8      	lsrs	r0, r3, #31
  2e4440:	e7f0      	b.n	2e4424 <_ZN18SideMissionManager18isMissionAvailableEv+0x10>
  2e4442:	46c0      	nop			(mov r8, r8)
  2e4444:	0038f76c 	.word	0x0038f76c
  2e4448:	000011e0 	.word	0x000011e0
