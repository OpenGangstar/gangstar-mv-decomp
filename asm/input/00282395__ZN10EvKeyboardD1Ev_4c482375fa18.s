/* _ZN10EvKeyboardD1Ev
 * EvKeyboard::~EvKeyboard()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64115
 * Address: 0x00282395  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:EvKeyboard; source-marker subsystem differs:app
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64115
 * Status: analysis listing
 */

00282394 <_ZN10EvKeyboardD1Ev>:
  282394:	4b03      	ldr	r3, [pc, #12]	(2823a4 <_ZN10EvKeyboardD1Ev+0x10>)
  282396:	4a04      	ldr	r2, [pc, #16]	(2823a8 <_ZN10EvKeyboardD1Ev+0x14>)
  282398:	447b      	add	r3, pc
  28239a:	589a      	ldr	r2, [r3, r2]
  28239c:	3208      	adds	r2, #8
  28239e:	6002      	str	r2, [r0, #0]
  2823a0:	4770      	bx	lr
  2823a2:	46c0      	nop			(mov r8, r8)
  2823a4:	003f17ec 	.word	0x003f17ec
  2823a8:	0000092c 	.word	0x0000092c
