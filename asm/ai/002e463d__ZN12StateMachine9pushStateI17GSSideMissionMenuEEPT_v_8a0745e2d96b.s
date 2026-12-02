/* _ZN12StateMachine9pushStateI17GSSideMissionMenuEEPT_v
 * GSSideMissionMenu* StateMachine::pushState<GSSideMissionMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49217
 * Address: 0x002e463d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:missions
 * Source file candidate: SideMissionManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49217
 * Status: analysis listing
 */

002e463c <_ZN12StateMachine9pushStateI17GSSideMissionMenuEEPT_v>:
  2e463c:	b570      	push	{r4, r5, r6, lr}
  2e463e:	4b09      	ldr	r3, [pc, #36]	(2e4664 <_ZN12StateMachine9pushStateI17GSSideMissionMenuEEPT_v+0x28>)
  2e4640:	4909      	ldr	r1, [pc, #36]	(2e4668 <_ZN12StateMachine9pushStateI17GSSideMissionMenuEEPT_v+0x2c>)
  2e4642:	1c05      	adds	r5, r0, #0
  2e4644:	447b      	add	r3, pc
  2e4646:	1859      	adds	r1, r3, r1
  2e4648:	225d      	movs	r2, #93
  2e464a:	2018      	movs	r0, #24
  2e464c:	2301      	movs	r3, #1
  2e464e:	f79c ff67 	bl	281520 <_Z11CustomAllocjPKcii>
  2e4652:	1c04      	adds	r4, r0, #0
  2e4654:	f7b7 fa9e 	bl	29bb94 <_ZN17GSSideMissionMenuC1Ev>
  2e4658:	1c28      	adds	r0, r5, #0
  2e465a:	1c21      	adds	r1, r4, #0
  2e465c:	f7a9 fef8 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  2e4660:	1c20      	adds	r0, r4, #0
  2e4662:	bd70      	pop	{r4, r5, r6, pc}
  2e4664:	0038f540 	.word	0x0038f540
  2e4668:	fff43b54 	.word	0xfff43b54
