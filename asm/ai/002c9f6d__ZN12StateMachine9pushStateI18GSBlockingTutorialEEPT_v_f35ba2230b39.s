/* _ZN12StateMachine9pushStateI18GSBlockingTutorialEEPT_v
 * GSBlockingTutorial* StateMachine::pushState<GSBlockingTutorial>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57035
 * Address: 0x002c9f6d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:missions
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57035
 * Status: analysis listing
 */

002c9f6c <_ZN12StateMachine9pushStateI18GSBlockingTutorialEEPT_v>:
  2c9f6c:	b570      	push	{r4, r5, r6, lr}
  2c9f6e:	4b09      	ldr	r3, [pc, #36]	(2c9f94 <_ZN12StateMachine9pushStateI18GSBlockingTutorialEEPT_v+0x28>)
  2c9f70:	4909      	ldr	r1, [pc, #36]	(2c9f98 <_ZN12StateMachine9pushStateI18GSBlockingTutorialEEPT_v+0x2c>)
  2c9f72:	1c05      	adds	r5, r0, #0
  2c9f74:	447b      	add	r3, pc
  2c9f76:	1859      	adds	r1, r3, r1
  2c9f78:	225d      	movs	r2, #93
  2c9f7a:	2008      	movs	r0, #8
  2c9f7c:	2301      	movs	r3, #1
  2c9f7e:	f7b7 facf 	bl	281520 <_Z11CustomAllocjPKcii>
  2c9f82:	1c04      	adds	r4, r0, #0
  2c9f84:	f7ce ff88 	bl	298e98 <_ZN18GSBlockingTutorialC1Ev>
  2c9f88:	1c28      	adds	r0, r5, #0
  2c9f8a:	1c21      	adds	r1, r4, #0
  2c9f8c:	f7c4 fa60 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  2c9f90:	1c20      	adds	r0, r4, #0
  2c9f92:	bd70      	pop	{r4, r5, r6, pc}
  2c9f94:	003a9c10 	.word	0x003a9c10
  2c9f98:	fff43b54 	.word	0xfff43b54
