/* _ZN10HitWarning6updateEd
 * HitWarning::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71213
 * Address: 0x002ba469  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HitWarning
 * Source file candidate: HitWarning.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71213
 * Status: analysis listing
 */

002ba468 <_ZN10HitWarning6updateEd>:
  2ba468:	b510      	push	{r4, lr}
  2ba46a:	1c04      	adds	r4, r0, #0
  2ba46c:	1c19      	adds	r1, r3, #0
  2ba46e:	1c10      	adds	r0, r2, #0
  2ba470:	4b0e      	ldr	r3, [pc, #56]	(2ba4ac <_ZN10HitWarning6updateEd+0x44>)
  2ba472:	4a0d      	ldr	r2, [pc, #52]	(2ba4a8 <_ZN10HitWarning6updateEd+0x40>)
  2ba474:	f7c4 ed1c 	blx	27eeb0 <_stack+0x1feeb0>
  2ba478:	f7c4 ece4 	blx	27ee44 <_stack+0x1fee44>
  2ba47c:	6da3      	ldr	r3, [r4, #88]
  2ba47e:	2b00      	cmp	r3, #0
  2ba480:	dd01      	ble.n	2ba486 <_ZN10HitWarning6updateEd+0x1e>
  2ba482:	1a1b      	subs	r3, r3, r0
  2ba484:	65a3      	str	r3, [r4, #88]
  2ba486:	6de3      	ldr	r3, [r4, #92]
  2ba488:	2b00      	cmp	r3, #0
  2ba48a:	dd01      	ble.n	2ba490 <_ZN10HitWarning6updateEd+0x28>
  2ba48c:	1a1b      	subs	r3, r3, r0
  2ba48e:	65e3      	str	r3, [r4, #92]
  2ba490:	6e23      	ldr	r3, [r4, #96]
  2ba492:	2b00      	cmp	r3, #0
  2ba494:	dd01      	ble.n	2ba49a <_ZN10HitWarning6updateEd+0x32>
  2ba496:	1a1b      	subs	r3, r3, r0
  2ba498:	6623      	str	r3, [r4, #96]
  2ba49a:	6e63      	ldr	r3, [r4, #100]
  2ba49c:	2b00      	cmp	r3, #0
  2ba49e:	dd01      	ble.n	2ba4a4 <_ZN10HitWarning6updateEd+0x3c>
  2ba4a0:	1a18      	subs	r0, r3, r0
  2ba4a2:	6660      	str	r0, [r4, #100]
  2ba4a4:	bd10      	pop	{r4, pc}
  2ba4a6:	46c0      	nop			(mov r8, r8)
  2ba4a8:	80000000 	.word	0x80000000
  2ba4ac:	3fe051eb 	.word	0x3fe051eb
