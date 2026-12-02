/* _ZN4Data13ObjectPlayVFXD0Ev
 * Data::ObjectPlayVFX::~ObjectPlayVFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46298
 * Address: 0x002f5ff5  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectPlayVFX
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46298
 * Status: analysis listing
 */

002f5ff4 <_ZN4Data13ObjectPlayVFXD0Ev>:
  2f5ff4:	b510      	push	{r4, lr}
  2f5ff6:	4b08      	ldr	r3, [pc, #32]	(2f6018 <_ZN4Data13ObjectPlayVFXD0Ev+0x24>)
  2f5ff8:	4a08      	ldr	r2, [pc, #32]	(2f601c <_ZN4Data13ObjectPlayVFXD0Ev+0x28>)
  2f5ffa:	1c04      	adds	r4, r0, #0
  2f5ffc:	447b      	add	r3, pc
  2f5ffe:	589a      	ldr	r2, [r3, r2]
  2f6000:	3208      	adds	r2, #8
  2f6002:	6002      	str	r2, [r0, #0]
  2f6004:	6900      	ldr	r0, [r0, #16]
  2f6006:	2800      	cmp	r0, #0
  2f6008:	d001      	beq.n	2f600e <_ZN4Data13ObjectPlayVFXD0Ev+0x1a>
  2f600a:	f78b fa05 	bl	281418 <_ZdaPv>
  2f600e:	1c20      	adds	r0, r4, #0
  2f6010:	f78b fa08 	bl	281424 <_ZdlPv>
  2f6014:	1c20      	adds	r0, r4, #0
  2f6016:	bd10      	pop	{r4, pc}
  2f6018:	0037db88 	.word	0x0037db88
  2f601c:	000010e0 	.word	0x000010e0
