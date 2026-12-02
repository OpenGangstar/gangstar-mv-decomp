/* _ZNK14WeaponSelector10drawNumberEiRiii
 * WeaponSelector::drawNumber(int, int&, int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69063
 * Address: 0x002c0535  Size: 0xa8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:WeaponSelector
 * Source file candidate: WeaponSelector.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69063
 * Status: analysis listing
 */

002c0534 <_ZNK14WeaponSelector10drawNumberEiRiii>:
  2c0534:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c0536:	465f      	mov	r7, fp
  2c0538:	4656      	mov	r6, sl
  2c053a:	464d      	mov	r5, r9
  2c053c:	4644      	mov	r4, r8
  2c053e:	b4f0      	push	{r4, r5, r6, r7}
  2c0540:	4f24      	ldr	r7, [pc, #144]	(2c05d4 <_ZNK14WeaponSelector10drawNumberEiRiii+0xa0>)
  2c0542:	468c      	mov	ip, r1
  2c0544:	4924      	ldr	r1, [pc, #144]	(2c05d8 <_ZNK14WeaponSelector10drawNumberEiRiii+0xa4>)
  2c0546:	b087      	sub	sp, #28
  2c0548:	447f      	add	r7, pc
  2c054a:	ac04      	add	r4, sp, #16
  2c054c:	1c05      	adds	r5, r0, #0
  2c054e:	1c16      	adds	r6, r2, #0
  2c0550:	1879      	adds	r1, r7, r1
  2c0552:	1c20      	adds	r0, r4, #0
  2c0554:	4662      	mov	r2, ip
  2c0556:	9303      	str	r3, [sp, #12]
  2c0558:	f7be ecc2 	blx	27eee0 <_stack+0x1feee0>
  2c055c:	2300      	movs	r3, #0
  2c055e:	56e3      	ldrsb	r3, [r4, r3]
  2c0560:	2b00      	cmp	r3, #0
  2c0562:	d02a      	beq.n	2c05ba <_ZNK14WeaponSelector10drawNumberEiRiii+0x86>
  2c0564:	2700      	movs	r7, #0
  2c0566:	1c7b      	adds	r3, r7, #1
  2c0568:	2b04      	cmp	r3, #4
  2c056a:	dd2d      	ble.n	2c05c8 <_ZNK14WeaponSelector10drawNumberEiRiii+0x94>
  2c056c:	19e4      	adds	r4, r4, r7
  2c056e:	46a0      	mov	r8, r4
  2c0570:	4643      	mov	r3, r8
  2c0572:	2400      	movs	r4, #0
  2c0574:	571c      	ldrsb	r4, [r3, r4]
  2c0576:	6833      	ldr	r3, [r6, #0]
  2c0578:	3c06      	subs	r4, #6
  2c057a:	469b      	mov	fp, r3
  2c057c:	6aeb      	ldr	r3, [r5, #44]
  2c057e:	1c21      	adds	r1, r4, #0
  2c0580:	1c18      	adds	r0, r3, #0
  2c0582:	469a      	mov	sl, r3
  2c0584:	f0a3 f86e 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2c0588:	6840      	ldr	r0, [r0, #4]
  2c058a:	1c21      	adds	r1, r4, #0
  2c058c:	4681      	mov	r9, r0
  2c058e:	4650      	mov	r0, sl
  2c0590:	f0a3 f868 	bl	363664 <_ZNK7ASprite20GetFrameBoundingRectEi>
  2c0594:	6802      	ldr	r2, [r0, #0]
  2c0596:	464b      	mov	r3, r9
  2c0598:	1c21      	adds	r1, r4, #0
  2c059a:	1ad2      	subs	r2, r2, r3
  2c059c:	9b10      	ldr	r3, [sp, #64]
  2c059e:	445a      	add	r2, fp
  2c05a0:	1ad2      	subs	r2, r2, r3
  2c05a2:	6032      	str	r2, [r6, #0]
  2c05a4:	2300      	movs	r3, #0
  2c05a6:	9300      	str	r3, [sp, #0]
  2c05a8:	6ae8      	ldr	r0, [r5, #44]
  2c05aa:	9b03      	ldr	r3, [sp, #12]
  2c05ac:	f0a4 f90a 	bl	3647c4 <_ZNK7ASprite10PaintFrameEiiii>
  2c05b0:	2301      	movs	r3, #1
  2c05b2:	425b      	negs	r3, r3
  2c05b4:	4498      	add	r8, r3
  2c05b6:	3f01      	subs	r7, #1
  2c05b8:	d2da      	bcs.n	2c0570 <_ZNK14WeaponSelector10drawNumberEiRiii+0x3c>
  2c05ba:	b007      	add	sp, #28
  2c05bc:	bc3c      	pop	{r2, r3, r4, r5}
  2c05be:	4690      	mov	r8, r2
  2c05c0:	4699      	mov	r9, r3
  2c05c2:	46a2      	mov	sl, r4
  2c05c4:	46ab      	mov	fp, r5
  2c05c6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c05c8:	56e2      	ldrsb	r2, [r4, r3]
  2c05ca:	2a00      	cmp	r2, #0
  2c05cc:	d0ce      	beq.n	2c056c <_ZNK14WeaponSelector10drawNumberEiRiii+0x38>
  2c05ce:	1c1f      	adds	r7, r3, #0
  2c05d0:	e7c9      	b.n	2c0566 <_ZNK14WeaponSelector10drawNumberEiRiii+0x32>
  2c05d2:	46c0      	nop			(mov r8, r8)
  2c05d4:	003b363c 	.word	0x003b363c
  2c05d8:	fff43d6c 	.word	0xfff43d6c
