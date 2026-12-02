/* _ZN12StateMachineC2Ev
 * StateMachine::StateMachine()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56524
 * Address: 0x0028e001  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateMachine
 * Source file candidate: StateMachine.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56524
 * Status: analysis listing
 */

0028e000 <_ZN12StateMachineC2Ev>:
  28e000:	4b0f      	ldr	r3, [pc, #60]	(28e040 <_ZN12StateMachineC2Ev+0x40>)
  28e002:	4a10      	ldr	r2, [pc, #64]	(28e044 <_ZN12StateMachineC2Ev+0x44>)
  28e004:	447b      	add	r3, pc
  28e006:	589a      	ldr	r2, [r3, r2]
  28e008:	1c13      	adds	r3, r2, #0
  28e00a:	324c      	adds	r2, #76
  28e00c:	3308      	adds	r3, #8
  28e00e:	6082      	str	r2, [r0, #8]
  28e010:	4a0a      	ldr	r2, [pc, #40]	(28e03c <_ZN12StateMachineC2Ev+0x3c>)
  28e012:	4909      	ldr	r1, [pc, #36]	(28e038 <_ZN12StateMachineC2Ev+0x38>)
  28e014:	6181      	str	r1, [r0, #24]
  28e016:	61c2      	str	r2, [r0, #28]
  28e018:	2201      	movs	r2, #1
  28e01a:	6003      	str	r3, [r0, #0]
  28e01c:	4252      	negs	r2, r2
  28e01e:	3328      	adds	r3, #40
  28e020:	6043      	str	r3, [r0, #4]
  28e022:	6202      	str	r2, [r0, #32]
  28e024:	2300      	movs	r3, #0
  28e026:	2224      	movs	r2, #36
  28e028:	60c3      	str	r3, [r0, #12]
  28e02a:	6103      	str	r3, [r0, #16]
  28e02c:	6143      	str	r3, [r0, #20]
  28e02e:	5483      	strb	r3, [r0, r2]
  28e030:	4770      	bx	lr
  28e032:	46c0      	nop			(mov r8, r8)
  28e034:	46c0      	nop			(mov r8, r8)
  28e036:	46c0      	nop			(mov r8, r8)
  28e038:	00000000 	.word	0x00000000
  28e03c:	00000000 	.word	0x00000000
  28e040:	003e5b80 	.word	0x003e5b80
  28e044:	000008e8 	.word	0x000008e8
