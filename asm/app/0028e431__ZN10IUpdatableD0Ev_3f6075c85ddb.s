/* _ZN10IUpdatableD0Ev
 * IUpdatable::~IUpdatable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49416
 * Address: 0x0028e431  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:IUpdatable; source-marker subsystem differs:ai
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49416
 * Status: analysis listing
 */

0028e430 <_ZN10IUpdatableD0Ev>:
  28e430:	b510      	push	{r4, lr}
  28e432:	4b05      	ldr	r3, [pc, #20]	(28e448 <_ZN10IUpdatableD0Ev+0x18>)
  28e434:	4a05      	ldr	r2, [pc, #20]	(28e44c <_ZN10IUpdatableD0Ev+0x1c>)
  28e436:	1c04      	adds	r4, r0, #0
  28e438:	447b      	add	r3, pc
  28e43a:	589a      	ldr	r2, [r3, r2]
  28e43c:	3208      	adds	r2, #8
  28e43e:	6002      	str	r2, [r0, #0]
  28e440:	f7f2 fff0 	bl	281424 <_ZdlPv>
  28e444:	1c20      	adds	r0, r4, #0
  28e446:	bd10      	pop	{r4, pc}
  28e448:	003e574c 	.word	0x003e574c
  28e44c:	00001d04 	.word	0x00001d04
