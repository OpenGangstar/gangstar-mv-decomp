/* _ZN10BackgroundC2EP7ASpritei
 * Background::Background(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55326
 * Address: 0x002b95a1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Background
 * Source file candidate: Background.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55326
 * Status: analysis listing
 */

002b95a0 <_ZN10BackgroundC2EP7ASpritei>:
  2b95a0:	b570      	push	{r4, r5, r6, lr}
  2b95a2:	2300      	movs	r3, #0
  2b95a4:	4d09      	ldr	r5, [pc, #36]	(2b95cc <_ZN10BackgroundC2EP7ASpritei+0x2c>)
  2b95a6:	1c04      	adds	r4, r0, #0
  2b95a8:	f001 f900 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2b95ac:	4b08      	ldr	r3, [pc, #32]	(2b95d0 <_ZN10BackgroundC2EP7ASpritei+0x30>)
  2b95ae:	447d      	add	r5, pc
  2b95b0:	1c20      	adds	r0, r4, #0
  2b95b2:	58eb      	ldr	r3, [r5, r3]
  2b95b4:	1c1a      	adds	r2, r3, #0
  2b95b6:	3208      	adds	r2, #8
  2b95b8:	6022      	str	r2, [r4, #0]
  2b95ba:	3370      	adds	r3, #112
  2b95bc:	324c      	adds	r2, #76
  2b95be:	6062      	str	r2, [r4, #4]
  2b95c0:	60a3      	str	r3, [r4, #8]
  2b95c2:	2258      	movs	r2, #88
  2b95c4:	2300      	movs	r3, #0
  2b95c6:	65e3      	str	r3, [r4, #92]
  2b95c8:	54a3      	strb	r3, [r4, r2]
  2b95ca:	bd70      	pop	{r4, r5, r6, pc}
  2b95cc:	003ba5d6 	.word	0x003ba5d6
  2b95d0:	00002c2c 	.word	0x00002c2c
