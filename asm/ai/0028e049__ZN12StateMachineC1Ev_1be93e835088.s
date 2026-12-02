/* _ZN12StateMachineC1Ev
 * StateMachine::StateMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59982
 * Address: 0x0028e049  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59982
 * Status: analysis listing
 */

0028e048 <_ZN12StateMachineC1Ev>:
  28e048:	4b0f      	ldr	r3, [pc, #60]	(28e088 <_ZN12StateMachineC1Ev+0x40>)
  28e04a:	4a10      	ldr	r2, [pc, #64]	(28e08c <_ZN12StateMachineC1Ev+0x44>)
  28e04c:	447b      	add	r3, pc
  28e04e:	589a      	ldr	r2, [r3, r2]
  28e050:	1c13      	adds	r3, r2, #0
  28e052:	324c      	adds	r2, #76
  28e054:	3308      	adds	r3, #8
  28e056:	6082      	str	r2, [r0, #8]
  28e058:	4a0a      	ldr	r2, [pc, #40]	(28e084 <_ZN12StateMachineC1Ev+0x3c>)
  28e05a:	4909      	ldr	r1, [pc, #36]	(28e080 <_ZN12StateMachineC1Ev+0x38>)
  28e05c:	6181      	str	r1, [r0, #24]
  28e05e:	61c2      	str	r2, [r0, #28]
  28e060:	2201      	movs	r2, #1
  28e062:	6003      	str	r3, [r0, #0]
  28e064:	4252      	negs	r2, r2
  28e066:	3328      	adds	r3, #40
  28e068:	6043      	str	r3, [r0, #4]
  28e06a:	6202      	str	r2, [r0, #32]
  28e06c:	2300      	movs	r3, #0
  28e06e:	2224      	movs	r2, #36
  28e070:	60c3      	str	r3, [r0, #12]
  28e072:	6103      	str	r3, [r0, #16]
  28e074:	6143      	str	r3, [r0, #20]
  28e076:	5483      	strb	r3, [r0, r2]
  28e078:	4770      	bx	lr
  28e07a:	46c0      	nop			(mov r8, r8)
  28e07c:	46c0      	nop			(mov r8, r8)
  28e07e:	46c0      	nop			(mov r8, r8)
  28e080:	00000000 	.word	0x00000000
  28e084:	00000000 	.word	0x00000000
  28e088:	003e5b38 	.word	0x003e5b38
  28e08c:	000008e8 	.word	0x000008e8
