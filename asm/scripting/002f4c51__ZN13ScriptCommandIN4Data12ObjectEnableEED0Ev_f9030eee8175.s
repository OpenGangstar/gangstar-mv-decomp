/* _ZN13ScriptCommandIN4Data12ObjectEnableEED0Ev
 * ScriptCommand<Data::ObjectEnable>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63287
 * Address: 0x002f4c51  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63287
 * Status: analysis listing
 */

002f4c50 <_ZN13ScriptCommandIN4Data12ObjectEnableEED0Ev>:
  2f4c50:	b510      	push	{r4, lr}
  2f4c52:	4b09      	ldr	r3, [pc, #36]	(2f4c78 <_ZN13ScriptCommandIN4Data12ObjectEnableEED0Ev+0x28>)
  2f4c54:	4a09      	ldr	r2, [pc, #36]	(2f4c7c <_ZN13ScriptCommandIN4Data12ObjectEnableEED0Ev+0x2c>)
  2f4c56:	1c04      	adds	r4, r0, #0
  2f4c58:	447b      	add	r3, pc
  2f4c5a:	589a      	ldr	r2, [r3, r2]
  2f4c5c:	1c13      	adds	r3, r2, #0
  2f4c5e:	3308      	adds	r3, #8
  2f4c60:	323c      	adds	r2, #60
  2f4c62:	6003      	str	r3, [r0, #0]
  2f4c64:	6082      	str	r2, [r0, #8]
  2f4c66:	3008      	adds	r0, #8
  2f4c68:	f7fb fa64 	bl	2f0134 <_ZN4Data12ObjectEnableD2Ev>
  2f4c6c:	1c20      	adds	r0, r4, #0
  2f4c6e:	f78c fbd9 	bl	281424 <_ZdlPv>
  2f4c72:	1c20      	adds	r0, r4, #0
  2f4c74:	bd10      	pop	{r4, pc}
  2f4c76:	46c0      	nop			(mov r8, r8)
  2f4c78:	0037ef2c 	.word	0x0037ef2c
  2f4c7c:	000022f0 	.word	0x000022f0
