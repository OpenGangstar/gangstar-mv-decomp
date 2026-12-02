/* _ZN4Data15ObjectToProtectD0Ev
 * Data::ObjectToProtect::~ObjectToProtect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52112
 * Address: 0x002f6155  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectToProtect
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52112
 * Status: analysis listing
 */

002f6154 <_ZN4Data15ObjectToProtectD0Ev>:
  2f6154:	b510      	push	{r4, lr}
  2f6156:	4b08      	ldr	r3, [pc, #32]	(2f6178 <_ZN4Data15ObjectToProtectD0Ev+0x24>)
  2f6158:	4a08      	ldr	r2, [pc, #32]	(2f617c <_ZN4Data15ObjectToProtectD0Ev+0x28>)
  2f615a:	1c04      	adds	r4, r0, #0
  2f615c:	447b      	add	r3, pc
  2f615e:	589a      	ldr	r2, [r3, r2]
  2f6160:	3208      	adds	r2, #8
  2f6162:	6002      	str	r2, [r0, #0]
  2f6164:	6900      	ldr	r0, [r0, #16]
  2f6166:	2800      	cmp	r0, #0
  2f6168:	d001      	beq.n	2f616e <_ZN4Data15ObjectToProtectD0Ev+0x1a>
  2f616a:	f78b f955 	bl	281418 <_ZdaPv>
  2f616e:	1c20      	adds	r0, r4, #0
  2f6170:	f78b f958 	bl	281424 <_ZdlPv>
  2f6174:	1c20      	adds	r0, r4, #0
  2f6176:	bd10      	pop	{r4, pc}
  2f6178:	0037da28 	.word	0x0037da28
  2f617c:	00001a6c 	.word	0x00001a6c
