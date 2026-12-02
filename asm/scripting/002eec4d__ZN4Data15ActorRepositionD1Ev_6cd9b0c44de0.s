/* _ZN4Data15ActorRepositionD1Ev
 * Data::ActorReposition::~ActorReposition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58566
 * Address: 0x002eec4d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorReposition
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58566
 * Status: analysis listing
 */

002eec4c <_ZN4Data15ActorRepositionD1Ev>:
  2eec4c:	b510      	push	{r4, lr}
  2eec4e:	4b07      	ldr	r3, [pc, #28]	(2eec6c <_ZN4Data15ActorRepositionD1Ev+0x20>)
  2eec50:	4a07      	ldr	r2, [pc, #28]	(2eec70 <_ZN4Data15ActorRepositionD1Ev+0x24>)
  2eec52:	1c04      	adds	r4, r0, #0
  2eec54:	447b      	add	r3, pc
  2eec56:	589a      	ldr	r2, [r3, r2]
  2eec58:	3208      	adds	r2, #8
  2eec5a:	6002      	str	r2, [r0, #0]
  2eec5c:	68c0      	ldr	r0, [r0, #12]
  2eec5e:	2800      	cmp	r0, #0
  2eec60:	d001      	beq.n	2eec66 <_ZN4Data15ActorRepositionD1Ev+0x1a>
  2eec62:	f792 fbd9 	bl	281418 <_ZdaPv>
  2eec66:	1c20      	adds	r0, r4, #0
  2eec68:	bd10      	pop	{r4, pc}
  2eec6a:	46c0      	nop			(mov r8, r8)
  2eec6c:	00384f30 	.word	0x00384f30
  2eec70:	000035b8 	.word	0x000035b8
