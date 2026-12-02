/* _ZN12StateMachine9pushStateI15GSCarRepairMenuEEPT_v
 * GSCarRepairMenu* StateMachine::pushState<GSCarRepairMenu>()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69158
 * Address: 0x0032b985  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine; source-marker subsystem differs:ui
 * Source file candidate: Shop.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69158
 * Status: analysis listing
 */

0032b984 <_ZN12StateMachine9pushStateI15GSCarRepairMenuEEPT_v>:
  32b984:	b570      	push	{r4, r5, r6, lr}
  32b986:	4b09      	ldr	r3, [pc, #36]	(32b9ac <_ZN12StateMachine9pushStateI15GSCarRepairMenuEEPT_v+0x28>)
  32b988:	4909      	ldr	r1, [pc, #36]	(32b9b0 <_ZN12StateMachine9pushStateI15GSCarRepairMenuEEPT_v+0x2c>)
  32b98a:	1c05      	adds	r5, r0, #0
  32b98c:	447b      	add	r3, pc
  32b98e:	1859      	adds	r1, r3, r1
  32b990:	225d      	movs	r2, #93
  32b992:	2018      	movs	r0, #24
  32b994:	2301      	movs	r3, #1
  32b996:	f755 fdc3 	bl	281520 <_Z11CustomAllocjPKcii>
  32b99a:	1c04      	adds	r4, r0, #0
  32b99c:	f76d fcf2 	bl	299384 <_ZN15GSCarRepairMenuC1Ev>
  32b9a0:	1c28      	adds	r0, r5, #0
  32b9a2:	1c21      	adds	r1, r4, #0
  32b9a4:	f762 fd54 	bl	28e450 <_ZN12StateMachine10_pushStateEP9StateBase>
  32b9a8:	1c20      	adds	r0, r4, #0
  32b9aa:	bd70      	pop	{r4, r5, r6, pc}
  32b9ac:	003481f8 	.word	0x003481f8
  32b9b0:	fff43b54 	.word	0xfff43b54
