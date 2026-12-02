/* _ZN4Data13ObjectPlaySFXD0Ev
 * Data::ObjectPlaySFX::~ObjectPlaySFX()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54381
 * Address: 0x002f5fc9  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectPlaySFX
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54381
 * Status: analysis listing
 */

002f5fc8 <_ZN4Data13ObjectPlaySFXD0Ev>:
  2f5fc8:	b510      	push	{r4, lr}
  2f5fca:	4b08      	ldr	r3, [pc, #32]	(2f5fec <_ZN4Data13ObjectPlaySFXD0Ev+0x24>)
  2f5fcc:	4a08      	ldr	r2, [pc, #32]	(2f5ff0 <_ZN4Data13ObjectPlaySFXD0Ev+0x28>)
  2f5fce:	1c04      	adds	r4, r0, #0
  2f5fd0:	447b      	add	r3, pc
  2f5fd2:	589a      	ldr	r2, [r3, r2]
  2f5fd4:	3208      	adds	r2, #8
  2f5fd6:	6002      	str	r2, [r0, #0]
  2f5fd8:	6900      	ldr	r0, [r0, #16]
  2f5fda:	2800      	cmp	r0, #0
  2f5fdc:	d001      	beq.n	2f5fe2 <_ZN4Data13ObjectPlaySFXD0Ev+0x1a>
  2f5fde:	f78b fa1b 	bl	281418 <_ZdaPv>
  2f5fe2:	1c20      	adds	r0, r4, #0
  2f5fe4:	f78b fa1e 	bl	281424 <_ZdlPv>
  2f5fe8:	1c20      	adds	r0, r4, #0
  2f5fea:	bd10      	pop	{r4, pc}
  2f5fec:	0037dbb4 	.word	0x0037dbb4
  2f5ff0:	00001a8c 	.word	0x00001a8c
