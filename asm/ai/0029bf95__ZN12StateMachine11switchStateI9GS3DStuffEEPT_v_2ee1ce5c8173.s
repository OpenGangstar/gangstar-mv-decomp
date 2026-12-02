/* _ZN12StateMachine11switchStateI9GS3DStuffEEPT_v
 * GS3DStuff* StateMachine::switchState<GS3DStuff>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51642
 * Address: 0x0029bf95  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:app
 * Source file candidate: GSSplash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51642
 * Status: analysis listing
 */

0029bf94 <_ZN12StateMachine11switchStateI9GS3DStuffEEPT_v>:
  29bf94:	b570      	push	{r4, r5, r6, lr}
  29bf96:	4b09      	ldr	r3, [pc, #36]	(29bfbc <_ZN12StateMachine11switchStateI9GS3DStuffEEPT_v+0x28>)
  29bf98:	4909      	ldr	r1, [pc, #36]	(29bfc0 <_ZN12StateMachine11switchStateI9GS3DStuffEEPT_v+0x2c>)
  29bf9a:	1c05      	adds	r5, r0, #0
  29bf9c:	447b      	add	r3, pc
  29bf9e:	1859      	adds	r1, r3, r1
  29bfa0:	2257      	movs	r2, #87
  29bfa2:	2018      	movs	r0, #24
  29bfa4:	2301      	movs	r3, #1
  29bfa6:	f7e5 fabb 	bl	281520 <_Z11CustomAllocjPKcii>
  29bfaa:	1c04      	adds	r4, r0, #0
  29bfac:	f7f2 fc2a 	bl	28e804 <_ZN9GS3DStuffC1Ev>
  29bfb0:	1c28      	adds	r0, r5, #0
  29bfb2:	1c21      	adds	r1, r4, #0
  29bfb4:	f7f2 fa94 	bl	28e4e0 <_ZN12StateMachine12_switchStateEP9StateBase>
  29bfb8:	1c20      	adds	r0, r4, #0
  29bfba:	bd70      	pop	{r4, r5, r6, pc}
  29bfbc:	003d7be8 	.word	0x003d7be8
  29bfc0:	fff43b54 	.word	0xfff43b54
