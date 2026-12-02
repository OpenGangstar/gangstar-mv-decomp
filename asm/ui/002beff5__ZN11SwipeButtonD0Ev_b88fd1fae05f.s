/* _ZN11SwipeButtonD0Ev
 * SwipeButton::~SwipeButton()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63839
 * Address: 0x002beff5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SwipeButton
 * Source file candidate: SwipeButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63839
 * Status: analysis listing
 */

002beff4 <_ZN11SwipeButtonD0Ev>:
  2beff4:	b510      	push	{r4, lr}
  2beff6:	4b09      	ldr	r3, [pc, #36]	(2bf01c <_ZN11SwipeButtonD0Ev+0x28>)
  2beff8:	4a09      	ldr	r2, [pc, #36]	(2bf020 <_ZN11SwipeButtonD0Ev+0x2c>)
  2beffa:	1c04      	adds	r4, r0, #0
  2beffc:	447b      	add	r3, pc
  2beffe:	589a      	ldr	r2, [r3, r2]
  2bf000:	1c13      	adds	r3, r2, #0
  2bf002:	3308      	adds	r3, #8
  2bf004:	3270      	adds	r2, #112
  2bf006:	6003      	str	r3, [r0, #0]
  2bf008:	334c      	adds	r3, #76
  2bf00a:	6043      	str	r3, [r0, #4]
  2bf00c:	6082      	str	r2, [r0, #8]
  2bf00e:	f7fb fc19 	bl	2ba844 <_ZN10HudElementD2Ev>
  2bf012:	1c20      	adds	r0, r4, #0
  2bf014:	f7c2 fa06 	bl	281424 <_ZdlPv>
  2bf018:	1c20      	adds	r0, r4, #0
  2bf01a:	bd10      	pop	{r4, pc}
  2bf01c:	003b4b88 	.word	0x003b4b88
  2bf020:	000015ec 	.word	0x000015ec
