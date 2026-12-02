/* _ZN8ArmorBarC1EP7ASpriteiii
 * ArmorBar::ArmorBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62390
 * Address: 0x002b93b9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62390
 * Status: analysis listing
 */

002b93b8 <_ZN8ArmorBarC1EP7ASpriteiii>:
  2b93b8:	b530      	push	{r4, r5, lr}
  2b93ba:	b083      	sub	sp, #12
  2b93bc:	1c04      	adds	r4, r0, #0
  2b93be:	9806      	ldr	r0, [sp, #24]
  2b93c0:	4d08      	ldr	r5, [pc, #32]	(2b93e4 <_ZN8ArmorBarC1EP7ASpriteiii+0x2c>)
  2b93c2:	9000      	str	r0, [sp, #0]
  2b93c4:	1c20      	adds	r0, r4, #0
  2b93c6:	f000 ff0f 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2b93ca:	4b07      	ldr	r3, [pc, #28]	(2b93e8 <_ZN8ArmorBarC1EP7ASpriteiii+0x30>)
  2b93cc:	447d      	add	r5, pc
  2b93ce:	b003      	add	sp, #12
  2b93d0:	58eb      	ldr	r3, [r5, r3]
  2b93d2:	1c20      	adds	r0, r4, #0
  2b93d4:	1c1a      	adds	r2, r3, #0
  2b93d6:	3208      	adds	r2, #8
  2b93d8:	6022      	str	r2, [r4, #0]
  2b93da:	3370      	adds	r3, #112
  2b93dc:	324c      	adds	r2, #76
  2b93de:	6062      	str	r2, [r4, #4]
  2b93e0:	60a3      	str	r3, [r4, #8]
  2b93e2:	bd30      	pop	{r4, r5, pc}
  2b93e4:	003ba7b8 	.word	0x003ba7b8
  2b93e8:	0000175c 	.word	0x0000175c
