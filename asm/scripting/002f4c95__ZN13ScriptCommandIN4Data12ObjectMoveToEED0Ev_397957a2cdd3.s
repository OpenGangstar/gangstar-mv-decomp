/* _ZN13ScriptCommandIN4Data12ObjectMoveToEED0Ev
 * ScriptCommand<Data::ObjectMoveTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56971
 * Address: 0x002f4c95  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56971
 * Status: analysis listing
 */

002f4c94 <_ZN13ScriptCommandIN4Data12ObjectMoveToEED0Ev>:
  2f4c94:	b510      	push	{r4, lr}
  2f4c96:	4b09      	ldr	r3, [pc, #36]	(2f4cbc <_ZN13ScriptCommandIN4Data12ObjectMoveToEED0Ev+0x28>)
  2f4c98:	4a09      	ldr	r2, [pc, #36]	(2f4cc0 <_ZN13ScriptCommandIN4Data12ObjectMoveToEED0Ev+0x2c>)
  2f4c9a:	1c04      	adds	r4, r0, #0
  2f4c9c:	447b      	add	r3, pc
  2f4c9e:	589a      	ldr	r2, [r3, r2]
  2f4ca0:	1c13      	adds	r3, r2, #0
  2f4ca2:	3308      	adds	r3, #8
  2f4ca4:	323c      	adds	r2, #60
  2f4ca6:	6003      	str	r3, [r0, #0]
  2f4ca8:	6082      	str	r2, [r0, #8]
  2f4caa:	3008      	adds	r0, #8
  2f4cac:	f7fb faae 	bl	2f020c <_ZN4Data12ObjectMoveToD2Ev>
  2f4cb0:	1c20      	adds	r0, r4, #0
  2f4cb2:	f78c fbb7 	bl	281424 <_ZdlPv>
  2f4cb6:	1c20      	adds	r0, r4, #0
  2f4cb8:	bd10      	pop	{r4, pc}
  2f4cba:	46c0      	nop			(mov r8, r8)
  2f4cbc:	0037eee8 	.word	0x0037eee8
  2f4cc0:	000007d4 	.word	0x000007d4
