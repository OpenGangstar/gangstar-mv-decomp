/* _ZN10HudElementC1EP7ASpriteib
 * HudElement::HudElement(ASprite*, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67744
 * Address: 0x002ba7f9  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudElement
 * Source file candidate: HudElement.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67744
 * Status: analysis listing
 */

002ba7f8 <_ZN10HudElementC1EP7ASpriteib>:
  2ba7f8:	b530      	push	{r4, r5, lr}
  2ba7fa:	4c10      	ldr	r4, [pc, #64]	(2ba83c <_ZN10HudElementC1EP7ASpriteib+0x44>)
  2ba7fc:	4d10      	ldr	r5, [pc, #64]	(2ba840 <_ZN10HudElementC1EP7ASpriteib+0x48>)
  2ba7fe:	6302      	str	r2, [r0, #48]
  2ba800:	447c      	add	r4, pc
  2ba802:	5965      	ldr	r5, [r4, r5]
  2ba804:	2264      	movs	r2, #100
  2ba806:	6342      	str	r2, [r0, #52]
  2ba808:	1c2c      	adds	r4, r5, #0
  2ba80a:	3408      	adds	r4, #8
  2ba80c:	6004      	str	r4, [r0, #0]
  2ba80e:	344c      	adds	r4, #76
  2ba810:	6044      	str	r4, [r0, #4]
  2ba812:	2408      	movs	r4, #8
  2ba814:	2200      	movs	r2, #0
  2ba816:	3570      	adds	r5, #112
  2ba818:	60c4      	str	r4, [r0, #12]
  2ba81a:	2400      	movs	r4, #0
  2ba81c:	6085      	str	r5, [r0, #8]
  2ba81e:	6104      	str	r4, [r0, #16]
  2ba820:	6144      	str	r4, [r0, #20]
  2ba822:	6184      	str	r4, [r0, #24]
  2ba824:	61c4      	str	r4, [r0, #28]
  2ba826:	6204      	str	r4, [r0, #32]
  2ba828:	6244      	str	r4, [r0, #36]
  2ba82a:	62c1      	str	r1, [r0, #44]
  2ba82c:	6382      	str	r2, [r0, #56]
  2ba82e:	63c2      	str	r2, [r0, #60]
  2ba830:	6402      	str	r2, [r0, #64]
  2ba832:	2b00      	cmp	r3, #0
  2ba834:	d001      	beq.n	2ba83a <_ZN10HudElementC1EP7ASpriteib+0x42>
  2ba836:	2304      	movs	r3, #4
  2ba838:	60c3      	str	r3, [r0, #12]
  2ba83a:	bd30      	pop	{r4, r5, pc}
  2ba83c:	003b9384 	.word	0x003b9384
  2ba840:	00003484 	.word	0x00003484
