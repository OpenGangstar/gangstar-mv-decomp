/* _ZN12ToggleButton12processTouchEl
 * ToggleButton::processTouch(long)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54768
 * Address: 0x002bf815  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:ToggleButton
 * Source file candidate: ToggleButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54768
 * Status: analysis listing
 */

002bf814 <_ZN12ToggleButton12processTouchEl>:
  2bf814:	b510      	push	{r4, lr}
  2bf816:	68c3      	ldr	r3, [r0, #12]
  2bf818:	1c04      	adds	r4, r0, #0
  2bf81a:	07da      	lsls	r2, r3, #31
  2bf81c:	d400      	bmi.n	2bf820 <_ZN12ToggleButton12processTouchEl+0xc>
  2bf81e:	bd10      	pop	{r4, pc}
  2bf820:	f000 f980 	bl	2bfb24 <_ZN13VirtualButton12processTouchEl>
  2bf824:	2361      	movs	r3, #97
  2bf826:	5ce3      	ldrb	r3, [r4, r3]
  2bf828:	2b00      	cmp	r3, #0
  2bf82a:	d104      	bne.n	2bf836 <_ZN12ToggleButton12processTouchEl+0x22>
  2bf82c:	2360      	movs	r3, #96
  2bf82e:	5ce1      	ldrb	r1, [r4, r3]
  2bf830:	2201      	movs	r2, #1
  2bf832:	404a      	eors	r2, r1
  2bf834:	54e2      	strb	r2, [r4, r3]
  2bf836:	2201      	movs	r2, #1
  2bf838:	2361      	movs	r3, #97
  2bf83a:	54e2      	strb	r2, [r4, r3]
  2bf83c:	e7ef      	b.n	2bf81e <_ZN12ToggleButton12processTouchEl+0xa>
