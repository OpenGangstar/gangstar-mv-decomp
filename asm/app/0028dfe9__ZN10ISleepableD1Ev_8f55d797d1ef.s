/* _ZN10ISleepableD1Ev
 * ISleepable::~ISleepable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64919
 * Address: 0x0028dfe9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:ISleepable; source-marker subsystem differs:ai
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64919
 * Status: analysis listing
 */

0028dfe8 <_ZN10ISleepableD1Ev>:
  28dfe8:	4b03      	ldr	r3, [pc, #12]	(28dff8 <_ZN10ISleepableD1Ev+0x10>)
  28dfea:	4a04      	ldr	r2, [pc, #16]	(28dffc <_ZN10ISleepableD1Ev+0x14>)
  28dfec:	447b      	add	r3, pc
  28dfee:	589a      	ldr	r2, [r3, r2]
  28dff0:	3208      	adds	r2, #8
  28dff2:	6002      	str	r2, [r0, #0]
  28dff4:	4770      	bx	lr
  28dff6:	46c0      	nop			(mov r8, r8)
  28dff8:	003e5b98 	.word	0x003e5b98
  28dffc:	00003474 	.word	0x00003474
