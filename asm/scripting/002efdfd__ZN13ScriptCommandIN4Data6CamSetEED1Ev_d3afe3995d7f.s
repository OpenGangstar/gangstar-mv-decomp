/* _ZN13ScriptCommandIN4Data6CamSetEED1Ev
 * ScriptCommand<Data::CamSet>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70000
 * Address: 0x002efdfd  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70000
 * Status: analysis listing
 */

002efdfc <_ZN13ScriptCommandIN4Data6CamSetEED1Ev>:
  2efdfc:	b510      	push	{r4, lr}
  2efdfe:	4b07      	ldr	r3, [pc, #28]	(2efe1c <_ZN13ScriptCommandIN4Data6CamSetEED1Ev+0x20>)
  2efe00:	4a07      	ldr	r2, [pc, #28]	(2efe20 <_ZN13ScriptCommandIN4Data6CamSetEED1Ev+0x24>)
  2efe02:	1c04      	adds	r4, r0, #0
  2efe04:	447b      	add	r3, pc
  2efe06:	589a      	ldr	r2, [r3, r2]
  2efe08:	1c13      	adds	r3, r2, #0
  2efe0a:	3308      	adds	r3, #8
  2efe0c:	323c      	adds	r2, #60
  2efe0e:	6003      	str	r3, [r0, #0]
  2efe10:	6082      	str	r2, [r0, #8]
  2efe12:	3008      	adds	r0, #8
  2efe14:	f7ff ffb2 	bl	2efd7c <_ZN4Data6CamSetD2Ev>
  2efe18:	1c20      	adds	r0, r4, #0
  2efe1a:	bd10      	pop	{r4, pc}
  2efe1c:	00383d80 	.word	0x00383d80
  2efe20:	00002118 	.word	0x00002118
