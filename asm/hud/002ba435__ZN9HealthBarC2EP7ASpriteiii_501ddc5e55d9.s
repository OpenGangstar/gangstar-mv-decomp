/* _ZN9HealthBarC2EP7ASpriteiii
 * HealthBar::HealthBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54292
 * Address: 0x002ba435  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: HealthBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54292
 * Status: analysis listing
 */

002ba434 <_ZN9HealthBarC2EP7ASpriteiii>:
  2ba434:	b530      	push	{r4, r5, lr}
  2ba436:	b083      	sub	sp, #12
  2ba438:	1c04      	adds	r4, r0, #0
  2ba43a:	9806      	ldr	r0, [sp, #24]
  2ba43c:	4d08      	ldr	r5, [pc, #32]	(2ba460 <_ZN9HealthBarC2EP7ASpriteiii+0x2c>)
  2ba43e:	9000      	str	r0, [sp, #0]
  2ba440:	1c20      	adds	r0, r4, #0
  2ba442:	f7ff fed1 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2ba446:	4b07      	ldr	r3, [pc, #28]	(2ba464 <_ZN9HealthBarC2EP7ASpriteiii+0x30>)
  2ba448:	447d      	add	r5, pc
  2ba44a:	b003      	add	sp, #12
  2ba44c:	58eb      	ldr	r3, [r5, r3]
  2ba44e:	1c20      	adds	r0, r4, #0
  2ba450:	1c1a      	adds	r2, r3, #0
  2ba452:	3208      	adds	r2, #8
  2ba454:	6022      	str	r2, [r4, #0]
  2ba456:	3370      	adds	r3, #112
  2ba458:	324c      	adds	r2, #76
  2ba45a:	6062      	str	r2, [r4, #4]
  2ba45c:	60a3      	str	r3, [r4, #8]
  2ba45e:	bd30      	pop	{r4, r5, pc}
  2ba460:	003b973c 	.word	0x003b973c
  2ba464:	00002c7c 	.word	0x00002c7c
