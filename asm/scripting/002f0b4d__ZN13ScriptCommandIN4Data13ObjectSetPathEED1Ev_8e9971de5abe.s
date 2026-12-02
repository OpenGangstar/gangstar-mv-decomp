/* _ZN13ScriptCommandIN4Data13ObjectSetPathEED1Ev
 * ScriptCommand<Data::ObjectSetPath>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53844
 * Address: 0x002f0b4d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53844
 * Status: analysis listing
 */

002f0b4c <_ZN13ScriptCommandIN4Data13ObjectSetPathEED1Ev>:
  2f0b4c:	b510      	push	{r4, lr}
  2f0b4e:	4b07      	ldr	r3, [pc, #28]	(2f0b6c <_ZN13ScriptCommandIN4Data13ObjectSetPathEED1Ev+0x20>)
  2f0b50:	4a07      	ldr	r2, [pc, #28]	(2f0b70 <_ZN13ScriptCommandIN4Data13ObjectSetPathEED1Ev+0x24>)
  2f0b52:	1c04      	adds	r4, r0, #0
  2f0b54:	447b      	add	r3, pc
  2f0b56:	589a      	ldr	r2, [r3, r2]
  2f0b58:	1c13      	adds	r3, r2, #0
  2f0b5a:	3308      	adds	r3, #8
  2f0b5c:	323c      	adds	r2, #60
  2f0b5e:	6003      	str	r3, [r0, #0]
  2f0b60:	6082      	str	r2, [r0, #8]
  2f0b62:	3008      	adds	r0, #8
  2f0b64:	f7ff ffb2 	bl	2f0acc <_ZN4Data13ObjectSetPathD2Ev>
  2f0b68:	1c20      	adds	r0, r4, #0
  2f0b6a:	bd10      	pop	{r4, pc}
  2f0b6c:	00383030 	.word	0x00383030
  2f0b70:	00000da4 	.word	0x00000da4
