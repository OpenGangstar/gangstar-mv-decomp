/* _ZN5Menus3MapD0Ev
 * Menus::Map::~Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54090
 * Address: 0x0035c881  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54090
 * Status: analysis listing
 */

0035c880 <_ZN5Menus3MapD0Ev>:
  35c880:	b510      	push	{r4, lr}
  35c882:	4b07      	ldr	r3, [pc, #28]	(35c8a0 <_ZN5Menus3MapD0Ev+0x20>)
  35c884:	4a07      	ldr	r2, [pc, #28]	(35c8a4 <_ZN5Menus3MapD0Ev+0x24>)
  35c886:	1c04      	adds	r4, r0, #0
  35c888:	447b      	add	r3, pc
  35c88a:	589a      	ldr	r2, [r3, r2]
  35c88c:	3208      	adds	r2, #8
  35c88e:	6002      	str	r2, [r0, #0]
  35c890:	f7ff fc7e 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c894:	1c20      	adds	r0, r4, #0
  35c896:	f724 fdc5 	bl	281424 <_ZdlPv>
  35c89a:	1c20      	adds	r0, r4, #0
  35c89c:	bd10      	pop	{r4, pc}
  35c89e:	46c0      	nop			(mov r8, r8)
  35c8a0:	003172fc 	.word	0x003172fc
  35c8a4:	000032c4 	.word	0x000032c4
