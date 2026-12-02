/* _ZN10HudElement5blinkEbb
 * HudElement::blink(bool, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56380
 * Address: 0x002ba939  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56380
 * Status: analysis listing
 */

002ba938 <_ZN10HudElement5blinkEbb>:
  2ba938:	b570      	push	{r4, r5, r6, lr}
  2ba93a:	6803      	ldr	r3, [r0, #0]
  2ba93c:	1c04      	adds	r4, r0, #0
  2ba93e:	1c0d      	adds	r5, r1, #0
  2ba940:	695b      	ldr	r3, [r3, #20]
  2ba942:	1c16      	adds	r6, r2, #0
  2ba944:	4798      	blx	r3
  2ba946:	2800      	cmp	r0, #0
  2ba948:	d106      	bne.n	2ba958 <_ZN10HudElement5blinkEbb+0x20>
  2ba94a:	2e00      	cmp	r6, #0
  2ba94c:	d104      	bne.n	2ba958 <_ZN10HudElement5blinkEbb+0x20>
  2ba94e:	68e3      	ldr	r3, [r4, #12]
  2ba950:	2210      	movs	r2, #16
  2ba952:	4393      	bics	r3, r2
  2ba954:	60e3      	str	r3, [r4, #12]
  2ba956:	bd70      	pop	{r4, r5, r6, pc}
  2ba958:	2d00      	cmp	r5, #0
  2ba95a:	d0f8      	beq.n	2ba94e <_ZN10HudElement5blinkEbb+0x16>
  2ba95c:	68e2      	ldr	r2, [r4, #12]
  2ba95e:	2310      	movs	r3, #16
  2ba960:	4313      	orrs	r3, r2
  2ba962:	60e3      	str	r3, [r4, #12]
  2ba964:	e7f7      	b.n	2ba956 <_ZN10HudElement5blinkEbb+0x1e>
