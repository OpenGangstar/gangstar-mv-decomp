/* _ZN10ISleepableD0Ev
 * ISleepable::~ISleepable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60075
 * Address: 0x0028e3b5  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:ISleepable; source-marker subsystem differs:ai
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60075
 * Status: analysis listing
 */

0028e3b4 <_ZN10ISleepableD0Ev>:
  28e3b4:	b510      	push	{r4, lr}
  28e3b6:	4b05      	ldr	r3, [pc, #20]	(28e3cc <_ZN10ISleepableD0Ev+0x18>)
  28e3b8:	4a05      	ldr	r2, [pc, #20]	(28e3d0 <_ZN10ISleepableD0Ev+0x1c>)
  28e3ba:	1c04      	adds	r4, r0, #0
  28e3bc:	447b      	add	r3, pc
  28e3be:	589a      	ldr	r2, [r3, r2]
  28e3c0:	3208      	adds	r2, #8
  28e3c2:	6002      	str	r2, [r0, #0]
  28e3c4:	f7f3 f82e 	bl	281424 <_ZdlPv>
  28e3c8:	1c20      	adds	r0, r4, #0
  28e3ca:	bd10      	pop	{r4, pc}
  28e3cc:	003e57c8 	.word	0x003e57c8
  28e3d0:	00003474 	.word	0x00003474
