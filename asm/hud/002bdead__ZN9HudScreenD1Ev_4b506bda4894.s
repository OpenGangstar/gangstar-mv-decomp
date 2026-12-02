/* _ZN9HudScreenD1Ev
 * HudScreen::~HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49219
 * Address: 0x002bdead  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49219
 * Status: analysis listing
 */

002bdeac <_ZN9HudScreenD1Ev>:
  2bdeac:	b510      	push	{r4, lr}
  2bdeae:	4b08      	ldr	r3, [pc, #32]	(2bded0 <_ZN9HudScreenD1Ev+0x24>)
  2bdeb0:	4a08      	ldr	r2, [pc, #32]	(2bded4 <_ZN9HudScreenD1Ev+0x28>)
  2bdeb2:	1c04      	adds	r4, r0, #0
  2bdeb4:	447b      	add	r3, pc
  2bdeb6:	589a      	ldr	r2, [r3, r2]
  2bdeb8:	1c13      	adds	r3, r2, #0
  2bdeba:	3308      	adds	r3, #8
  2bdebc:	3270      	adds	r2, #112
  2bdebe:	6003      	str	r3, [r0, #0]
  2bdec0:	334c      	adds	r3, #76
  2bdec2:	6043      	str	r3, [r0, #4]
  2bdec4:	6082      	str	r2, [r0, #8]
  2bdec6:	f7fc fcbd 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bdeca:	1c20      	adds	r0, r4, #0
  2bdecc:	bd10      	pop	{r4, pc}
  2bdece:	46c0      	nop			(mov r8, r8)
  2bded0:	003b5cd0 	.word	0x003b5cd0
  2bded4:	00000940 	.word	0x00000940
