/* _ZN10HitWarningC1EP7ASpritei
 * HitWarning::HitWarning(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47190
 * Address: 0x002ba719  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: HitWarning.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47190
 * Status: analysis listing
 */

002ba718 <_ZN10HitWarningC1EP7ASpritei>:
  2ba718:	b570      	push	{r4, r5, r6, lr}
  2ba71a:	2301      	movs	r3, #1
  2ba71c:	4e0e      	ldr	r6, [pc, #56]	(2ba758 <_ZN10HitWarningC1EP7ASpritei+0x40>)
  2ba71e:	1c04      	adds	r4, r0, #0
  2ba720:	1c15      	adds	r5, r2, #0
  2ba722:	f000 f843 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2ba726:	4b0d      	ldr	r3, [pc, #52]	(2ba75c <_ZN10HitWarningC1EP7ASpritei+0x44>)
  2ba728:	447e      	add	r6, pc
  2ba72a:	66a5      	str	r5, [r4, #104]
  2ba72c:	58f3      	ldr	r3, [r6, r3]
  2ba72e:	1c20      	adds	r0, r4, #0
  2ba730:	1c1a      	adds	r2, r3, #0
  2ba732:	3370      	adds	r3, #112
  2ba734:	60a3      	str	r3, [r4, #8]
  2ba736:	2300      	movs	r3, #0
  2ba738:	3208      	adds	r2, #8
  2ba73a:	65a3      	str	r3, [r4, #88]
  2ba73c:	65e3      	str	r3, [r4, #92]
  2ba73e:	6623      	str	r3, [r4, #96]
  2ba740:	6663      	str	r3, [r4, #100]
  2ba742:	1c6b      	adds	r3, r5, #1
  2ba744:	6022      	str	r2, [r4, #0]
  2ba746:	66e3      	str	r3, [r4, #108]
  2ba748:	324c      	adds	r2, #76
  2ba74a:	1cab      	adds	r3, r5, #2
  2ba74c:	3503      	adds	r5, #3
  2ba74e:	6765      	str	r5, [r4, #116]
  2ba750:	6062      	str	r2, [r4, #4]
  2ba752:	6723      	str	r3, [r4, #112]
  2ba754:	bd70      	pop	{r4, r5, r6, pc}
  2ba756:	46c0      	nop			(mov r8, r8)
  2ba758:	003b945c 	.word	0x003b945c
  2ba75c:	00002298 	.word	0x00002298
