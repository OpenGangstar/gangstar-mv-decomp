/* _ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii
 * RenderFX::TraceHierarchy(gameswf::character*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68791
 * Address: 0x003b15ad  Size: 0x1d4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68791
 * Status: analysis listing
 */

003b15ac <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii>:
  3b15ac:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b15ae:	465f      	mov	r7, fp
  3b15b0:	4656      	mov	r6, sl
  3b15b2:	464d      	mov	r5, r9
  3b15b4:	4644      	mov	r4, r8
  3b15b6:	b4f0      	push	{r4, r5, r6, r7}
  3b15b8:	b0c7      	sub	sp, #284
  3b15ba:	4f67      	ldr	r7, [pc, #412]	(3b1758 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1ac>)
  3b15bc:	9003      	str	r0, [sp, #12]
  3b15be:	4867      	ldr	r0, [pc, #412]	(3b175c <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1b0>)
  3b15c0:	447f      	add	r7, pc
  3b15c2:	4698      	mov	r8, r3
  3b15c4:	583b      	ldr	r3, [r7, r0]
  3b15c6:	1c0e      	adds	r6, r1, #0
  3b15c8:	4693      	mov	fp, r2
  3b15ca:	681b      	ldr	r3, [r3, #0]
  3b15cc:	4681      	mov	r9, r0
  3b15ce:	9345      	str	r3, [sp, #276]
  3b15d0:	2900      	cmp	r1, #0
  3b15d2:	d061      	beq.n	3b1698 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0xec>
  3b15d4:	4643      	mov	r3, r8
  3b15d6:	2b00      	cmp	r3, #0
  3b15d8:	d059      	beq.n	3b168e <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0xe2>
  3b15da:	4658      	mov	r0, fp
  3b15dc:	07c0      	lsls	r0, r0, #31
  3b15de:	d51a      	bpl.n	3b1616 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x6a>
  3b15e0:	23ab      	movs	r3, #171
  3b15e2:	5cf3      	ldrb	r3, [r6, r3]
  3b15e4:	2b00      	cmp	r3, #0
  3b15e6:	d10d      	bne.n	3b1604 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x58>
  3b15e8:	4648      	mov	r0, r9
  3b15ea:	583b      	ldr	r3, [r7, r0]
  3b15ec:	9a45      	ldr	r2, [sp, #276]
  3b15ee:	681b      	ldr	r3, [r3, #0]
  3b15f0:	429a      	cmp	r2, r3
  3b15f2:	d000      	beq.n	3b15f6 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x4a>
  3b15f4:	e0ae      	b.n	3b1754 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1a8>
  3b15f6:	b047      	add	sp, #284
  3b15f8:	bc3c      	pop	{r2, r3, r4, r5}
  3b15fa:	4690      	mov	r8, r2
  3b15fc:	4699      	mov	r9, r3
  3b15fe:	46a2      	mov	sl, r4
  3b1600:	46ab      	mov	fp, r5
  3b1602:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b1604:	1c30      	adds	r0, r6, #0
  3b1606:	f7c7 f8af 	bl	378768 <_ZN7gameswf9character16get_world_cxformEv>
  3b160a:	2100      	movs	r1, #0
  3b160c:	6980      	ldr	r0, [r0, #24]
  3b160e:	f6cc efb8 	blx	27e580 <_stack+0x1fe580>
  3b1612:	2800      	cmp	r0, #0
  3b1614:	d1e8      	bne.n	3b15e8 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x3c>
  3b1616:	465a      	mov	r2, fp
  3b1618:	0712      	lsls	r2, r2, #28
  3b161a:	d433      	bmi.n	3b1684 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0xd8>
  3b161c:	ad05      	add	r5, sp, #20
  3b161e:	2280      	movs	r2, #128
  3b1620:	0052      	lsls	r2, r2, #1
  3b1622:	1c28      	adds	r0, r5, #0
  3b1624:	2100      	movs	r1, #0
  3b1626:	f6cd e998 	blx	27e958 <_stack+0x1fe958>
  3b162a:	4642      	mov	r2, r8
  3b162c:	2a00      	cmp	r2, #0
  3b162e:	dd0e      	ble.n	3b164e <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0xa2>
  3b1630:	4b4b      	ldr	r3, [pc, #300]	(3b1760 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1b4>)
  3b1632:	2400      	movs	r4, #0
  3b1634:	19db      	adds	r3, r3, r7
  3b1636:	469a      	mov	sl, r3
  3b1638:	1c28      	adds	r0, r5, #0
  3b163a:	f6cc ef2a 	blx	27e490 <_stack+0x1fe490>
  3b163e:	3401      	adds	r4, #1
  3b1640:	1828      	adds	r0, r5, r0
  3b1642:	4651      	mov	r1, sl
  3b1644:	2204      	movs	r2, #4
  3b1646:	f6cd eb32 	blx	27ecac <_stack+0x1fecac>
  3b164a:	45a0      	cmp	r8, r4
  3b164c:	dcf4      	bgt.n	3b1638 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x8c>
  3b164e:	6833      	ldr	r3, [r6, #0]
  3b1650:	1c30      	adds	r0, r6, #0
  3b1652:	2120      	movs	r1, #32
  3b1654:	689b      	ldr	r3, [r3, #8]
  3b1656:	4798      	blx	r3
  3b1658:	2800      	cmp	r0, #0
  3b165a:	d021      	beq.n	3b16a0 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0xf4>
  3b165c:	2344      	movs	r3, #68
  3b165e:	56f3      	ldrsb	r3, [r6, r3]
  3b1660:	1c32      	adds	r2, r6, #0
  3b1662:	3245      	adds	r2, #69
  3b1664:	3301      	adds	r3, #1
  3b1666:	d05b      	beq.n	3b1720 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x174>
  3b1668:	23a4      	movs	r3, #164
  3b166a:	005b      	lsls	r3, r3, #1
  3b166c:	56f1      	ldrsb	r1, [r6, r3]
  3b166e:	483d      	ldr	r0, [pc, #244]	(3b1764 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1b8>)
  3b1670:	1833      	adds	r3, r6, r0
  3b1672:	3101      	adds	r1, #1
  3b1674:	d056      	beq.n	3b1724 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x178>
  3b1676:	483c      	ldr	r0, [pc, #240]	(3b1768 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1bc>)
  3b1678:	1c29      	adds	r1, r5, #0
  3b167a:	9600      	str	r6, [sp, #0]
  3b167c:	1838      	adds	r0, r7, r0
  3b167e:	f7ce f9d1 	bl	37fa24 <_ZN7gameswf7log_msgEPKcz>
  3b1682:	e7b1      	b.n	3b15e8 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x3c>
  3b1684:	23ad      	movs	r3, #173
  3b1686:	5cf3      	ldrb	r3, [r6, r3]
  3b1688:	2b00      	cmp	r3, #0
  3b168a:	d1c7      	bne.n	3b161c <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x70>
  3b168c:	e7ac      	b.n	3b15e8 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x3c>
  3b168e:	4837      	ldr	r0, [pc, #220]	(3b176c <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1c0>)
  3b1690:	1838      	adds	r0, r7, r0
  3b1692:	f7ce f9c7 	bl	37fa24 <_ZN7gameswf7log_msgEPKcz>
  3b1696:	e7a0      	b.n	3b15da <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x2e>
  3b1698:	9a03      	ldr	r2, [sp, #12]
  3b169a:	6bd3      	ldr	r3, [r2, #60]
  3b169c:	691e      	ldr	r6, [r3, #16]
  3b169e:	e799      	b.n	3b15d4 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x28>
  3b16a0:	6833      	ldr	r3, [r6, #0]
  3b16a2:	1c30      	adds	r0, r6, #0
  3b16a4:	2102      	movs	r1, #2
  3b16a6:	689b      	ldr	r3, [r3, #8]
  3b16a8:	4798      	blx	r3
  3b16aa:	2800      	cmp	r0, #0
  3b16ac:	d03e      	beq.n	3b172c <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x180>
  3b16ae:	2344      	movs	r3, #68
  3b16b0:	56f3      	ldrsb	r3, [r6, r3]
  3b16b2:	1c34      	adds	r4, r6, #0
  3b16b4:	3445      	adds	r4, #69
  3b16b6:	3301      	adds	r3, #1
  3b16b8:	d048      	beq.n	3b174c <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1a0>
  3b16ba:	6832      	ldr	r2, [r6, #0]
  3b16bc:	239c      	movs	r3, #156
  3b16be:	005b      	lsls	r3, r3, #1
  3b16c0:	58d3      	ldr	r3, [r2, r3]
  3b16c2:	1c30      	adds	r0, r6, #0
  3b16c4:	4798      	blx	r3
  3b16c6:	6832      	ldr	r2, [r6, #0]
  3b16c8:	2398      	movs	r3, #152
  3b16ca:	4682      	mov	sl, r0
  3b16cc:	58d3      	ldr	r3, [r2, r3]
  3b16ce:	1c30      	adds	r0, r6, #0
  3b16d0:	4798      	blx	r3
  3b16d2:	2800      	cmp	r0, #0
  3b16d4:	d037      	beq.n	3b1746 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x19a>
  3b16d6:	4b26      	ldr	r3, [pc, #152]	(3b1770 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1c4>)
  3b16d8:	18fb      	adds	r3, r7, r3
  3b16da:	4826      	ldr	r0, [pc, #152]	(3b1774 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1c8>)
  3b16dc:	9300      	str	r3, [sp, #0]
  3b16de:	1c29      	adds	r1, r5, #0
  3b16e0:	4653      	mov	r3, sl
  3b16e2:	1838      	adds	r0, r7, r0
  3b16e4:	1c22      	adds	r2, r4, #0
  3b16e6:	9601      	str	r6, [sp, #4]
  3b16e8:	f7ce f99c 	bl	37fa24 <_ZN7gameswf7log_msgEPKcz>
  3b16ec:	23bc      	movs	r3, #188
  3b16ee:	58f3      	ldr	r3, [r6, r3]
  3b16f0:	2b00      	cmp	r3, #0
  3b16f2:	dc00      	bgt.n	3b16f6 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x14a>
  3b16f4:	e778      	b.n	3b15e8 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x3c>
  3b16f6:	2201      	movs	r2, #1
  3b16f8:	4692      	mov	sl, r2
  3b16fa:	23bc      	movs	r3, #188
  3b16fc:	44c2      	add	sl, r8
  3b16fe:	2400      	movs	r4, #0
  3b1700:	25b8      	movs	r5, #184
  3b1702:	4698      	mov	r8, r3
  3b1704:	5973      	ldr	r3, [r6, r5]
  3b1706:	00a2      	lsls	r2, r4, #2
  3b1708:	9803      	ldr	r0, [sp, #12]
  3b170a:	58d1      	ldr	r1, [r2, r3]
  3b170c:	4653      	mov	r3, sl
  3b170e:	465a      	mov	r2, fp
  3b1710:	f7ff ff4c 	bl	3b15ac <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii>
  3b1714:	4640      	mov	r0, r8
  3b1716:	5833      	ldr	r3, [r6, r0]
  3b1718:	3401      	adds	r4, #1
  3b171a:	429c      	cmp	r4, r3
  3b171c:	dbf2      	blt.n	3b1704 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x158>
  3b171e:	e763      	b.n	3b15e8 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x3c>
  3b1720:	6d32      	ldr	r2, [r6, #80]
  3b1722:	e7a1      	b.n	3b1668 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0xbc>
  3b1724:	23aa      	movs	r3, #170
  3b1726:	005b      	lsls	r3, r3, #1
  3b1728:	58f3      	ldr	r3, [r6, r3]
  3b172a:	e7a4      	b.n	3b1676 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0xca>
  3b172c:	2344      	movs	r3, #68
  3b172e:	56f3      	ldrsb	r3, [r6, r3]
  3b1730:	1c32      	adds	r2, r6, #0
  3b1732:	3245      	adds	r2, #69
  3b1734:	3301      	adds	r3, #1
  3b1736:	d00b      	beq.n	3b1750 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1a4>
  3b1738:	480f      	ldr	r0, [pc, #60]	(3b1778 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1cc>)
  3b173a:	1c29      	adds	r1, r5, #0
  3b173c:	1c33      	adds	r3, r6, #0
  3b173e:	1838      	adds	r0, r7, r0
  3b1740:	f7ce f970 	bl	37fa24 <_ZN7gameswf7log_msgEPKcz>
  3b1744:	e750      	b.n	3b15e8 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x3c>
  3b1746:	4b0d      	ldr	r3, [pc, #52]	(3b177c <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x1d0>)
  3b1748:	18fb      	adds	r3, r7, r3
  3b174a:	e7c6      	b.n	3b16da <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x12e>
  3b174c:	6d34      	ldr	r4, [r6, #80]
  3b174e:	e7b4      	b.n	3b16ba <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x10e>
  3b1750:	6d32      	ldr	r2, [r6, #80]
  3b1752:	e7f1      	b.n	3b1738 <_ZN8RenderFX14TraceHierarchyEPN7gameswf9characterEii+0x18c>
  3b1754:	f6cd e87c 	blx	27e850 <_stack+0x1fe850>
  3b1758:	002c25c4 	.word	0x002c25c4
  3b175c:	00002ec8 	.word	0x00002ec8
  3b1760:	fff544a8 	.word	0xfff544a8
  3b1764:	00000149 	.word	0x00000149
  3b1768:	fff544ac 	.word	0xfff544ac
  3b176c:	fff5449c 	.word	0xfff5449c
  3b1770:	fff544cc 	.word	0xfff544cc
  3b1774:	fff544dc 	.word	0xfff544dc
  3b1778:	fff544fc 	.word	0xfff544fc
  3b177c:	fff544d4 	.word	0xfff544d4
