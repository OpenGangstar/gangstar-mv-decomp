/* _ZN8ArmorBarC2EP7ASpriteiii
 * ArmorBar::ArmorBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51799
 * Address: 0x002b93ed  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ArmorBar
 * Source file candidate: ArmorBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51799
 * Status: analysis listing
 */

002b93ec <_ZN8ArmorBarC2EP7ASpriteiii>:
  2b93ec:	b530      	push	{r4, r5, lr}
  2b93ee:	b083      	sub	sp, #12
  2b93f0:	1c04      	adds	r4, r0, #0
  2b93f2:	9806      	ldr	r0, [sp, #24]
  2b93f4:	4d08      	ldr	r5, [pc, #32]	(2b9418 <_ZN8ArmorBarC2EP7ASpriteiii+0x2c>)
  2b93f6:	9000      	str	r0, [sp, #0]
  2b93f8:	1c20      	adds	r0, r4, #0
  2b93fa:	f000 fef5 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2b93fe:	4b07      	ldr	r3, [pc, #28]	(2b941c <_ZN8ArmorBarC2EP7ASpriteiii+0x30>)
  2b9400:	447d      	add	r5, pc
  2b9402:	b003      	add	sp, #12
  2b9404:	58eb      	ldr	r3, [r5, r3]
  2b9406:	1c20      	adds	r0, r4, #0
  2b9408:	1c1a      	adds	r2, r3, #0
  2b940a:	3208      	adds	r2, #8
  2b940c:	6022      	str	r2, [r4, #0]
  2b940e:	3370      	adds	r3, #112
  2b9410:	324c      	adds	r2, #76
  2b9412:	6062      	str	r2, [r4, #4]
  2b9414:	60a3      	str	r3, [r4, #8]
  2b9416:	bd30      	pop	{r4, r5, pc}
  2b9418:	003ba784 	.word	0x003ba784
  2b941c:	0000175c 	.word	0x0000175c
