/* _ZN4Data12ScriptAssignD1Ev
 * Data::ScriptAssign::~ScriptAssign()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47556
 * Address: 0x002f0fe5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ScriptAssign
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47556
 * Status: analysis listing
 */

002f0fe4 <_ZN4Data12ScriptAssignD1Ev>:
  2f0fe4:	b510      	push	{r4, lr}
  2f0fe6:	4b09      	ldr	r3, [pc, #36]	(2f100c <_ZN4Data12ScriptAssignD1Ev+0x28>)
  2f0fe8:	4a09      	ldr	r2, [pc, #36]	(2f1010 <_ZN4Data12ScriptAssignD1Ev+0x2c>)
  2f0fea:	1c04      	adds	r4, r0, #0
  2f0fec:	447b      	add	r3, pc
  2f0fee:	589a      	ldr	r2, [r3, r2]
  2f0ff0:	3208      	adds	r2, #8
  2f0ff2:	6002      	str	r2, [r0, #0]
  2f0ff4:	68c0      	ldr	r0, [r0, #12]
  2f0ff6:	2800      	cmp	r0, #0
  2f0ff8:	d001      	beq.n	2f0ffe <_ZN4Data12ScriptAssignD1Ev+0x1a>
  2f0ffa:	f790 fa0d 	bl	281418 <_ZdaPv>
  2f0ffe:	6960      	ldr	r0, [r4, #20]
  2f1000:	2800      	cmp	r0, #0
  2f1002:	d001      	beq.n	2f1008 <_ZN4Data12ScriptAssignD1Ev+0x24>
  2f1004:	f790 fa08 	bl	281418 <_ZdaPv>
  2f1008:	1c20      	adds	r0, r4, #0
  2f100a:	bd10      	pop	{r4, pc}
  2f100c:	00382b98 	.word	0x00382b98
  2f1010:	00001ac4 	.word	0x00001ac4
