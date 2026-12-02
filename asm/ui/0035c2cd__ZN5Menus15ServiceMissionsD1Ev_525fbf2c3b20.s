/* _ZN5Menus15ServiceMissionsD1Ev
 * Menus::ServiceMissions::~ServiceMissions()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63037
 * Address: 0x0035c2cd  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63037
 * Status: analysis listing
 */

0035c2cc <_ZN5Menus15ServiceMissionsD1Ev>:
  35c2cc:	b510      	push	{r4, lr}
  35c2ce:	4b05      	ldr	r3, [pc, #20]	(35c2e4 <_ZN5Menus15ServiceMissionsD1Ev+0x18>)
  35c2d0:	4a05      	ldr	r2, [pc, #20]	(35c2e8 <_ZN5Menus15ServiceMissionsD1Ev+0x1c>)
  35c2d2:	1c04      	adds	r4, r0, #0
  35c2d4:	447b      	add	r3, pc
  35c2d6:	589a      	ldr	r2, [r3, r2]
  35c2d8:	3208      	adds	r2, #8
  35c2da:	6002      	str	r2, [r0, #0]
  35c2dc:	f7ff ff58 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c2e0:	1c20      	adds	r0, r4, #0
  35c2e2:	bd10      	pop	{r4, pc}
  35c2e4:	003178b0 	.word	0x003178b0
  35c2e8:	000032c4 	.word	0x000032c4
