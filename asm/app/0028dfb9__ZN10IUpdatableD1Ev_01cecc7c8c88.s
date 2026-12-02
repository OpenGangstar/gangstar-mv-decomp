/* _ZN10IUpdatableD1Ev
 * IUpdatable::~IUpdatable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67431
 * Address: 0x0028dfb9  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:IUpdatable; source-marker subsystem differs:ai
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67431
 * Status: analysis listing
 */

0028dfb8 <_ZN10IUpdatableD1Ev>:
  28dfb8:	4b03      	ldr	r3, [pc, #12]	(28dfc8 <_ZN10IUpdatableD1Ev+0x10>)
  28dfba:	4a04      	ldr	r2, [pc, #16]	(28dfcc <_ZN10IUpdatableD1Ev+0x14>)
  28dfbc:	447b      	add	r3, pc
  28dfbe:	589a      	ldr	r2, [r3, r2]
  28dfc0:	3208      	adds	r2, #8
  28dfc2:	6002      	str	r2, [r0, #0]
  28dfc4:	4770      	bx	lr
  28dfc6:	46c0      	nop			(mov r8, r8)
  28dfc8:	003e5bc8 	.word	0x003e5bc8
  28dfcc:	00001d04 	.word	0x00001d04
