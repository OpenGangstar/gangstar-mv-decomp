/* _ZN9IDrawableD1Ev
 * IDrawable::~IDrawable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58512
 * Address: 0x0028dfd1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:IDrawable; source-marker subsystem differs:ai
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58512
 * Status: analysis listing
 */

0028dfd0 <_ZN9IDrawableD1Ev>:
  28dfd0:	4b03      	ldr	r3, [pc, #12]	(28dfe0 <_ZN9IDrawableD1Ev+0x10>)
  28dfd2:	4a04      	ldr	r2, [pc, #16]	(28dfe4 <_ZN9IDrawableD1Ev+0x14>)
  28dfd4:	447b      	add	r3, pc
  28dfd6:	589a      	ldr	r2, [r3, r2]
  28dfd8:	3208      	adds	r2, #8
  28dfda:	6002      	str	r2, [r0, #0]
  28dfdc:	4770      	bx	lr
  28dfde:	46c0      	nop			(mov r8, r8)
  28dfe0:	003e5bb0 	.word	0x003e5bb0
  28dfe4:	00002420 	.word	0x00002420
