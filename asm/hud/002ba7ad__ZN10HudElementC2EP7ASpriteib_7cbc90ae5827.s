/* _ZN10HudElementC2EP7ASpriteib
 * HudElement::HudElement(ASprite*, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56733
 * Address: 0x002ba7ad  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56733
 * Status: analysis listing
 */

002ba7ac <_ZN10HudElementC2EP7ASpriteib>:
  2ba7ac:	b530      	push	{r4, r5, lr}
  2ba7ae:	4c10      	ldr	r4, [pc, #64]	(2ba7f0 <_ZN10HudElementC2EP7ASpriteib+0x44>)
  2ba7b0:	4d10      	ldr	r5, [pc, #64]	(2ba7f4 <_ZN10HudElementC2EP7ASpriteib+0x48>)
  2ba7b2:	6302      	str	r2, [r0, #48]
  2ba7b4:	447c      	add	r4, pc
  2ba7b6:	5965      	ldr	r5, [r4, r5]
  2ba7b8:	2264      	movs	r2, #100
  2ba7ba:	6342      	str	r2, [r0, #52]
  2ba7bc:	1c2c      	adds	r4, r5, #0
  2ba7be:	3408      	adds	r4, #8
  2ba7c0:	6004      	str	r4, [r0, #0]
  2ba7c2:	344c      	adds	r4, #76
  2ba7c4:	6044      	str	r4, [r0, #4]
  2ba7c6:	2408      	movs	r4, #8
  2ba7c8:	2200      	movs	r2, #0
  2ba7ca:	3570      	adds	r5, #112
  2ba7cc:	60c4      	str	r4, [r0, #12]
  2ba7ce:	2400      	movs	r4, #0
  2ba7d0:	6085      	str	r5, [r0, #8]
  2ba7d2:	6104      	str	r4, [r0, #16]
  2ba7d4:	6144      	str	r4, [r0, #20]
  2ba7d6:	6184      	str	r4, [r0, #24]
  2ba7d8:	61c4      	str	r4, [r0, #28]
  2ba7da:	6204      	str	r4, [r0, #32]
  2ba7dc:	6244      	str	r4, [r0, #36]
  2ba7de:	62c1      	str	r1, [r0, #44]
  2ba7e0:	6382      	str	r2, [r0, #56]
  2ba7e2:	63c2      	str	r2, [r0, #60]
  2ba7e4:	6402      	str	r2, [r0, #64]
  2ba7e6:	2b00      	cmp	r3, #0
  2ba7e8:	d001      	beq.n	2ba7ee <_ZN10HudElementC2EP7ASpriteib+0x42>
  2ba7ea:	2304      	movs	r3, #4
  2ba7ec:	60c3      	str	r3, [r0, #12]
  2ba7ee:	bd30      	pop	{r4, r5, pc}
  2ba7f0:	003b93d0 	.word	0x003b93d0
  2ba7f4:	00003484 	.word	0x00003484
