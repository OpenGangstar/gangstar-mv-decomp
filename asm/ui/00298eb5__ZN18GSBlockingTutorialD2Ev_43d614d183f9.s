/* _ZN18GSBlockingTutorialD2Ev
 * GSBlockingTutorial::~GSBlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61153
 * Address: 0x00298eb5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:GSBlockingTutorial
 * Source file candidate: GSBlockingTutorial.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61153
 * Status: analysis listing
 */

00298eb4 <_ZN18GSBlockingTutorialD2Ev>:
  298eb4:	4b03      	ldr	r3, [pc, #12]	(298ec4 <_ZN18GSBlockingTutorialD2Ev+0x10>)
  298eb6:	4a04      	ldr	r2, [pc, #16]	(298ec8 <_ZN18GSBlockingTutorialD2Ev+0x14>)
  298eb8:	447b      	add	r3, pc
  298eba:	589a      	ldr	r2, [r3, r2]
  298ebc:	3208      	adds	r2, #8
  298ebe:	6002      	str	r2, [r0, #0]
  298ec0:	4770      	bx	lr
  298ec2:	46c0      	nop			(mov r8, r8)
  298ec4:	003daccc 	.word	0x003daccc
  298ec8:	00000a94 	.word	0x00000a94
