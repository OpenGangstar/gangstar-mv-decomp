/* _ZN12StateMachine9pushStateI6GSFadeEEPT_v
 * GSFade* StateMachine::pushState<GSFade>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64436
 * Address: 0x002e3781  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:missions
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64436
 * Status: analysis listing
 */

002e3780 <_ZN12StateMachine9pushStateI6GSFadeEEPT_v>:
  2e3780:	b570      	push	{r4, r5, r6, lr}
  2e3782:	4b09      	ldr	r3, [pc, #36]	(2e37a8 <_ZN12StateMachine9pushStateI6GSFadeEEPT_v+0x28>)
  2e3784:	4909      	ldr	r1, [pc, #36]	(2e37ac <_ZN12StateMachine9pushStateI6GSFadeEEPT_v+0x2c>)
  2e3786:	1c05      	adds	r5, r0, #0
  2e3788:	447b      	add	r3, pc
  2e378a:	1859      	adds	r1, r3, r1
  2e378c:	225d      	movs	r2, #93
  2e378e:	2014      	movs	r0, #20
  2e3790:	2301      	movs	r3, #1
  2e3792:	f79d fec5 	bl	281520 <_Z11CustomAllocjPKcii>
  2e3796:	1c04      	adds	r4, r0, #0
  2e3798:	f7b5 ffae 	bl	2996f8 <_ZN6GSFadeC1Ev>
  2e379c:	1c28      	adds	r0, r5, #0
  2e379e:	1c21      	adds	r1, r4, #0
  2e37a0:	f7aa fe56 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  2e37a4:	1c20      	adds	r0, r4, #0
  2e37a6:	bd70      	pop	{r4, r5, r6, pc}
  2e37a8:	003903fc 	.word	0x003903fc
  2e37ac:	fff43b54 	.word	0xfff43b54
