/* _ZN5Menus8MainMenuD1Ev
 * Menus::MainMenu::~MainMenu()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61385
 * Address: 0x0035c56d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61385
 * Status: analysis listing
 */

0035c56c <_ZN5Menus8MainMenuD1Ev>:
  35c56c:	b510      	push	{r4, lr}
  35c56e:	4b05      	ldr	r3, [pc, #20]	(35c584 <_ZN5Menus8MainMenuD1Ev+0x18>)
  35c570:	4a05      	ldr	r2, [pc, #20]	(35c588 <_ZN5Menus8MainMenuD1Ev+0x1c>)
  35c572:	1c04      	adds	r4, r0, #0
  35c574:	447b      	add	r3, pc
  35c576:	589a      	ldr	r2, [r3, r2]
  35c578:	3208      	adds	r2, #8
  35c57a:	6002      	str	r2, [r0, #0]
  35c57c:	f7ff fe08 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c580:	1c20      	adds	r0, r4, #0
  35c582:	bd10      	pop	{r4, pc}
  35c584:	00317610 	.word	0x00317610
  35c588:	00001c54 	.word	0x00001c54
