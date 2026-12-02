/* _ZN6CarBarC2EP7ASpriteiii
 * CarBar::CarBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50377
 * Address: 0x002b9821  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: CarBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50377
 * Status: analysis listing
 */

002b9820 <_ZN6CarBarC2EP7ASpriteiii>:
  2b9820:	b530      	push	{r4, r5, lr}
  2b9822:	b083      	sub	sp, #12
  2b9824:	1c04      	adds	r4, r0, #0
  2b9826:	9806      	ldr	r0, [sp, #24]
  2b9828:	4d08      	ldr	r5, [pc, #32]	(2b984c <_ZN6CarBarC2EP7ASpriteiii+0x2c>)
  2b982a:	9000      	str	r0, [sp, #0]
  2b982c:	1c20      	adds	r0, r4, #0
  2b982e:	f000 fcdb 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2b9832:	4b07      	ldr	r3, [pc, #28]	(2b9850 <_ZN6CarBarC2EP7ASpriteiii+0x30>)
  2b9834:	447d      	add	r5, pc
  2b9836:	b003      	add	sp, #12
  2b9838:	58eb      	ldr	r3, [r5, r3]
  2b983a:	1c20      	adds	r0, r4, #0
  2b983c:	1c1a      	adds	r2, r3, #0
  2b983e:	3208      	adds	r2, #8
  2b9840:	6022      	str	r2, [r4, #0]
  2b9842:	3370      	adds	r3, #112
  2b9844:	324c      	adds	r2, #76
  2b9846:	6062      	str	r2, [r4, #4]
  2b9848:	60a3      	str	r3, [r4, #8]
  2b984a:	bd30      	pop	{r4, r5, pc}
  2b984c:	003ba350 	.word	0x003ba350
  2b9850:	00002c70 	.word	0x00002c70
