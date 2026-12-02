/* _ZN9HealthBarC1EP7ASpriteiii
 * HealthBar::HealthBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48419
 * Address: 0x002ba401  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: HealthBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48419
 * Status: analysis listing
 */

002ba400 <_ZN9HealthBarC1EP7ASpriteiii>:
  2ba400:	b530      	push	{r4, r5, lr}
  2ba402:	b083      	sub	sp, #12
  2ba404:	1c04      	adds	r4, r0, #0
  2ba406:	9806      	ldr	r0, [sp, #24]
  2ba408:	4d08      	ldr	r5, [pc, #32]	(2ba42c <_ZN9HealthBarC1EP7ASpriteiii+0x2c>)
  2ba40a:	9000      	str	r0, [sp, #0]
  2ba40c:	1c20      	adds	r0, r4, #0
  2ba40e:	f7ff feeb 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2ba412:	4b07      	ldr	r3, [pc, #28]	(2ba430 <_ZN9HealthBarC1EP7ASpriteiii+0x30>)
  2ba414:	447d      	add	r5, pc
  2ba416:	b003      	add	sp, #12
  2ba418:	58eb      	ldr	r3, [r5, r3]
  2ba41a:	1c20      	adds	r0, r4, #0
  2ba41c:	1c1a      	adds	r2, r3, #0
  2ba41e:	3208      	adds	r2, #8
  2ba420:	6022      	str	r2, [r4, #0]
  2ba422:	3370      	adds	r3, #112
  2ba424:	324c      	adds	r2, #76
  2ba426:	6062      	str	r2, [r4, #4]
  2ba428:	60a3      	str	r3, [r4, #8]
  2ba42a:	bd30      	pop	{r4, r5, pc}
  2ba42c:	003b9770 	.word	0x003b9770
  2ba430:	00002c7c 	.word	0x00002c7c
