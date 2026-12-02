/* _ZN4Data12ScriptAssignD2Ev
 * Data::ScriptAssign::~ScriptAssign()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53184
 * Address: 0x002f0f3d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptAssign
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53184
 * Status: analysis listing
 */

002f0f3c <_ZN4Data12ScriptAssignD2Ev>:
  2f0f3c:	b510      	push	{r4, lr}
  2f0f3e:	4b09      	ldr	r3, [pc, #36]	(2f0f64 <_ZN4Data12ScriptAssignD2Ev+0x28>)
  2f0f40:	4a09      	ldr	r2, [pc, #36]	(2f0f68 <_ZN4Data12ScriptAssignD2Ev+0x2c>)
  2f0f42:	1c04      	adds	r4, r0, #0
  2f0f44:	447b      	add	r3, pc
  2f0f46:	589a      	ldr	r2, [r3, r2]
  2f0f48:	3208      	adds	r2, #8
  2f0f4a:	6002      	str	r2, [r0, #0]
  2f0f4c:	68c0      	ldr	r0, [r0, #12]
  2f0f4e:	2800      	cmp	r0, #0
  2f0f50:	d001      	beq.n	2f0f56 <_ZN4Data12ScriptAssignD2Ev+0x1a>
  2f0f52:	f790 fa61 	bl	281418 <_ZdaPv>
  2f0f56:	6960      	ldr	r0, [r4, #20]
  2f0f58:	2800      	cmp	r0, #0
  2f0f5a:	d001      	beq.n	2f0f60 <_ZN4Data12ScriptAssignD2Ev+0x24>
  2f0f5c:	f790 fa5c 	bl	281418 <_ZdaPv>
  2f0f60:	1c20      	adds	r0, r4, #0
  2f0f62:	bd10      	pop	{r4, pc}
  2f0f64:	00382c40 	.word	0x00382c40
  2f0f68:	00001ac4 	.word	0x00001ac4
