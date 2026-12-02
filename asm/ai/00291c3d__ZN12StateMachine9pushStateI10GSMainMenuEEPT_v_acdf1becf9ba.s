/* _ZN12StateMachine9pushStateI10GSMainMenuEEPT_v
 * GSMainMenu* StateMachine::pushState<GSMainMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45916
 * Address: 0x00291c3d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45916
 * Status: analysis listing
 */

00291c3c <_ZN12StateMachine9pushStateI10GSMainMenuEEPT_v>:
  291c3c:	b570      	push	{r4, r5, r6, lr}
  291c3e:	4b09      	ldr	r3, [pc, #36]	(291c64 <_ZN12StateMachine9pushStateI10GSMainMenuEEPT_v+0x28>)
  291c40:	4909      	ldr	r1, [pc, #36]	(291c68 <_ZN12StateMachine9pushStateI10GSMainMenuEEPT_v+0x2c>)
  291c42:	1c05      	adds	r5, r0, #0
  291c44:	447b      	add	r3, pc
  291c46:	1859      	adds	r1, r3, r1
  291c48:	225d      	movs	r2, #93
  291c4a:	2014      	movs	r0, #20
  291c4c:	2301      	movs	r3, #1
  291c4e:	f7ef fc67 	bl	281520 <_Z11CustomAllocjPKcii>
  291c52:	1c04      	adds	r4, r0, #0
  291c54:	f009 fbc0 	bl	29b3d8 <_ZN10GSMainMenuC1Ev>
  291c58:	1c28      	adds	r0, r5, #0
  291c5a:	1c21      	adds	r1, r4, #0
  291c5c:	f7fc fbf8 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  291c60:	1c20      	adds	r0, r4, #0
  291c62:	bd70      	pop	{r4, r5, r6, pc}
  291c64:	003e1f40 	.word	0x003e1f40
  291c68:	fff43b54 	.word	0xfff43b54
