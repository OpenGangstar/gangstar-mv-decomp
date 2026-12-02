/* _ZNK10HudElement6draw2dEv
 * HudElement::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57561
 * Address: 0x002bab69  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57561
 * Status: analysis listing
 */

002bab68 <_ZNK10HudElement6draw2dEv>:
  2bab68:	b510      	push	{r4, lr}
  2bab6a:	68c3      	ldr	r3, [r0, #12]
  2bab6c:	b082      	sub	sp, #8
  2bab6e:	1c04      	adds	r4, r0, #0
  2bab70:	07da      	lsls	r2, r3, #31
  2bab72:	d50b      	bpl.n	2bab8c <_ZNK10HudElement6draw2dEv+0x24>
  2bab74:	f7ff ff0a 	bl	2ba98c <_ZNK10HudElement8setAlphaEv>
  2bab78:	6ae0      	ldr	r0, [r4, #44]
  2bab7a:	2300      	movs	r3, #0
  2bab7c:	6b21      	ldr	r1, [r4, #48]
  2bab7e:	2200      	movs	r2, #0
  2bab80:	9300      	str	r3, [sp, #0]
  2bab82:	f0a9 fe1f 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2bab86:	1c20      	adds	r0, r4, #0
  2bab88:	f7ff febe 	bl	2ba908 <_ZNK10HudElement10resetAlphaEv>
  2bab8c:	b002      	add	sp, #8
  2bab8e:	bd10      	pop	{r4, pc}
