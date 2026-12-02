/* _ZN8ThrowBarC1EP7ASpriteiii
 * ThrowBar::ThrowBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59550
 * Address: 0x002bf6f5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: ThrowBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59550
 * Status: analysis listing
 */

002bf6f4 <_ZN8ThrowBarC1EP7ASpriteiii>:
  2bf6f4:	b530      	push	{r4, r5, lr}
  2bf6f6:	b083      	sub	sp, #12
  2bf6f8:	1c04      	adds	r4, r0, #0
  2bf6fa:	9806      	ldr	r0, [sp, #24]
  2bf6fc:	4d09      	ldr	r5, [pc, #36]	(2bf724 <_ZN8ThrowBarC1EP7ASpriteiii+0x30>)
  2bf6fe:	9000      	str	r0, [sp, #0]
  2bf700:	1c20      	adds	r0, r4, #0
  2bf702:	f7fa fd71 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2bf706:	4b08      	ldr	r3, [pc, #32]	(2bf728 <_ZN8ThrowBarC1EP7ASpriteiii+0x34>)
  2bf708:	447d      	add	r5, pc
  2bf70a:	b003      	add	sp, #12
  2bf70c:	58eb      	ldr	r3, [r5, r3]
  2bf70e:	1c20      	adds	r0, r4, #0
  2bf710:	1c1a      	adds	r2, r3, #0
  2bf712:	3208      	adds	r2, #8
  2bf714:	3370      	adds	r3, #112
  2bf716:	6022      	str	r2, [r4, #0]
  2bf718:	60a3      	str	r3, [r4, #8]
  2bf71a:	324c      	adds	r2, #76
  2bf71c:	2300      	movs	r3, #0
  2bf71e:	6062      	str	r2, [r4, #4]
  2bf720:	63a3      	str	r3, [r4, #56]
  2bf722:	bd30      	pop	{r4, r5, pc}
  2bf724:	003b447c 	.word	0x003b447c
  2bf728:	00002708 	.word	0x00002708
