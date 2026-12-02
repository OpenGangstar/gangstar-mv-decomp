/* _ZN11SwipeButtonD1Ev
 * SwipeButton::~SwipeButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47018
 * Address: 0x002bed09  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: SwipeButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47018
 * Status: analysis listing
 */

002bed08 <_ZN11SwipeButtonD1Ev>:
  2bed08:	b510      	push	{r4, lr}
  2bed0a:	4b08      	ldr	r3, [pc, #32]	(2bed2c <_ZN11SwipeButtonD1Ev+0x24>)
  2bed0c:	4a08      	ldr	r2, [pc, #32]	(2bed30 <_ZN11SwipeButtonD1Ev+0x28>)
  2bed0e:	1c04      	adds	r4, r0, #0
  2bed10:	447b      	add	r3, pc
  2bed12:	589a      	ldr	r2, [r3, r2]
  2bed14:	1c13      	adds	r3, r2, #0
  2bed16:	3308      	adds	r3, #8
  2bed18:	3270      	adds	r2, #112
  2bed1a:	6003      	str	r3, [r0, #0]
  2bed1c:	334c      	adds	r3, #76
  2bed1e:	6043      	str	r3, [r0, #4]
  2bed20:	6082      	str	r2, [r0, #8]
  2bed22:	f7fb fd8f 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bed26:	1c20      	adds	r0, r4, #0
  2bed28:	bd10      	pop	{r4, pc}
  2bed2a:	46c0      	nop			(mov r8, r8)
  2bed2c:	003b4e74 	.word	0x003b4e74
  2bed30:	000015ec 	.word	0x000015ec
