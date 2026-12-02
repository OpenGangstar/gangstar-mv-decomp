/* _ZN6CarBarC1EP7ASpriteiii
 * CarBar::CarBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62192
 * Address: 0x002b97ed  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: CarBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62192
 * Status: analysis listing
 */

002b97ec <_ZN6CarBarC1EP7ASpriteiii>:
  2b97ec:	b530      	push	{r4, r5, lr}
  2b97ee:	b083      	sub	sp, #12
  2b97f0:	1c04      	adds	r4, r0, #0
  2b97f2:	9806      	ldr	r0, [sp, #24]
  2b97f4:	4d08      	ldr	r5, [pc, #32]	(2b9818 <_ZN6CarBarC1EP7ASpriteiii+0x2c>)
  2b97f6:	9000      	str	r0, [sp, #0]
  2b97f8:	1c20      	adds	r0, r4, #0
  2b97fa:	f000 fcf5 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2b97fe:	4b07      	ldr	r3, [pc, #28]	(2b981c <_ZN6CarBarC1EP7ASpriteiii+0x30>)
  2b9800:	447d      	add	r5, pc
  2b9802:	b003      	add	sp, #12
  2b9804:	58eb      	ldr	r3, [r5, r3]
  2b9806:	1c20      	adds	r0, r4, #0
  2b9808:	1c1a      	adds	r2, r3, #0
  2b980a:	3208      	adds	r2, #8
  2b980c:	6022      	str	r2, [r4, #0]
  2b980e:	3370      	adds	r3, #112
  2b9810:	324c      	adds	r2, #76
  2b9812:	6062      	str	r2, [r4, #4]
  2b9814:	60a3      	str	r3, [r4, #8]
  2b9816:	bd30      	pop	{r4, r5, pc}
  2b9818:	003ba384 	.word	0x003ba384
  2b981c:	00002c70 	.word	0x00002c70
