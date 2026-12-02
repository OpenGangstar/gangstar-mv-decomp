/* _ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v
 * GSInGameMenu* StateMachine::pushState<GSInGameMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62946
 * Address: 0x00286b51  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62946
 * Status: analysis listing
 */

00286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>:
  286b50:	b570      	push	{r4, r5, r6, lr}
  286b52:	4b09      	ldr	r3, [pc, #36]	(286b78 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v+0x28>)
  286b54:	4909      	ldr	r1, [pc, #36]	(286b7c <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v+0x2c>)
  286b56:	1c05      	adds	r5, r0, #0
  286b58:	447b      	add	r3, pc
  286b5a:	1859      	adds	r1, r3, r1
  286b5c:	225d      	movs	r2, #93
  286b5e:	2014      	movs	r0, #20
  286b60:	2301      	movs	r3, #1
  286b62:	f7fa fcdd 	bl	281520 <_Z11CustomAllocjPKcii>
  286b66:	1c04      	adds	r4, r0, #0
  286b68:	f013 fcbc 	bl	29a4e4 <_ZN12GSInGameMenuC1Ev>
  286b6c:	1c28      	adds	r0, r5, #0
  286b6e:	1c21      	adds	r1, r4, #0
  286b70:	f007 fc6e 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  286b74:	1c20      	adds	r0, r4, #0
  286b76:	bd70      	pop	{r4, r5, r6, pc}
  286b78:	003ed02c 	.word	0x003ed02c
  286b7c:	fff43b54 	.word	0xfff43b54
