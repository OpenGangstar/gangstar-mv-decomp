/* _ZN9StateBaseD0Ev
 * StateBase::~StateBase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64531
 * Address: 0x0028f465  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:StateBase; source-marker subsystem differs:rendering
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64531
 * Status: analysis listing
 */

0028f464 <_ZN9StateBaseD0Ev>:
  28f464:	b510      	push	{r4, lr}
  28f466:	4b05      	ldr	r3, [pc, #20]	(28f47c <_ZN9StateBaseD0Ev+0x18>)
  28f468:	4a05      	ldr	r2, [pc, #20]	(28f480 <_ZN9StateBaseD0Ev+0x1c>)
  28f46a:	1c04      	adds	r4, r0, #0
  28f46c:	447b      	add	r3, pc
  28f46e:	589a      	ldr	r2, [r3, r2]
  28f470:	3208      	adds	r2, #8
  28f472:	6002      	str	r2, [r0, #0]
  28f474:	f7f1 ffd6 	bl	281424 <_ZdlPv>
  28f478:	1c20      	adds	r0, r4, #0
  28f47a:	bd10      	pop	{r4, pc}
  28f47c:	003e4718 	.word	0x003e4718
  28f480:	00000a94 	.word	0x00000a94
