/* _ZN8ThrowBarC2EP7ASpriteiii
 * ThrowBar::ThrowBar(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64072
 * Address: 0x002bf72d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:ThrowBar
 * Source file candidate: ThrowBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64072
 * Status: analysis listing
 */

002bf72c <_ZN8ThrowBarC2EP7ASpriteiii>:
  2bf72c:	b530      	push	{r4, r5, lr}
  2bf72e:	b083      	sub	sp, #12
  2bf730:	1c04      	adds	r4, r0, #0
  2bf732:	9806      	ldr	r0, [sp, #24]
  2bf734:	4d09      	ldr	r5, [pc, #36]	(2bf75c <_ZN8ThrowBarC2EP7ASpriteiii+0x30>)
  2bf736:	9000      	str	r0, [sp, #0]
  2bf738:	1c20      	adds	r0, r4, #0
  2bf73a:	f7fa fd55 	bl	2ba1e8 <_ZN5GaugeC2EP7ASpriteiii>
  2bf73e:	4b08      	ldr	r3, [pc, #32]	(2bf760 <_ZN8ThrowBarC2EP7ASpriteiii+0x34>)
  2bf740:	447d      	add	r5, pc
  2bf742:	b003      	add	sp, #12
  2bf744:	58eb      	ldr	r3, [r5, r3]
  2bf746:	1c20      	adds	r0, r4, #0
  2bf748:	1c1a      	adds	r2, r3, #0
  2bf74a:	3208      	adds	r2, #8
  2bf74c:	3370      	adds	r3, #112
  2bf74e:	6022      	str	r2, [r4, #0]
  2bf750:	60a3      	str	r3, [r4, #8]
  2bf752:	324c      	adds	r2, #76
  2bf754:	2300      	movs	r3, #0
  2bf756:	6062      	str	r2, [r4, #4]
  2bf758:	63a3      	str	r3, [r4, #56]
  2bf75a:	bd30      	pop	{r4, r5, pc}
  2bf75c:	003b4444 	.word	0x003b4444
  2bf760:	00002708 	.word	0x00002708
