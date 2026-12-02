/* _ZN12StateMachine9pushStateI10GSMinisaveEEPT_v
 * GSMinisave* StateMachine::pushState<GSMinisave>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71664
 * Address: 0x002c17cd  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:input
 * Source file candidate: DrivingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71664
 * Status: analysis listing
 */

002c17cc <_ZN12StateMachine9pushStateI10GSMinisaveEEPT_v>:
  2c17cc:	b570      	push	{r4, r5, r6, lr}
  2c17ce:	4b09      	ldr	r3, [pc, #36]	(2c17f4 <_ZN12StateMachine9pushStateI10GSMinisaveEEPT_v+0x28>)
  2c17d0:	4909      	ldr	r1, [pc, #36]	(2c17f8 <_ZN12StateMachine9pushStateI10GSMinisaveEEPT_v+0x2c>)
  2c17d2:	1c05      	adds	r5, r0, #0
  2c17d4:	447b      	add	r3, pc
  2c17d6:	1859      	adds	r1, r3, r1
  2c17d8:	225d      	movs	r2, #93
  2c17da:	2014      	movs	r0, #20
  2c17dc:	2301      	movs	r3, #1
  2c17de:	f7bf fe9f 	bl	281520 <_Z11CustomAllocjPKcii>
  2c17e2:	1c04      	adds	r4, r0, #0
  2c17e4:	f7d9 ffe6 	bl	29b7b4 <_ZN10GSMinisaveC1Ev>
  2c17e8:	1c28      	adds	r0, r5, #0
  2c17ea:	1c21      	adds	r1, r4, #0
  2c17ec:	f7cc fe30 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  2c17f0:	1c20      	adds	r0, r4, #0
  2c17f2:	bd70      	pop	{r4, r5, r6, pc}
  2c17f4:	003b23b0 	.word	0x003b23b0
  2c17f8:	fff43b54 	.word	0xfff43b54
