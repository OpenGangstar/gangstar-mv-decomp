/* _ZN4Data10PropAttachD1Ev
 * Data::PropAttach::~PropAttach()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55507
 * Address: 0x002f0f15  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::PropAttach
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55507
 * Status: analysis listing
 */

002f0f14 <_ZN4Data10PropAttachD1Ev>:
  2f0f14:	b510      	push	{r4, lr}
  2f0f16:	4b07      	ldr	r3, [pc, #28]	(2f0f34 <_ZN4Data10PropAttachD1Ev+0x20>)
  2f0f18:	4a07      	ldr	r2, [pc, #28]	(2f0f38 <_ZN4Data10PropAttachD1Ev+0x24>)
  2f0f1a:	1c04      	adds	r4, r0, #0
  2f0f1c:	447b      	add	r3, pc
  2f0f1e:	589a      	ldr	r2, [r3, r2]
  2f0f20:	3208      	adds	r2, #8
  2f0f22:	6002      	str	r2, [r0, #0]
  2f0f24:	6900      	ldr	r0, [r0, #16]
  2f0f26:	2800      	cmp	r0, #0
  2f0f28:	d001      	beq.n	2f0f2e <_ZN4Data10PropAttachD1Ev+0x1a>
  2f0f2a:	f790 fa75 	bl	281418 <_ZdaPv>
  2f0f2e:	1c20      	adds	r0, r4, #0
  2f0f30:	bd10      	pop	{r4, pc}
  2f0f32:	46c0      	nop			(mov r8, r8)
  2f0f34:	00382c68 	.word	0x00382c68
  2f0f38:	00003598 	.word	0x00003598
