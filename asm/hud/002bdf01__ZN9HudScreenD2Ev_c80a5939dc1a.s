/* _ZN9HudScreenD2Ev
 * HudScreen::~HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70713
 * Address: 0x002bdf01  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70713
 * Status: analysis listing
 */

002bdf00 <_ZN9HudScreenD2Ev>:
  2bdf00:	b510      	push	{r4, lr}
  2bdf02:	4b08      	ldr	r3, [pc, #32]	(2bdf24 <_ZN9HudScreenD2Ev+0x24>)
  2bdf04:	4a08      	ldr	r2, [pc, #32]	(2bdf28 <_ZN9HudScreenD2Ev+0x28>)
  2bdf06:	1c04      	adds	r4, r0, #0
  2bdf08:	447b      	add	r3, pc
  2bdf0a:	589a      	ldr	r2, [r3, r2]
  2bdf0c:	1c13      	adds	r3, r2, #0
  2bdf0e:	3308      	adds	r3, #8
  2bdf10:	3270      	adds	r2, #112
  2bdf12:	6003      	str	r3, [r0, #0]
  2bdf14:	334c      	adds	r3, #76
  2bdf16:	6043      	str	r3, [r0, #4]
  2bdf18:	6082      	str	r2, [r0, #8]
  2bdf1a:	f7fc fc93 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bdf1e:	1c20      	adds	r0, r4, #0
  2bdf20:	bd10      	pop	{r4, pc}
  2bdf22:	46c0      	nop			(mov r8, r8)
  2bdf24:	003b5c7c 	.word	0x003b5c7c
  2bdf28:	00000940 	.word	0x00000940
