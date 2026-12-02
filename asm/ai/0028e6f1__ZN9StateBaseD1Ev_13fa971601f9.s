/* _ZN9StateBaseD1Ev
 * StateBase::~StateBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72235
 * Address: 0x0028e6f1  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateBase; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72235
 * Status: analysis listing
 */

0028e6f0 <_ZN9StateBaseD1Ev>:
  28e6f0:	4b03      	ldr	r3, [pc, #12]	(28e700 <_ZN9StateBaseD1Ev+0x10>)
  28e6f2:	4a04      	ldr	r2, [pc, #16]	(28e704 <_ZN9StateBaseD1Ev+0x14>)
  28e6f4:	447b      	add	r3, pc
  28e6f6:	589a      	ldr	r2, [r3, r2]
  28e6f8:	3208      	adds	r2, #8
  28e6fa:	6002      	str	r2, [r0, #0]
  28e6fc:	4770      	bx	lr
  28e6fe:	46c0      	nop			(mov r8, r8)
  28e700:	003e5490 	.word	0x003e5490
  28e704:	00000a94 	.word	0x00000a94
