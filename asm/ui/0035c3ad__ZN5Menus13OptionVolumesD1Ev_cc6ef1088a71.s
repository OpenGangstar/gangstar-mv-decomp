/* _ZN5Menus13OptionVolumesD1Ev
 * Menus::OptionVolumes::~OptionVolumes()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58398
 * Address: 0x0035c3ad  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58398
 * Status: analysis listing
 */

0035c3ac <_ZN5Menus13OptionVolumesD1Ev>:
  35c3ac:	b510      	push	{r4, lr}
  35c3ae:	4b05      	ldr	r3, [pc, #20]	(35c3c4 <_ZN5Menus13OptionVolumesD1Ev+0x18>)
  35c3b0:	4a05      	ldr	r2, [pc, #20]	(35c3c8 <_ZN5Menus13OptionVolumesD1Ev+0x1c>)
  35c3b2:	1c04      	adds	r4, r0, #0
  35c3b4:	447b      	add	r3, pc
  35c3b6:	589a      	ldr	r2, [r3, r2]
  35c3b8:	3208      	adds	r2, #8
  35c3ba:	6002      	str	r2, [r0, #0]
  35c3bc:	f7ff fee8 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c3c0:	1c20      	adds	r0, r4, #0
  35c3c2:	bd10      	pop	{r4, pc}
  35c3c4:	003177d0 	.word	0x003177d0
  35c3c8:	000032c4 	.word	0x000032c4
