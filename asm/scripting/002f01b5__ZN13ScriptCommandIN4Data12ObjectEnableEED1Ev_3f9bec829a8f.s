/* _ZN13ScriptCommandIN4Data12ObjectEnableEED1Ev
 * ScriptCommand<Data::ObjectEnable>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68050
 * Address: 0x002f01b5  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68050
 * Status: analysis listing
 */

002f01b4 <_ZN13ScriptCommandIN4Data12ObjectEnableEED1Ev>:
  2f01b4:	b510      	push	{r4, lr}
  2f01b6:	4b07      	ldr	r3, [pc, #28]	(2f01d4 <_ZN13ScriptCommandIN4Data12ObjectEnableEED1Ev+0x20>)
  2f01b8:	4a07      	ldr	r2, [pc, #28]	(2f01d8 <_ZN13ScriptCommandIN4Data12ObjectEnableEED1Ev+0x24>)
  2f01ba:	1c04      	adds	r4, r0, #0
  2f01bc:	447b      	add	r3, pc
  2f01be:	589a      	ldr	r2, [r3, r2]
  2f01c0:	1c13      	adds	r3, r2, #0
  2f01c2:	3308      	adds	r3, #8
  2f01c4:	323c      	adds	r2, #60
  2f01c6:	6003      	str	r3, [r0, #0]
  2f01c8:	6082      	str	r2, [r0, #8]
  2f01ca:	3008      	adds	r0, #8
  2f01cc:	f7ff ffb2 	bl	2f0134 <_ZN4Data12ObjectEnableD2Ev>
  2f01d0:	1c20      	adds	r0, r4, #0
  2f01d2:	bd10      	pop	{r4, pc}
  2f01d4:	003839c8 	.word	0x003839c8
  2f01d8:	000022f0 	.word	0x000022f0
