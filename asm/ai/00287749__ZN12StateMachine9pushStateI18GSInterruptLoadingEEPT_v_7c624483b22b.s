/* _ZN12StateMachine9pushStateI18GSInterruptLoadingEEPT_v
 * GSInterruptLoading* StateMachine::pushState<GSInterruptLoading>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56944
 * Address: 0x00287749  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56944
 * Status: analysis listing
 */

00287748 <_ZN12StateMachine9pushStateI18GSInterruptLoadingEEPT_v>:
  287748:	b570      	push	{r4, r5, r6, lr}
  28774a:	4b09      	ldr	r3, [pc, #36]	(287770 <_ZN12StateMachine9pushStateI18GSInterruptLoadingEEPT_v+0x28>)
  28774c:	4909      	ldr	r1, [pc, #36]	(287774 <_ZN12StateMachine9pushStateI18GSInterruptLoadingEEPT_v+0x2c>)
  28774e:	1c05      	adds	r5, r0, #0
  287750:	447b      	add	r3, pc
  287752:	1859      	adds	r1, r3, r1
  287754:	225d      	movs	r2, #93
  287756:	2018      	movs	r0, #24
  287758:	2301      	movs	r3, #1
  28775a:	f7f9 fee1 	bl	281520 <_Z11CustomAllocjPKcii>
  28775e:	1c04      	adds	r4, r0, #0
  287760:	f013 f91a 	bl	29a998 <_ZN18GSInterruptLoadingC1Ev>
  287764:	1c28      	adds	r0, r5, #0
  287766:	1c21      	adds	r1, r4, #0
  287768:	f006 fe72 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  28776c:	1c20      	adds	r0, r4, #0
  28776e:	bd70      	pop	{r4, r5, r6, pc}
  287770:	003ec434 	.word	0x003ec434
  287774:	fff43b54 	.word	0xfff43b54
