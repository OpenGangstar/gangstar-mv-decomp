/* _ZNK8SpyGauge6draw2dEv
 * SpyGauge::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52387
 * Address: 0x002beb41  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:SpyGauge
 * Source file candidate: SpyGauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52387
 * Status: analysis listing
 */

002beb40 <_ZNK8SpyGauge6draw2dEv>:
  2beb40:	b530      	push	{r4, r5, lr}
  2beb42:	4b14      	ldr	r3, [pc, #80]	(2beb94 <_ZNK8SpyGauge6draw2dEv+0x54>)
  2beb44:	4a14      	ldr	r2, [pc, #80]	(2beb98 <_ZNK8SpyGauge6draw2dEv+0x58>)
  2beb46:	b083      	sub	sp, #12
  2beb48:	447b      	add	r3, pc
  2beb4a:	589b      	ldr	r3, [r3, r2]
  2beb4c:	1c04      	adds	r4, r0, #0
  2beb4e:	681b      	ldr	r3, [r3, #0]
  2beb50:	2b00      	cmp	r3, #0
  2beb52:	d002      	beq.n	2beb5a <_ZNK8SpyGauge6draw2dEv+0x1a>
  2beb54:	68c3      	ldr	r3, [r0, #12]
  2beb56:	07da      	lsls	r2, r3, #31
  2beb58:	d401      	bmi.n	2beb5e <_ZNK8SpyGauge6draw2dEv+0x1e>
  2beb5a:	b003      	add	sp, #12
  2beb5c:	bd30      	pop	{r4, r5, pc}
  2beb5e:	f7fc f803 	bl	2bab68 <_ZNK10HudElement6draw2dEv>
  2beb62:	2388      	movs	r3, #136
  2beb64:	58e1      	ldr	r1, [r4, r3]
  2beb66:	2500      	movs	r5, #0
  2beb68:	6ae0      	ldr	r0, [r4, #44]
  2beb6a:	2200      	movs	r2, #0
  2beb6c:	2300      	movs	r3, #0
  2beb6e:	9500      	str	r5, [sp, #0]
  2beb70:	f0a5 fe28 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2beb74:	238c      	movs	r3, #140
  2beb76:	58e1      	ldr	r1, [r4, r3]
  2beb78:	6ae0      	ldr	r0, [r4, #44]
  2beb7a:	2200      	movs	r2, #0
  2beb7c:	2300      	movs	r3, #0
  2beb7e:	9500      	str	r5, [sp, #0]
  2beb80:	f0a5 fe20 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2beb84:	6ae0      	ldr	r0, [r4, #44]
  2beb86:	6ea2      	ldr	r2, [r4, #104]
  2beb88:	2196      	movs	r1, #150
  2beb8a:	2300      	movs	r3, #0
  2beb8c:	9500      	str	r5, [sp, #0]
  2beb8e:	f0a5 fe19 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2beb92:	e7e2      	b.n	2beb5a <_ZNK8SpyGauge6draw2dEv+0x1a>
  2beb94:	003b503c 	.word	0x003b503c
  2beb98:	00002844 	.word	0x00002844
