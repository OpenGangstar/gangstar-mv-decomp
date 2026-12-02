/* _ZN12StateMachine11switchStateI9GSLoadingEEPT_v
 * GSLoading* StateMachine::switchState<GSLoading>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54388
 * Address: 0x0028780d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54388
 * Status: analysis listing
 */

0028780c <_ZN12StateMachine11switchStateI9GSLoadingEEPT_v>:
  28780c:	b570      	push	{r4, r5, r6, lr}
  28780e:	4b09      	ldr	r3, [pc, #36]	(287834 <_ZN12StateMachine11switchStateI9GSLoadingEEPT_v+0x28>)
  287810:	4909      	ldr	r1, [pc, #36]	(287838 <_ZN12StateMachine11switchStateI9GSLoadingEEPT_v+0x2c>)
  287812:	1c05      	adds	r5, r0, #0
  287814:	447b      	add	r3, pc
  287816:	1859      	adds	r1, r3, r1
  287818:	2257      	movs	r2, #87
  28781a:	2010      	movs	r0, #16
  28781c:	2301      	movs	r3, #1
  28781e:	f7f9 fe7f 	bl	281520 <_Z11CustomAllocjPKcii>
  287822:	1c04      	adds	r4, r0, #0
  287824:	f013 fae6 	bl	29adf4 <_ZN9GSLoadingC1Ev>
  287828:	1c28      	adds	r0, r5, #0
  28782a:	1c21      	adds	r1, r4, #0
  28782c:	f006 fe58 	bl	28e4e0 <_ZN12StateMachine12_switchStateEP9StateBase>
  287830:	1c20      	adds	r0, r4, #0
  287832:	bd70      	pop	{r4, r5, r6, pc}
  287834:	003ec370 	.word	0x003ec370
  287838:	fff43b54 	.word	0xfff43b54
