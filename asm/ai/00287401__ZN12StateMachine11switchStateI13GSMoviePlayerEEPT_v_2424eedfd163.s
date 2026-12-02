/* _ZN12StateMachine11switchStateI13GSMoviePlayerEEPT_v
 * GSMoviePlayer* StateMachine::switchState<GSMoviePlayer>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54000
 * Address: 0x00287401  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54000
 * Status: analysis listing
 */

00287400 <_ZN12StateMachine11switchStateI13GSMoviePlayerEEPT_v>:
  287400:	b570      	push	{r4, r5, r6, lr}
  287402:	4b09      	ldr	r3, [pc, #36]	(287428 <_ZN12StateMachine11switchStateI13GSMoviePlayerEEPT_v+0x28>)
  287404:	4909      	ldr	r1, [pc, #36]	(28742c <_ZN12StateMachine11switchStateI13GSMoviePlayerEEPT_v+0x2c>)
  287406:	1c05      	adds	r5, r0, #0
  287408:	447b      	add	r3, pc
  28740a:	1859      	adds	r1, r3, r1
  28740c:	2257      	movs	r2, #87
  28740e:	2014      	movs	r0, #20
  287410:	2301      	movs	r3, #1
  287412:	f7fa f885 	bl	281520 <_Z11CustomAllocjPKcii>
  287416:	1c04      	adds	r4, r0, #0
  287418:	f014 fae2 	bl	29b9e0 <_ZN13GSMoviePlayerC1Ev>
  28741c:	1c28      	adds	r0, r5, #0
  28741e:	1c21      	adds	r1, r4, #0
  287420:	f007 f85e 	bl	28e4e0 <_ZN12StateMachine12_switchStateEP9StateBase>
  287424:	1c20      	adds	r0, r4, #0
  287426:	bd70      	pop	{r4, r5, r6, pc}
  287428:	003ec77c 	.word	0x003ec77c
  28742c:	fff43b54 	.word	0xfff43b54
