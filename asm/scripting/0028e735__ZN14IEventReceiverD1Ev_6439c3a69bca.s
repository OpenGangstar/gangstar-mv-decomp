/* _ZN14IEventReceiverD1Ev
 * IEventReceiver::~IEventReceiver()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54445
 * Address: 0x0028e735  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:IEventReceiver; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54445
 * Status: analysis listing
 */

0028e734 <_ZN14IEventReceiverD1Ev>:
  28e734:	4b03      	ldr	r3, [pc, #12]	(28e744 <_ZN14IEventReceiverD1Ev+0x10>)
  28e736:	4a04      	ldr	r2, [pc, #16]	(28e748 <_ZN14IEventReceiverD1Ev+0x14>)
  28e738:	447b      	add	r3, pc
  28e73a:	589a      	ldr	r2, [r3, r2]
  28e73c:	3208      	adds	r2, #8
  28e73e:	6002      	str	r2, [r0, #0]
  28e740:	4770      	bx	lr
  28e742:	46c0      	nop			(mov r8, r8)
  28e744:	003e544c 	.word	0x003e544c
  28e748:	000008ec 	.word	0x000008ec
