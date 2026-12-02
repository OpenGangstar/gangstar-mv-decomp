/* _ZN10BackgroundC1EP7ASpritei
 * Background::Background(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46334
 * Address: 0x002b956d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: Background.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46334
 * Status: analysis listing
 */

002b956c <_ZN10BackgroundC1EP7ASpritei>:
  2b956c:	b570      	push	{r4, r5, r6, lr}
  2b956e:	2300      	movs	r3, #0
  2b9570:	4d09      	ldr	r5, [pc, #36]	(2b9598 <_ZN10BackgroundC1EP7ASpritei+0x2c>)
  2b9572:	1c04      	adds	r4, r0, #0
  2b9574:	f001 f91a 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2b9578:	4b08      	ldr	r3, [pc, #32]	(2b959c <_ZN10BackgroundC1EP7ASpritei+0x30>)
  2b957a:	447d      	add	r5, pc
  2b957c:	1c20      	adds	r0, r4, #0
  2b957e:	58eb      	ldr	r3, [r5, r3]
  2b9580:	1c1a      	adds	r2, r3, #0
  2b9582:	3208      	adds	r2, #8
  2b9584:	6022      	str	r2, [r4, #0]
  2b9586:	3370      	adds	r3, #112
  2b9588:	324c      	adds	r2, #76
  2b958a:	6062      	str	r2, [r4, #4]
  2b958c:	60a3      	str	r3, [r4, #8]
  2b958e:	2258      	movs	r2, #88
  2b9590:	2300      	movs	r3, #0
  2b9592:	65e3      	str	r3, [r4, #92]
  2b9594:	54a3      	strb	r3, [r4, r2]
  2b9596:	bd70      	pop	{r4, r5, r6, pc}
  2b9598:	003ba60a 	.word	0x003ba60a
  2b959c:	00002c2c 	.word	0x00002c2c
