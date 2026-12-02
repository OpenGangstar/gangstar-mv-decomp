/* _ZN5Menus8ServicesD1Ev
 * Menus::Services::~Services()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53126
 * Address: 0x0035c2ad  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53126
 * Status: analysis listing
 */

0035c2ac <_ZN5Menus8ServicesD1Ev>:
  35c2ac:	b510      	push	{r4, lr}
  35c2ae:	4b05      	ldr	r3, [pc, #20]	(35c2c4 <_ZN5Menus8ServicesD1Ev+0x18>)
  35c2b0:	4a05      	ldr	r2, [pc, #20]	(35c2c8 <_ZN5Menus8ServicesD1Ev+0x1c>)
  35c2b2:	1c04      	adds	r4, r0, #0
  35c2b4:	447b      	add	r3, pc
  35c2b6:	589a      	ldr	r2, [r3, r2]
  35c2b8:	3208      	adds	r2, #8
  35c2ba:	6002      	str	r2, [r0, #0]
  35c2bc:	f7ff ff68 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c2c0:	1c20      	adds	r0, r4, #0
  35c2c2:	bd10      	pop	{r4, pc}
  35c2c4:	003178d0 	.word	0x003178d0
  35c2c8:	000032c4 	.word	0x000032c4
