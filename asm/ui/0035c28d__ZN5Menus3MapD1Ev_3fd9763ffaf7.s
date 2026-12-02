/* _ZN5Menus3MapD1Ev
 * Menus::Map::~Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46014
 * Address: 0x0035c28d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46014
 * Status: analysis listing
 */

0035c28c <_ZN5Menus3MapD1Ev>:
  35c28c:	b510      	push	{r4, lr}
  35c28e:	4b05      	ldr	r3, [pc, #20]	(35c2a4 <_ZN5Menus3MapD1Ev+0x18>)
  35c290:	4a05      	ldr	r2, [pc, #20]	(35c2a8 <_ZN5Menus3MapD1Ev+0x1c>)
  35c292:	1c04      	adds	r4, r0, #0
  35c294:	447b      	add	r3, pc
  35c296:	589a      	ldr	r2, [r3, r2]
  35c298:	3208      	adds	r2, #8
  35c29a:	6002      	str	r2, [r0, #0]
  35c29c:	f7ff ff78 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c2a0:	1c20      	adds	r0, r4, #0
  35c2a2:	bd10      	pop	{r4, pc}
  35c2a4:	003178f0 	.word	0x003178f0
  35c2a8:	000032c4 	.word	0x000032c4
