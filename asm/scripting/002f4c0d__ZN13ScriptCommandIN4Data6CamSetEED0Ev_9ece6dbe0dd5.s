/* _ZN13ScriptCommandIN4Data6CamSetEED0Ev
 * ScriptCommand<Data::CamSet>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47278
 * Address: 0x002f4c0d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47278
 * Status: analysis listing
 */

002f4c0c <_ZN13ScriptCommandIN4Data6CamSetEED0Ev>:
  2f4c0c:	b510      	push	{r4, lr}
  2f4c0e:	4b09      	ldr	r3, [pc, #36]	(2f4c34 <_ZN13ScriptCommandIN4Data6CamSetEED0Ev+0x28>)
  2f4c10:	4a09      	ldr	r2, [pc, #36]	(2f4c38 <_ZN13ScriptCommandIN4Data6CamSetEED0Ev+0x2c>)
  2f4c12:	1c04      	adds	r4, r0, #0
  2f4c14:	447b      	add	r3, pc
  2f4c16:	589a      	ldr	r2, [r3, r2]
  2f4c18:	1c13      	adds	r3, r2, #0
  2f4c1a:	3308      	adds	r3, #8
  2f4c1c:	323c      	adds	r2, #60
  2f4c1e:	6003      	str	r3, [r0, #0]
  2f4c20:	6082      	str	r2, [r0, #8]
  2f4c22:	3008      	adds	r0, #8
  2f4c24:	f7fb f8aa 	bl	2efd7c <_ZN4Data6CamSetD2Ev>
  2f4c28:	1c20      	adds	r0, r4, #0
  2f4c2a:	f78c fbfb 	bl	281424 <_ZdlPv>
  2f4c2e:	1c20      	adds	r0, r4, #0
  2f4c30:	bd10      	pop	{r4, pc}
  2f4c32:	46c0      	nop			(mov r8, r8)
  2f4c34:	0037ef70 	.word	0x0037ef70
  2f4c38:	00002118 	.word	0x00002118
