/* _ZN4Data11ActorGetOutD1Ev
 * Data::ActorGetOut::~ActorGetOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53334
 * Address: 0x002ec92d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorGetOut
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53334
 * Status: analysis listing
 */

002ec92c <_ZN4Data11ActorGetOutD1Ev>:
  2ec92c:	b510      	push	{r4, lr}
  2ec92e:	4b07      	ldr	r3, [pc, #28]	(2ec94c <_ZN4Data11ActorGetOutD1Ev+0x20>)
  2ec930:	4a07      	ldr	r2, [pc, #28]	(2ec950 <_ZN4Data11ActorGetOutD1Ev+0x24>)
  2ec932:	1c04      	adds	r4, r0, #0
  2ec934:	447b      	add	r3, pc
  2ec936:	589a      	ldr	r2, [r3, r2]
  2ec938:	3208      	adds	r2, #8
  2ec93a:	6002      	str	r2, [r0, #0]
  2ec93c:	6900      	ldr	r0, [r0, #16]
  2ec93e:	2800      	cmp	r0, #0
  2ec940:	d001      	beq.n	2ec946 <_ZN4Data11ActorGetOutD1Ev+0x1a>
  2ec942:	f794 fd69 	bl	281418 <_ZdaPv>
  2ec946:	1c20      	adds	r0, r4, #0
  2ec948:	bd10      	pop	{r4, pc}
  2ec94a:	46c0      	nop			(mov r8, r8)
  2ec94c:	00387250 	.word	0x00387250
  2ec950:	00001ffc 	.word	0x00001ffc
