/* _ZN4Data9ItemPlaceD0Ev
 * Data::ItemPlace::~ItemPlace()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48482
 * Address: 0x002f5eed  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ItemPlace
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48482
 * Status: analysis listing
 */

002f5eec <_ZN4Data9ItemPlaceD0Ev>:
  2f5eec:	b510      	push	{r4, lr}
  2f5eee:	4b08      	ldr	r3, [pc, #32]	(2f5f10 <_ZN4Data9ItemPlaceD0Ev+0x24>)
  2f5ef0:	4a08      	ldr	r2, [pc, #32]	(2f5f14 <_ZN4Data9ItemPlaceD0Ev+0x28>)
  2f5ef2:	1c04      	adds	r4, r0, #0
  2f5ef4:	447b      	add	r3, pc
  2f5ef6:	589a      	ldr	r2, [r3, r2]
  2f5ef8:	3208      	adds	r2, #8
  2f5efa:	6002      	str	r2, [r0, #0]
  2f5efc:	6900      	ldr	r0, [r0, #16]
  2f5efe:	2800      	cmp	r0, #0
  2f5f00:	d001      	beq.n	2f5f06 <_ZN4Data9ItemPlaceD0Ev+0x1a>
  2f5f02:	f78b fa89 	bl	281418 <_ZdaPv>
  2f5f06:	1c20      	adds	r0, r4, #0
  2f5f08:	f78b fa8c 	bl	281424 <_ZdlPv>
  2f5f0c:	1c20      	adds	r0, r4, #0
  2f5f0e:	bd10      	pop	{r4, pc}
  2f5f10:	0037dc90 	.word	0x0037dc90
  2f5f14:	00000570 	.word	0x00000570
