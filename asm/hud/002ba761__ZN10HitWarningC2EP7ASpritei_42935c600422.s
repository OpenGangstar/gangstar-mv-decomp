/* _ZN10HitWarningC2EP7ASpritei
 * HitWarning::HitWarning(ASprite*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53428
 * Address: 0x002ba761  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: HitWarning.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53428
 * Status: analysis listing
 */

002ba760 <_ZN10HitWarningC2EP7ASpritei>:
  2ba760:	b570      	push	{r4, r5, r6, lr}
  2ba762:	2301      	movs	r3, #1
  2ba764:	4e0e      	ldr	r6, [pc, #56]	(2ba7a0 <_ZN10HitWarningC2EP7ASpritei+0x40>)
  2ba766:	1c04      	adds	r4, r0, #0
  2ba768:	1c15      	adds	r5, r2, #0
  2ba76a:	f000 f81f 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2ba76e:	4b0d      	ldr	r3, [pc, #52]	(2ba7a4 <_ZN10HitWarningC2EP7ASpritei+0x44>)
  2ba770:	447e      	add	r6, pc
  2ba772:	66a5      	str	r5, [r4, #104]
  2ba774:	58f3      	ldr	r3, [r6, r3]
  2ba776:	1c20      	adds	r0, r4, #0
  2ba778:	1c1a      	adds	r2, r3, #0
  2ba77a:	3370      	adds	r3, #112
  2ba77c:	60a3      	str	r3, [r4, #8]
  2ba77e:	2300      	movs	r3, #0
  2ba780:	3208      	adds	r2, #8
  2ba782:	65a3      	str	r3, [r4, #88]
  2ba784:	65e3      	str	r3, [r4, #92]
  2ba786:	6623      	str	r3, [r4, #96]
  2ba788:	6663      	str	r3, [r4, #100]
  2ba78a:	1c6b      	adds	r3, r5, #1
  2ba78c:	6022      	str	r2, [r4, #0]
  2ba78e:	66e3      	str	r3, [r4, #108]
  2ba790:	324c      	adds	r2, #76
  2ba792:	1cab      	adds	r3, r5, #2
  2ba794:	3503      	adds	r5, #3
  2ba796:	6765      	str	r5, [r4, #116]
  2ba798:	6062      	str	r2, [r4, #4]
  2ba79a:	6723      	str	r3, [r4, #112]
  2ba79c:	bd70      	pop	{r4, r5, r6, pc}
  2ba79e:	46c0      	nop			(mov r8, r8)
  2ba7a0:	003b9414 	.word	0x003b9414
  2ba7a4:	00002298 	.word	0x00002298
