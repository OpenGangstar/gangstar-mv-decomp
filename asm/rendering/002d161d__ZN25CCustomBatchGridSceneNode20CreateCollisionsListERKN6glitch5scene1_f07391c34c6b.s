/* _ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE
 * CCustomBatchGridSceneNode::CreateCollisionsList(glitch::scene::SCompileInfo const&, glitch::scene::CBatchMesh::SSegment*, SSegmentExt*, glitch::core::CMatrix4<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54725
 * Address: 0x002d161d  Size: 0x12e8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54725
 * Status: analysis listing
 */

002d161c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE>:
  2d161c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d161e:	465f      	mov	r7, fp
  2d1620:	4656      	mov	r6, sl
  2d1622:	464d      	mov	r5, r9
  2d1624:	4644      	mov	r4, r8
  2d1626:	b4f0      	push	{r4, r5, r6, r7}
  2d1628:	4c25      	ldr	r4, [pc, #148]	(2d16c0 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa4>)
  2d162a:	b0df      	sub	sp, #380
  2d162c:	9222      	str	r2, [sp, #136]
  2d162e:	447c      	add	r4, pc
  2d1630:	941b      	str	r4, [sp, #108]
  2d1632:	1c04      	adds	r4, r0, #0
  2d1634:	6840      	ldr	r0, [r0, #4]
  2d1636:	1c0d      	adds	r5, r1, #0
  2d1638:	2101      	movs	r1, #1
  2d163a:	901c      	str	r0, [sp, #112]
  2d163c:	6800      	ldr	r0, [r0, #0]
  2d163e:	1c1e      	adds	r6, r3, #0
  2d1640:	f159 ffc0 	bl	42b5c4 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  2d1644:	991c      	ldr	r1, [sp, #112]
  2d1646:	684b      	ldr	r3, [r1, #4]
  2d1648:	2101      	movs	r1, #1
  2d164a:	18c3      	adds	r3, r0, r3
  2d164c:	9313      	str	r3, [sp, #76]
  2d164e:	6822      	ldr	r2, [r4, #0]
  2d1650:	921d      	str	r2, [sp, #116]
  2d1652:	9b1d      	ldr	r3, [sp, #116]
  2d1654:	3214      	adds	r2, #20
  2d1656:	921a      	str	r2, [sp, #104]
  2d1658:	6958      	ldr	r0, [r3, #20]
  2d165a:	f159 ffb3 	bl	42b5c4 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  2d165e:	991a      	ldr	r1, [sp, #104]
  2d1660:	684b      	ldr	r3, [r1, #4]
  2d1662:	2103      	movs	r1, #3
  2d1664:	18c3      	adds	r3, r0, r3
  2d1666:	930e      	str	r3, [sp, #56]
  2d1668:	6863      	ldr	r3, [r4, #4]
  2d166a:	68db      	ldr	r3, [r3, #12]
  2d166c:	932a      	str	r3, [sp, #168]
  2d166e:	6968      	ldr	r0, [r5, #20]
  2d1670:	f7ad ecf6 	blx	27f060 <_stack+0x1ff060>
  2d1674:	2103      	movs	r1, #3
  2d1676:	1c04      	adds	r4, r0, #0
  2d1678:	6928      	ldr	r0, [r5, #16]
  2d167a:	f7ad ecf2 	blx	27f060 <_stack+0x1ff060>
  2d167e:	466a      	mov	r2, sp
  2d1680:	3249      	adds	r2, #73
  2d1682:	32ff      	adds	r2, #255
  2d1684:	2300      	movs	r3, #0
  2d1686:	1a20      	subs	r0, r4, r0
  2d1688:	9014      	str	r0, [sp, #80]
  2d168a:	920f      	str	r2, [sp, #60]
  2d168c:	9352      	str	r3, [sp, #328]
  2d168e:	6053      	str	r3, [r2, #4]
  2d1690:	6093      	str	r3, [r2, #8]
  2d1692:	2800      	cmp	r0, #0
  2d1694:	dc00      	bgt.n	2d1698 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x7c>
  2d1696:	e1ea      	b.n	2d1a6e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x452>
  2d1698:	9c22      	ldr	r4, [sp, #136]
  2d169a:	2500      	movs	r5, #0
  2d169c:	2300      	movs	r3, #0
  2d169e:	3408      	adds	r4, #8
  2d16a0:	942c      	str	r4, [sp, #176]
  2d16a2:	9309      	str	r3, [sp, #36]
  2d16a4:	9516      	str	r5, [sp, #88]
  2d16a6:	952b      	str	r5, [sp, #172]
  2d16a8:	2400      	movs	r4, #0
  2d16aa:	9916      	ldr	r1, [sp, #88]
  2d16ac:	1b49      	subs	r1, r1, r5
  2d16ae:	108f      	asrs	r7, r1, #2
  2d16b0:	910d      	str	r1, [sp, #52]
  2d16b2:	2f00      	cmp	r7, #0
  2d16b4:	d00e      	beq.n	2d16d4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb8>
  2d16b6:	682a      	ldr	r2, [r5, #0]
  2d16b8:	2300      	movs	r3, #0
  2d16ba:	4294      	cmp	r4, r2
  2d16bc:	d107      	bne.n	2d16ce <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb2>
  2d16be:	e234      	b.n	2d1b2a <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x50e>
  2d16c0:	003a2556 	.word	0x003a2556
  2d16c4:	009a      	lsls	r2, r3, #2
  2d16c6:	5952      	ldr	r2, [r2, r5]
  2d16c8:	4294      	cmp	r4, r2
  2d16ca:	d100      	bne.n	2d16ce <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb2>
  2d16cc:	e1f4      	b.n	2d1ab8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x49c>
  2d16ce:	3301      	adds	r3, #1
  2d16d0:	42bb      	cmp	r3, r7
  2d16d2:	d3f7      	bcc.n	2d16c4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa8>
  2d16d4:	9a09      	ldr	r2, [sp, #36]
  2d16d6:	9913      	ldr	r1, [sp, #76]
  2d16d8:	9813      	ldr	r0, [sp, #76]
  2d16da:	5a89      	ldrh	r1, [r1, r2]
  2d16dc:	1883      	adds	r3, r0, r2
  2d16de:	9a1a      	ldr	r2, [sp, #104]
  2d16e0:	9119      	str	r1, [sp, #100]
  2d16e2:	8859      	ldrh	r1, [r3, #2]
  2d16e4:	9819      	ldr	r0, [sp, #100]
  2d16e6:	9118      	str	r1, [sp, #96]
  2d16e8:	889b      	ldrh	r3, [r3, #4]
  2d16ea:	990e      	ldr	r1, [sp, #56]
  2d16ec:	9315      	str	r3, [sp, #84]
  2d16ee:	89d2      	ldrh	r2, [r2, #14]
  2d16f0:	4693      	mov	fp, r2
  2d16f2:	465b      	mov	r3, fp
  2d16f4:	4343      	muls	r3, r0
  2d16f6:	18cb      	adds	r3, r1, r3
  2d16f8:	681a      	ldr	r2, [r3, #0]
  2d16fa:	6858      	ldr	r0, [r3, #4]
  2d16fc:	689b      	ldr	r3, [r3, #8]
  2d16fe:	6831      	ldr	r1, [r6, #0]
  2d1700:	4682      	mov	sl, r0
  2d1702:	1c10      	adds	r0, r2, #0
  2d1704:	4699      	mov	r9, r3
  2d1706:	4690      	mov	r8, r2
  2d1708:	f7ad ed40 	blx	27f18c <_stack+0x1ff18c>
  2d170c:	9002      	str	r0, [sp, #8]
  2d170e:	6931      	ldr	r1, [r6, #16]
  2d1710:	4650      	mov	r0, sl
  2d1712:	f7ad ed3c 	blx	27f18c <_stack+0x1ff18c>
  2d1716:	1c01      	adds	r1, r0, #0
  2d1718:	9802      	ldr	r0, [sp, #8]
  2d171a:	f7ad ec60 	blx	27efdc <_stack+0x1fefdc>
  2d171e:	9002      	str	r0, [sp, #8]
  2d1720:	6a31      	ldr	r1, [r6, #32]
  2d1722:	4648      	mov	r0, r9
  2d1724:	f7ad ed32 	blx	27f18c <_stack+0x1ff18c>
  2d1728:	1c01      	adds	r1, r0, #0
  2d172a:	9802      	ldr	r0, [sp, #8]
  2d172c:	f7ad ec56 	blx	27efdc <_stack+0x1fefdc>
  2d1730:	6b31      	ldr	r1, [r6, #48]
  2d1732:	f7ad ec54 	blx	27efdc <_stack+0x1fefdc>
  2d1736:	9010      	str	r0, [sp, #64]
  2d1738:	6871      	ldr	r1, [r6, #4]
  2d173a:	4640      	mov	r0, r8
  2d173c:	f7ad ed26 	blx	27f18c <_stack+0x1ff18c>
  2d1740:	9003      	str	r0, [sp, #12]
  2d1742:	6971      	ldr	r1, [r6, #20]
  2d1744:	4650      	mov	r0, sl
  2d1746:	f7ad ed22 	blx	27f18c <_stack+0x1ff18c>
  2d174a:	1c01      	adds	r1, r0, #0
  2d174c:	9803      	ldr	r0, [sp, #12]
  2d174e:	f7ad ec46 	blx	27efdc <_stack+0x1fefdc>
  2d1752:	9003      	str	r0, [sp, #12]
  2d1754:	6a71      	ldr	r1, [r6, #36]
  2d1756:	4648      	mov	r0, r9
  2d1758:	f7ad ed18 	blx	27f18c <_stack+0x1ff18c>
  2d175c:	1c01      	adds	r1, r0, #0
  2d175e:	9803      	ldr	r0, [sp, #12]
  2d1760:	f7ad ec3c 	blx	27efdc <_stack+0x1fefdc>
  2d1764:	6b71      	ldr	r1, [r6, #52]
  2d1766:	f7ad ec3a 	blx	27efdc <_stack+0x1fefdc>
  2d176a:	9011      	str	r0, [sp, #68]
  2d176c:	68b1      	ldr	r1, [r6, #8]
  2d176e:	4640      	mov	r0, r8
  2d1770:	f7ad ed0c 	blx	27f18c <_stack+0x1ff18c>
  2d1774:	69b1      	ldr	r1, [r6, #24]
  2d1776:	4680      	mov	r8, r0
  2d1778:	4650      	mov	r0, sl
  2d177a:	f7ad ed08 	blx	27f18c <_stack+0x1ff18c>
  2d177e:	1c01      	adds	r1, r0, #0
  2d1780:	4640      	mov	r0, r8
  2d1782:	f7ad ec2c 	blx	27efdc <_stack+0x1fefdc>
  2d1786:	6ab1      	ldr	r1, [r6, #40]
  2d1788:	4680      	mov	r8, r0
  2d178a:	4648      	mov	r0, r9
  2d178c:	f7ad ecfe 	blx	27f18c <_stack+0x1ff18c>
  2d1790:	1c01      	adds	r1, r0, #0
  2d1792:	4640      	mov	r0, r8
  2d1794:	f7ad ec22 	blx	27efdc <_stack+0x1fefdc>
  2d1798:	6bb1      	ldr	r1, [r6, #56]
  2d179a:	f7ad ec20 	blx	27efdc <_stack+0x1fefdc>
  2d179e:	9918      	ldr	r1, [sp, #96]
  2d17a0:	9a0e      	ldr	r2, [sp, #56]
  2d17a2:	9012      	str	r0, [sp, #72]
  2d17a4:	465b      	mov	r3, fp
  2d17a6:	434b      	muls	r3, r1
  2d17a8:	18d3      	adds	r3, r2, r3
  2d17aa:	6818      	ldr	r0, [r3, #0]
  2d17ac:	6859      	ldr	r1, [r3, #4]
  2d17ae:	689b      	ldr	r3, [r3, #8]
  2d17b0:	4680      	mov	r8, r0
  2d17b2:	468a      	mov	sl, r1
  2d17b4:	6830      	ldr	r0, [r6, #0]
  2d17b6:	4641      	mov	r1, r8
  2d17b8:	4699      	mov	r9, r3
  2d17ba:	f7ad ece8 	blx	27f18c <_stack+0x1ff18c>
  2d17be:	9008      	str	r0, [sp, #32]
  2d17c0:	6930      	ldr	r0, [r6, #16]
  2d17c2:	4651      	mov	r1, sl
  2d17c4:	f7ad ece2 	blx	27f18c <_stack+0x1ff18c>
  2d17c8:	1c01      	adds	r1, r0, #0
  2d17ca:	9808      	ldr	r0, [sp, #32]
  2d17cc:	f7ad ec06 	blx	27efdc <_stack+0x1fefdc>
  2d17d0:	9008      	str	r0, [sp, #32]
  2d17d2:	6a30      	ldr	r0, [r6, #32]
  2d17d4:	4649      	mov	r1, r9
  2d17d6:	f7ad ecda 	blx	27f18c <_stack+0x1ff18c>
  2d17da:	1c01      	adds	r1, r0, #0
  2d17dc:	9808      	ldr	r0, [sp, #32]
  2d17de:	f7ad ebfe 	blx	27efdc <_stack+0x1fefdc>
  2d17e2:	1c01      	adds	r1, r0, #0
  2d17e4:	6b30      	ldr	r0, [r6, #48]
  2d17e6:	f7ad ebfa 	blx	27efdc <_stack+0x1fefdc>
  2d17ea:	9008      	str	r0, [sp, #32]
  2d17ec:	6870      	ldr	r0, [r6, #4]
  2d17ee:	4641      	mov	r1, r8
  2d17f0:	f7ad eccc 	blx	27f18c <_stack+0x1ff18c>
  2d17f4:	900a      	str	r0, [sp, #40]
  2d17f6:	4651      	mov	r1, sl
  2d17f8:	6970      	ldr	r0, [r6, #20]
  2d17fa:	f7ad ecc8 	blx	27f18c <_stack+0x1ff18c>
  2d17fe:	1c01      	adds	r1, r0, #0
  2d1800:	980a      	ldr	r0, [sp, #40]
  2d1802:	f7ad ebec 	blx	27efdc <_stack+0x1fefdc>
  2d1806:	4649      	mov	r1, r9
  2d1808:	900a      	str	r0, [sp, #40]
  2d180a:	6a70      	ldr	r0, [r6, #36]
  2d180c:	f7ad ecbe 	blx	27f18c <_stack+0x1ff18c>
  2d1810:	1c01      	adds	r1, r0, #0
  2d1812:	980a      	ldr	r0, [sp, #40]
  2d1814:	f7ad ebe2 	blx	27efdc <_stack+0x1fefdc>
  2d1818:	1c01      	adds	r1, r0, #0
  2d181a:	6b70      	ldr	r0, [r6, #52]
  2d181c:	f7ad ebde 	blx	27efdc <_stack+0x1fefdc>
  2d1820:	900a      	str	r0, [sp, #40]
  2d1822:	68b0      	ldr	r0, [r6, #8]
  2d1824:	4641      	mov	r1, r8
  2d1826:	f7ad ecb2 	blx	27f18c <_stack+0x1ff18c>
  2d182a:	4651      	mov	r1, sl
  2d182c:	4680      	mov	r8, r0
  2d182e:	69b0      	ldr	r0, [r6, #24]
  2d1830:	f7ad ecac 	blx	27f18c <_stack+0x1ff18c>
  2d1834:	1c01      	adds	r1, r0, #0
  2d1836:	4640      	mov	r0, r8
  2d1838:	f7ad ebd0 	blx	27efdc <_stack+0x1fefdc>
  2d183c:	4649      	mov	r1, r9
  2d183e:	4680      	mov	r8, r0
  2d1840:	6ab0      	ldr	r0, [r6, #40]
  2d1842:	f7ad eca4 	blx	27f18c <_stack+0x1ff18c>
  2d1846:	1c01      	adds	r1, r0, #0
  2d1848:	4640      	mov	r0, r8
  2d184a:	f7ad ebc8 	blx	27efdc <_stack+0x1fefdc>
  2d184e:	1c01      	adds	r1, r0, #0
  2d1850:	6bb0      	ldr	r0, [r6, #56]
  2d1852:	f7ad ebc4 	blx	27efdc <_stack+0x1fefdc>
  2d1856:	9a15      	ldr	r2, [sp, #84]
  2d1858:	9017      	str	r0, [sp, #92]
  2d185a:	980e      	ldr	r0, [sp, #56]
  2d185c:	465b      	mov	r3, fp
  2d185e:	4353      	muls	r3, r2
  2d1860:	18c3      	adds	r3, r0, r3
  2d1862:	685a      	ldr	r2, [r3, #4]
  2d1864:	6819      	ldr	r1, [r3, #0]
  2d1866:	689b      	ldr	r3, [r3, #8]
  2d1868:	6830      	ldr	r0, [r6, #0]
  2d186a:	4692      	mov	sl, r2
  2d186c:	4699      	mov	r9, r3
  2d186e:	4688      	mov	r8, r1
  2d1870:	f7ad ec8c 	blx	27f18c <_stack+0x1ff18c>
  2d1874:	4651      	mov	r1, sl
  2d1876:	4683      	mov	fp, r0
  2d1878:	6930      	ldr	r0, [r6, #16]
  2d187a:	f7ad ec88 	blx	27f18c <_stack+0x1ff18c>
  2d187e:	1c01      	adds	r1, r0, #0
  2d1880:	4658      	mov	r0, fp
  2d1882:	f7ad ebac 	blx	27efdc <_stack+0x1fefdc>
  2d1886:	4649      	mov	r1, r9
  2d1888:	4683      	mov	fp, r0
  2d188a:	6a30      	ldr	r0, [r6, #32]
  2d188c:	f7ad ec7e 	blx	27f18c <_stack+0x1ff18c>
  2d1890:	1c01      	adds	r1, r0, #0
  2d1892:	4658      	mov	r0, fp
  2d1894:	f7ad eba2 	blx	27efdc <_stack+0x1fefdc>
  2d1898:	1c01      	adds	r1, r0, #0
  2d189a:	6b30      	ldr	r0, [r6, #48]
  2d189c:	f7ad eb9e 	blx	27efdc <_stack+0x1fefdc>
  2d18a0:	9006      	str	r0, [sp, #24]
  2d18a2:	4641      	mov	r1, r8
  2d18a4:	6870      	ldr	r0, [r6, #4]
  2d18a6:	f7ad ec72 	blx	27f18c <_stack+0x1ff18c>
  2d18aa:	4651      	mov	r1, sl
  2d18ac:	4683      	mov	fp, r0
  2d18ae:	6970      	ldr	r0, [r6, #20]
  2d18b0:	f7ad ec6c 	blx	27f18c <_stack+0x1ff18c>
  2d18b4:	1c01      	adds	r1, r0, #0
  2d18b6:	4658      	mov	r0, fp
  2d18b8:	f7ad eb90 	blx	27efdc <_stack+0x1fefdc>
  2d18bc:	4649      	mov	r1, r9
  2d18be:	4683      	mov	fp, r0
  2d18c0:	6a70      	ldr	r0, [r6, #36]
  2d18c2:	f7ad ec64 	blx	27f18c <_stack+0x1ff18c>
  2d18c6:	1c01      	adds	r1, r0, #0
  2d18c8:	4658      	mov	r0, fp
  2d18ca:	f7ad eb88 	blx	27efdc <_stack+0x1fefdc>
  2d18ce:	1c01      	adds	r1, r0, #0
  2d18d0:	6b70      	ldr	r0, [r6, #52]
  2d18d2:	f7ad eb84 	blx	27efdc <_stack+0x1fefdc>
  2d18d6:	4641      	mov	r1, r8
  2d18d8:	9005      	str	r0, [sp, #20]
  2d18da:	68b0      	ldr	r0, [r6, #8]
  2d18dc:	f7ad ec56 	blx	27f18c <_stack+0x1ff18c>
  2d18e0:	4651      	mov	r1, sl
  2d18e2:	4680      	mov	r8, r0
  2d18e4:	69b0      	ldr	r0, [r6, #24]
  2d18e6:	f7ad ec52 	blx	27f18c <_stack+0x1ff18c>
  2d18ea:	1c01      	adds	r1, r0, #0
  2d18ec:	4640      	mov	r0, r8
  2d18ee:	f7ad eb76 	blx	27efdc <_stack+0x1fefdc>
  2d18f2:	4649      	mov	r1, r9
  2d18f4:	4680      	mov	r8, r0
  2d18f6:	6ab0      	ldr	r0, [r6, #40]
  2d18f8:	f7ad ec48 	blx	27f18c <_stack+0x1ff18c>
  2d18fc:	1c01      	adds	r1, r0, #0
  2d18fe:	4640      	mov	r0, r8
  2d1900:	f7ad eb6c 	blx	27efdc <_stack+0x1fefdc>
  2d1904:	1c01      	adds	r1, r0, #0
  2d1906:	6bb0      	ldr	r0, [r6, #56]
  2d1908:	f7ad eb68 	blx	27efdc <_stack+0x1fefdc>
  2d190c:	9910      	ldr	r1, [sp, #64]
  2d190e:	900b      	str	r0, [sp, #44]
  2d1910:	9808      	ldr	r0, [sp, #32]
  2d1912:	f7ac efc8 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1916:	9911      	ldr	r1, [sp, #68]
  2d1918:	4680      	mov	r8, r0
  2d191a:	980a      	ldr	r0, [sp, #40]
  2d191c:	f7ac efc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1920:	9912      	ldr	r1, [sp, #72]
  2d1922:	4681      	mov	r9, r0
  2d1924:	9817      	ldr	r0, [sp, #92]
  2d1926:	f7ac efbe 	blx	27e8a4 <_stack+0x1fe8a4>
  2d192a:	9910      	ldr	r1, [sp, #64]
  2d192c:	9000      	str	r0, [sp, #0]
  2d192e:	9806      	ldr	r0, [sp, #24]
  2d1930:	f7ac efb8 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1934:	9911      	ldr	r1, [sp, #68]
  2d1936:	4683      	mov	fp, r0
  2d1938:	9805      	ldr	r0, [sp, #20]
  2d193a:	f7ac efb4 	blx	27e8a4 <_stack+0x1fe8a4>
  2d193e:	9912      	ldr	r1, [sp, #72]
  2d1940:	4682      	mov	sl, r0
  2d1942:	980b      	ldr	r0, [sp, #44]
  2d1944:	f7ac efae 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1948:	9908      	ldr	r1, [sp, #32]
  2d194a:	9001      	str	r0, [sp, #4]
  2d194c:	9806      	ldr	r0, [sp, #24]
  2d194e:	f7ac efaa 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1952:	990a      	ldr	r1, [sp, #40]
  2d1954:	9002      	str	r0, [sp, #8]
  2d1956:	9805      	ldr	r0, [sp, #20]
  2d1958:	f7ac efa4 	blx	27e8a4 <_stack+0x1fe8a4>
  2d195c:	2380      	movs	r3, #128
  2d195e:	061b      	lsls	r3, r3, #24
  2d1960:	1c19      	adds	r1, r3, #0
  2d1962:	4451      	add	r1, sl
  2d1964:	9007      	str	r0, [sp, #28]
  2d1966:	9800      	ldr	r0, [sp, #0]
  2d1968:	f7ad ec10 	blx	27f18c <_stack+0x1ff18c>
  2d196c:	9901      	ldr	r1, [sp, #4]
  2d196e:	9004      	str	r0, [sp, #16]
  2d1970:	4648      	mov	r0, r9
  2d1972:	f7ad ec0c 	blx	27f18c <_stack+0x1ff18c>
  2d1976:	1c01      	adds	r1, r0, #0
  2d1978:	9804      	ldr	r0, [sp, #16]
  2d197a:	f7ad eb30 	blx	27efdc <_stack+0x1fefdc>
  2d197e:	9004      	str	r0, [sp, #16]
  2d1980:	9801      	ldr	r0, [sp, #4]
  2d1982:	2280      	movs	r2, #128
  2d1984:	0612      	lsls	r2, r2, #24
  2d1986:	1881      	adds	r1, r0, r2
  2d1988:	4640      	mov	r0, r8
  2d198a:	f7ad ec00 	blx	27f18c <_stack+0x1ff18c>
  2d198e:	4659      	mov	r1, fp
  2d1990:	9001      	str	r0, [sp, #4]
  2d1992:	9800      	ldr	r0, [sp, #0]
  2d1994:	f7ad ebfa 	blx	27f18c <_stack+0x1ff18c>
  2d1998:	1c01      	adds	r1, r0, #0
  2d199a:	9801      	ldr	r0, [sp, #4]
  2d199c:	f7ad eb1e 	blx	27efdc <_stack+0x1fefdc>
  2d19a0:	4651      	mov	r1, sl
  2d19a2:	9001      	str	r0, [sp, #4]
  2d19a4:	4640      	mov	r0, r8
  2d19a6:	f7ad ebf2 	blx	27f18c <_stack+0x1ff18c>
  2d19aa:	2380      	movs	r3, #128
  2d19ac:	061b      	lsls	r3, r3, #24
  2d19ae:	1c19      	adds	r1, r3, #0
  2d19b0:	900c      	str	r0, [sp, #48]
  2d19b2:	4459      	add	r1, fp
  2d19b4:	4648      	mov	r0, r9
  2d19b6:	f7ad ebea 	blx	27f18c <_stack+0x1ff18c>
  2d19ba:	990c      	ldr	r1, [sp, #48]
  2d19bc:	f7ad eb0e 	blx	27efdc <_stack+0x1fefdc>
  2d19c0:	9003      	str	r0, [sp, #12]
  2d19c2:	9a01      	ldr	r2, [sp, #4]
  2d19c4:	9b03      	ldr	r3, [sp, #12]
  2d19c6:	980f      	ldr	r0, [sp, #60]
  2d19c8:	9904      	ldr	r1, [sp, #16]
  2d19ca:	6042      	str	r2, [r0, #4]
  2d19cc:	6083      	str	r3, [r0, #8]
  2d19ce:	6001      	str	r1, [r0, #0]
  2d19d0:	4641      	mov	r1, r8
  2d19d2:	4640      	mov	r0, r8
  2d19d4:	f7ad ebda 	blx	27f18c <_stack+0x1ff18c>
  2d19d8:	4649      	mov	r1, r9
  2d19da:	4680      	mov	r8, r0
  2d19dc:	4648      	mov	r0, r9
  2d19de:	f7ad ebd6 	blx	27f18c <_stack+0x1ff18c>
  2d19e2:	1c01      	adds	r1, r0, #0
  2d19e4:	4640      	mov	r0, r8
  2d19e6:	f7ad eafa 	blx	27efdc <_stack+0x1fefdc>
  2d19ea:	2100      	movs	r1, #0
  2d19ec:	f7ad eaf6 	blx	27efdc <_stack+0x1fefdc>
  2d19f0:	4659      	mov	r1, fp
  2d19f2:	4680      	mov	r8, r0
  2d19f4:	905d      	str	r0, [sp, #372]
  2d19f6:	4658      	mov	r0, fp
  2d19f8:	f7ad ebc8 	blx	27f18c <_stack+0x1ff18c>
  2d19fc:	4651      	mov	r1, sl
  2d19fe:	9000      	str	r0, [sp, #0]
  2d1a00:	4650      	mov	r0, sl
  2d1a02:	f7ad ebc4 	blx	27f18c <_stack+0x1ff18c>
  2d1a06:	1c01      	adds	r1, r0, #0
  2d1a08:	9800      	ldr	r0, [sp, #0]
  2d1a0a:	f7ad eae8 	blx	27efdc <_stack+0x1fefdc>
  2d1a0e:	2100      	movs	r1, #0
  2d1a10:	f7ad eae4 	blx	27efdc <_stack+0x1fefdc>
  2d1a14:	905c      	str	r0, [sp, #368]
  2d1a16:	4682      	mov	sl, r0
  2d1a18:	9802      	ldr	r0, [sp, #8]
  2d1a1a:	1c01      	adds	r1, r0, #0
  2d1a1c:	f7ad ebb6 	blx	27f18c <_stack+0x1ff18c>
  2d1a20:	9000      	str	r0, [sp, #0]
  2d1a22:	9807      	ldr	r0, [sp, #28]
  2d1a24:	1c01      	adds	r1, r0, #0
  2d1a26:	f7ad ebb2 	blx	27f18c <_stack+0x1ff18c>
  2d1a2a:	1c01      	adds	r1, r0, #0
  2d1a2c:	9800      	ldr	r0, [sp, #0]
  2d1a2e:	f7ad ead6 	blx	27efdc <_stack+0x1fefdc>
  2d1a32:	2100      	movs	r1, #0
  2d1a34:	f7ad ead2 	blx	27efdc <_stack+0x1fefdc>
  2d1a38:	4951      	ldr	r1, [pc, #324]	(2d1b80 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x564>)
  2d1a3a:	9000      	str	r0, [sp, #0]
  2d1a3c:	905b      	str	r0, [sp, #364]
  2d1a3e:	4640      	mov	r0, r8
  2d1a40:	f7ad e8ce 	blx	27ebe0 <_stack+0x1febe0>
  2d1a44:	2800      	cmp	r0, #0
  2d1a46:	d03e      	beq.n	2d1ac6 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x4aa>
  2d1a48:	3401      	adds	r4, #1
  2d1a4a:	46a0      	mov	r8, r4
  2d1a4c:	9c09      	ldr	r4, [sp, #36]
  2d1a4e:	46a2      	mov	sl, r4
  2d1a50:	2406      	movs	r4, #6
  2d1a52:	44a2      	add	sl, r4
  2d1a54:	9814      	ldr	r0, [sp, #80]
  2d1a56:	4651      	mov	r1, sl
  2d1a58:	4644      	mov	r4, r8
  2d1a5a:	9109      	str	r1, [sp, #36]
  2d1a5c:	4540      	cmp	r0, r8
  2d1a5e:	dd00      	ble.n	2d1a62 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x446>
  2d1a60:	e623      	b.n	2d16aa <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x8e>
  2d1a62:	2d00      	cmp	r5, #0
  2d1a64:	d003      	beq.n	2d1a6e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x452>
  2d1a66:	1c28      	adds	r0, r5, #0
  2d1a68:	2100      	movs	r1, #0
  2d1a6a:	f7af fca5 	bl	2813b8 <_Z10CustomFreePvi>
  2d1a6e:	9b0e      	ldr	r3, [sp, #56]
  2d1a70:	2b00      	cmp	r3, #0
  2d1a72:	d00b      	beq.n	2d1a8c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x470>
  2d1a74:	9d1d      	ldr	r5, [sp, #116]
  2d1a76:	221f      	movs	r2, #31
  2d1a78:	696c      	ldr	r4, [r5, #20]
  2d1a7a:	7de3      	ldrb	r3, [r4, #23]
  2d1a7c:	1c19      	adds	r1, r3, #0
  2d1a7e:	4011      	ands	r1, r2
  2d1a80:	2901      	cmp	r1, #1
  2d1a82:	d959      	bls.n	2d1b38 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x51c>
  2d1a84:	3901      	subs	r1, #1
  2d1a86:	4393      	bics	r3, r2
  2d1a88:	430b      	orrs	r3, r1
  2d1a8a:	75e3      	strb	r3, [r4, #23]
  2d1a8c:	9913      	ldr	r1, [sp, #76]
  2d1a8e:	2900      	cmp	r1, #0
  2d1a90:	d00b      	beq.n	2d1aaa <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x48e>
  2d1a92:	9a1c      	ldr	r2, [sp, #112]
  2d1a94:	6814      	ldr	r4, [r2, #0]
  2d1a96:	221f      	movs	r2, #31
  2d1a98:	7de3      	ldrb	r3, [r4, #23]
  2d1a9a:	1c19      	adds	r1, r3, #0
  2d1a9c:	4011      	ands	r1, r2
  2d1a9e:	2901      	cmp	r1, #1
  2d1aa0:	d950      	bls.n	2d1b44 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x528>
  2d1aa2:	3901      	subs	r1, #1
  2d1aa4:	4393      	bics	r3, r2
  2d1aa6:	430b      	orrs	r3, r1
  2d1aa8:	75e3      	strb	r3, [r4, #23]
  2d1aaa:	b05f      	add	sp, #380
  2d1aac:	bc3c      	pop	{r2, r3, r4, r5}
  2d1aae:	4690      	mov	r8, r2
  2d1ab0:	4699      	mov	r9, r3
  2d1ab2:	46a2      	mov	sl, r4
  2d1ab4:	46ab      	mov	fp, r5
  2d1ab6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d1ab8:	9809      	ldr	r0, [sp, #36]
  2d1aba:	3401      	adds	r4, #1
  2d1abc:	46a0      	mov	r8, r4
  2d1abe:	4682      	mov	sl, r0
  2d1ac0:	2006      	movs	r0, #6
  2d1ac2:	4482      	add	sl, r0
  2d1ac4:	e7c6      	b.n	2d1a54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x438>
  2d1ac6:	4650      	mov	r0, sl
  2d1ac8:	492d      	ldr	r1, [pc, #180]	(2d1b80 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x564>)
  2d1aca:	f7ad e88a 	blx	27ebe0 <_stack+0x1febe0>
  2d1ace:	2800      	cmp	r0, #0
  2d1ad0:	d1f2      	bne.n	2d1ab8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x49c>
  2d1ad2:	9800      	ldr	r0, [sp, #0]
  2d1ad4:	492a      	ldr	r1, [pc, #168]	(2d1b80 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x564>)
  2d1ad6:	f7ad e884 	blx	27ebe0 <_stack+0x1febe0>
  2d1ada:	2800      	cmp	r0, #0
  2d1adc:	d006      	beq.n	2d1aec <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x4d0>
  2d1ade:	9909      	ldr	r1, [sp, #36]
  2d1ae0:	3401      	adds	r4, #1
  2d1ae2:	46a0      	mov	r8, r4
  2d1ae4:	468a      	mov	sl, r1
  2d1ae6:	2106      	movs	r1, #6
  2d1ae8:	448a      	add	sl, r1
  2d1aea:	e7b3      	b.n	2d1a54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x438>
  2d1aec:	9804      	ldr	r0, [sp, #16]
  2d1aee:	1c01      	adds	r1, r0, #0
  2d1af0:	f7ad eb4c 	blx	27f18c <_stack+0x1ff18c>
  2d1af4:	4680      	mov	r8, r0
  2d1af6:	9801      	ldr	r0, [sp, #4]
  2d1af8:	1c01      	adds	r1, r0, #0
  2d1afa:	f7ad eb48 	blx	27f18c <_stack+0x1ff18c>
  2d1afe:	1c01      	adds	r1, r0, #0
  2d1b00:	4640      	mov	r0, r8
  2d1b02:	f7ad ea6c 	blx	27efdc <_stack+0x1fefdc>
  2d1b06:	4680      	mov	r8, r0
  2d1b08:	9803      	ldr	r0, [sp, #12]
  2d1b0a:	1c01      	adds	r1, r0, #0
  2d1b0c:	f7ad eb3e 	blx	27f18c <_stack+0x1ff18c>
  2d1b10:	1c01      	adds	r1, r0, #0
  2d1b12:	4640      	mov	r0, r8
  2d1b14:	f7ad ea62 	blx	27efdc <_stack+0x1fefdc>
  2d1b18:	21fc      	movs	r1, #252
  2d1b1a:	0589      	lsls	r1, r1, #22
  2d1b1c:	f7ad eb36 	blx	27f18c <_stack+0x1ff18c>
  2d1b20:	4918      	ldr	r1, [pc, #96]	(2d1b84 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x568>)
  2d1b22:	f7ac ee8a 	blx	27e838 <_stack+0x1fe838>
  2d1b26:	2800      	cmp	r0, #0
  2d1b28:	d114      	bne.n	2d1b54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x538>
  2d1b2a:	9a09      	ldr	r2, [sp, #36]
  2d1b2c:	3401      	adds	r4, #1
  2d1b2e:	46a0      	mov	r8, r4
  2d1b30:	4692      	mov	sl, r2
  2d1b32:	2206      	movs	r2, #6
  2d1b34:	4492      	add	sl, r2
  2d1b36:	e78d      	b.n	2d1a54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x438>
  2d1b38:	7da3      	ldrb	r3, [r4, #22]
  2d1b3a:	0698      	lsls	r0, r3, #26
  2d1b3c:	d41b      	bmi.n	2d1b76 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x55a>
  2d1b3e:	2300      	movs	r3, #0
  2d1b40:	75e3      	strb	r3, [r4, #23]
  2d1b42:	e7a3      	b.n	2d1a8c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x470>
  2d1b44:	7da3      	ldrb	r3, [r4, #22]
  2d1b46:	069d      	lsls	r5, r3, #26
  2d1b48:	d501      	bpl.n	2d1b4e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x532>
  2d1b4a:	f000 fdba 	bl	2d26c2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10a6>
  2d1b4e:	2300      	movs	r3, #0
  2d1b50:	75e3      	strb	r3, [r4, #23]
  2d1b52:	e7aa      	b.n	2d1aaa <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x48e>
  2d1b54:	980f      	ldr	r0, [sp, #60]
  2d1b56:	f7be f98f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2d1b5a:	9b14      	ldr	r3, [sp, #80]
  2d1b5c:	1c60      	adds	r0, r4, #1
  2d1b5e:	4680      	mov	r8, r0
  2d1b60:	3b01      	subs	r3, #1
  2d1b62:	42a3      	cmp	r3, r4
  2d1b64:	dc10      	bgt.n	2d1b88 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x56c>
  2d1b66:	9909      	ldr	r1, [sp, #36]
  2d1b68:	9815      	ldr	r0, [sp, #84]
  2d1b6a:	468a      	mov	sl, r1
  2d1b6c:	2106      	movs	r1, #6
  2d1b6e:	9001      	str	r0, [sp, #4]
  2d1b70:	448a      	add	sl, r1
  2d1b72:	f000 fdc1 	bl	2d26f8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10dc>
  2d1b76:	6823      	ldr	r3, [r4, #0]
  2d1b78:	1c20      	adds	r0, r4, #0
  2d1b7a:	6a5b      	ldr	r3, [r3, #36]
  2d1b7c:	4798      	blx	r3
  2d1b7e:	e7de      	b.n	2d1b3e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x522>
  2d1b80:	451c4000 	.word	0x451c4000
  2d1b84:	4cbebc20 	.word	0x4cbebc20
  2d1b88:	9908      	ldr	r1, [sp, #32]
  2d1b8a:	9810      	ldr	r0, [sp, #64]
  2d1b8c:	f7ad ea26 	blx	27efdc <_stack+0x1fefdc>
  2d1b90:	9906      	ldr	r1, [sp, #24]
  2d1b92:	f7ad ea24 	blx	27efdc <_stack+0x1fefdc>
  2d1b96:	49e7      	ldr	r1, [pc, #924]	(2d1f34 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x918>)
  2d1b98:	f7ad eaf8 	blx	27f18c <_stack+0x1ff18c>
  2d1b9c:	990a      	ldr	r1, [sp, #40]
  2d1b9e:	9031      	str	r0, [sp, #196]
  2d1ba0:	9811      	ldr	r0, [sp, #68]
  2d1ba2:	f7ad ea1c 	blx	27efdc <_stack+0x1fefdc>
  2d1ba6:	9905      	ldr	r1, [sp, #20]
  2d1ba8:	f7ad ea18 	blx	27efdc <_stack+0x1fefdc>
  2d1bac:	49e1      	ldr	r1, [pc, #900]	(2d1f34 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x918>)
  2d1bae:	f7ad eaee 	blx	27f18c <_stack+0x1ff18c>
  2d1bb2:	9917      	ldr	r1, [sp, #92]
  2d1bb4:	9032      	str	r0, [sp, #200]
  2d1bb6:	9812      	ldr	r0, [sp, #72]
  2d1bb8:	f7ad ea10 	blx	27efdc <_stack+0x1fefdc>
  2d1bbc:	990b      	ldr	r1, [sp, #44]
  2d1bbe:	f7ad ea0e 	blx	27efdc <_stack+0x1fefdc>
  2d1bc2:	49dc      	ldr	r1, [pc, #880]	(2d1f34 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x918>)
  2d1bc4:	f7ad eae2 	blx	27f18c <_stack+0x1ff18c>
  2d1bc8:	9033      	str	r0, [sp, #204]
  2d1bca:	9814      	ldr	r0, [sp, #80]
  2d1bcc:	4641      	mov	r1, r8
  2d1bce:	911e      	str	r1, [sp, #120]
  2d1bd0:	4540      	cmp	r0, r8
  2d1bd2:	ddc8      	ble.n	2d1b66 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x54a>
  2d1bd4:	9909      	ldr	r1, [sp, #36]
  2d1bd6:	9809      	ldr	r0, [sp, #36]
  2d1bd8:	466b      	mov	r3, sp
  2d1bda:	468a      	mov	sl, r1
  2d1bdc:	2106      	movs	r1, #6
  2d1bde:	448a      	add	sl, r1
  2d1be0:	4652      	mov	r2, sl
  2d1be2:	9221      	str	r2, [sp, #132]
  2d1be4:	466a      	mov	r2, sp
  2d1be6:	9909      	ldr	r1, [sp, #36]
  2d1be8:	323d      	adds	r2, #61
  2d1bea:	32ff      	adds	r2, #255
  2d1bec:	922f      	str	r2, [sp, #188]
  2d1bee:	3331      	adds	r3, #49
  2d1bf0:	9a06      	ldr	r2, [sp, #24]
  2d1bf2:	3008      	adds	r0, #8
  2d1bf4:	310a      	adds	r1, #10
  2d1bf6:	33ff      	adds	r3, #255
  2d1bf8:	9020      	str	r0, [sp, #128]
  2d1bfa:	911f      	str	r1, [sp, #124]
  2d1bfc:	9330      	str	r3, [sp, #192]
  2d1bfe:	4649      	mov	r1, r9
  2d1c00:	9534      	str	r5, [sp, #208]
  2d1c02:	4643      	mov	r3, r8
  2d1c04:	465d      	mov	r5, fp
  2d1c06:	4650      	mov	r0, sl
  2d1c08:	9737      	str	r7, [sp, #220]
  2d1c0a:	952d      	str	r5, [sp, #180]
  2d1c0c:	912e      	str	r1, [sp, #184]
  2d1c0e:	4691      	mov	r9, r2
  2d1c10:	9335      	str	r3, [sp, #212]
  2d1c12:	9036      	str	r0, [sp, #216]
  2d1c14:	9921      	ldr	r1, [sp, #132]
  2d1c16:	9813      	ldr	r0, [sp, #76]
  2d1c18:	9a1a      	ldr	r2, [sp, #104]
  2d1c1a:	9d0e      	ldr	r5, [sp, #56]
  2d1c1c:	1840      	adds	r0, r0, r1
  2d1c1e:	9027      	str	r0, [sp, #156]
  2d1c20:	89d2      	ldrh	r2, [r2, #14]
  2d1c22:	8803      	ldrh	r3, [r0, #0]
  2d1c24:	6830      	ldr	r0, [r6, #0]
  2d1c26:	4692      	mov	sl, r2
  2d1c28:	1c1c      	adds	r4, r3, #0
  2d1c2a:	4653      	mov	r3, sl
  2d1c2c:	4363      	muls	r3, r4
  2d1c2e:	4683      	mov	fp, r0
  2d1c30:	18eb      	adds	r3, r5, r3
  2d1c32:	681d      	ldr	r5, [r3, #0]
  2d1c34:	4659      	mov	r1, fp
  2d1c36:	689f      	ldr	r7, [r3, #8]
  2d1c38:	1c28      	adds	r0, r5, #0
  2d1c3a:	685c      	ldr	r4, [r3, #4]
  2d1c3c:	f7ad eaa6 	blx	27f18c <_stack+0x1ff18c>
  2d1c40:	6931      	ldr	r1, [r6, #16]
  2d1c42:	4680      	mov	r8, r0
  2d1c44:	1c20      	adds	r0, r4, #0
  2d1c46:	f7ad eaa2 	blx	27f18c <_stack+0x1ff18c>
  2d1c4a:	1c01      	adds	r1, r0, #0
  2d1c4c:	4640      	mov	r0, r8
  2d1c4e:	f7ad e9c6 	blx	27efdc <_stack+0x1fefdc>
  2d1c52:	6a31      	ldr	r1, [r6, #32]
  2d1c54:	4680      	mov	r8, r0
  2d1c56:	1c38      	adds	r0, r7, #0
  2d1c58:	f7ad ea98 	blx	27f18c <_stack+0x1ff18c>
  2d1c5c:	1c01      	adds	r1, r0, #0
  2d1c5e:	4640      	mov	r0, r8
  2d1c60:	f7ad e9bc 	blx	27efdc <_stack+0x1fefdc>
  2d1c64:	6b31      	ldr	r1, [r6, #48]
  2d1c66:	f7ad e9ba 	blx	27efdc <_stack+0x1fefdc>
  2d1c6a:	9009      	str	r0, [sp, #36]
  2d1c6c:	6871      	ldr	r1, [r6, #4]
  2d1c6e:	1c28      	adds	r0, r5, #0
  2d1c70:	f7ad ea8c 	blx	27f18c <_stack+0x1ff18c>
  2d1c74:	6971      	ldr	r1, [r6, #20]
  2d1c76:	4680      	mov	r8, r0
  2d1c78:	1c20      	adds	r0, r4, #0
  2d1c7a:	f7ad ea88 	blx	27f18c <_stack+0x1ff18c>
  2d1c7e:	1c01      	adds	r1, r0, #0
  2d1c80:	4640      	mov	r0, r8
  2d1c82:	f7ad e9ac 	blx	27efdc <_stack+0x1fefdc>
  2d1c86:	6a71      	ldr	r1, [r6, #36]
  2d1c88:	4680      	mov	r8, r0
  2d1c8a:	1c38      	adds	r0, r7, #0
  2d1c8c:	f7ad ea7e 	blx	27f18c <_stack+0x1ff18c>
  2d1c90:	1c01      	adds	r1, r0, #0
  2d1c92:	4640      	mov	r0, r8
  2d1c94:	f7ad e9a2 	blx	27efdc <_stack+0x1fefdc>
  2d1c98:	6b71      	ldr	r1, [r6, #52]
  2d1c9a:	f7ad e9a0 	blx	27efdc <_stack+0x1fefdc>
  2d1c9e:	9000      	str	r0, [sp, #0]
  2d1ca0:	68b1      	ldr	r1, [r6, #8]
  2d1ca2:	1c28      	adds	r0, r5, #0
  2d1ca4:	f7ad ea72 	blx	27f18c <_stack+0x1ff18c>
  2d1ca8:	69b1      	ldr	r1, [r6, #24]
  2d1caa:	1c05      	adds	r5, r0, #0
  2d1cac:	1c20      	adds	r0, r4, #0
  2d1cae:	f7ad ea6e 	blx	27f18c <_stack+0x1ff18c>
  2d1cb2:	1c01      	adds	r1, r0, #0
  2d1cb4:	1c28      	adds	r0, r5, #0
  2d1cb6:	f7ad e992 	blx	27efdc <_stack+0x1fefdc>
  2d1cba:	6ab1      	ldr	r1, [r6, #40]
  2d1cbc:	1c04      	adds	r4, r0, #0
  2d1cbe:	1c38      	adds	r0, r7, #0
  2d1cc0:	f7ad ea64 	blx	27f18c <_stack+0x1ff18c>
  2d1cc4:	1c01      	adds	r1, r0, #0
  2d1cc6:	1c20      	adds	r0, r4, #0
  2d1cc8:	f7ad e988 	blx	27efdc <_stack+0x1fefdc>
  2d1ccc:	6bb1      	ldr	r1, [r6, #56]
  2d1cce:	f7ad e986 	blx	27efdc <_stack+0x1fefdc>
  2d1cd2:	9023      	str	r0, [sp, #140]
  2d1cd4:	9a20      	ldr	r2, [sp, #128]
  2d1cd6:	9913      	ldr	r1, [sp, #76]
  2d1cd8:	9d0e      	ldr	r5, [sp, #56]
  2d1cda:	4658      	mov	r0, fp
  2d1cdc:	1889      	adds	r1, r1, r2
  2d1cde:	9126      	str	r1, [sp, #152]
  2d1ce0:	880b      	ldrh	r3, [r1, #0]
  2d1ce2:	1c1c      	adds	r4, r3, #0
  2d1ce4:	4653      	mov	r3, sl
  2d1ce6:	4363      	muls	r3, r4
  2d1ce8:	18eb      	adds	r3, r5, r3
  2d1cea:	681d      	ldr	r5, [r3, #0]
  2d1cec:	689f      	ldr	r7, [r3, #8]
  2d1cee:	685c      	ldr	r4, [r3, #4]
  2d1cf0:	1c29      	adds	r1, r5, #0
  2d1cf2:	f7ad ea4c 	blx	27f18c <_stack+0x1ff18c>
  2d1cf6:	1c21      	adds	r1, r4, #0
  2d1cf8:	4680      	mov	r8, r0
  2d1cfa:	6930      	ldr	r0, [r6, #16]
  2d1cfc:	f7ad ea46 	blx	27f18c <_stack+0x1ff18c>
  2d1d00:	1c01      	adds	r1, r0, #0
  2d1d02:	4640      	mov	r0, r8
  2d1d04:	f7ad e96a 	blx	27efdc <_stack+0x1fefdc>
  2d1d08:	1c39      	adds	r1, r7, #0
  2d1d0a:	4680      	mov	r8, r0
  2d1d0c:	6a30      	ldr	r0, [r6, #32]
  2d1d0e:	f7ad ea3e 	blx	27f18c <_stack+0x1ff18c>
  2d1d12:	1c01      	adds	r1, r0, #0
  2d1d14:	4640      	mov	r0, r8
  2d1d16:	f7ad e962 	blx	27efdc <_stack+0x1fefdc>
  2d1d1a:	1c01      	adds	r1, r0, #0
  2d1d1c:	6b30      	ldr	r0, [r6, #48]
  2d1d1e:	f7ad e95e 	blx	27efdc <_stack+0x1fefdc>
  2d1d22:	9024      	str	r0, [sp, #144]
  2d1d24:	6870      	ldr	r0, [r6, #4]
  2d1d26:	1c29      	adds	r1, r5, #0
  2d1d28:	f7ad ea30 	blx	27f18c <_stack+0x1ff18c>
  2d1d2c:	1c21      	adds	r1, r4, #0
  2d1d2e:	4680      	mov	r8, r0
  2d1d30:	6970      	ldr	r0, [r6, #20]
  2d1d32:	f7ad ea2c 	blx	27f18c <_stack+0x1ff18c>
  2d1d36:	1c01      	adds	r1, r0, #0
  2d1d38:	4640      	mov	r0, r8
  2d1d3a:	f7ad e950 	blx	27efdc <_stack+0x1fefdc>
  2d1d3e:	1c39      	adds	r1, r7, #0
  2d1d40:	4680      	mov	r8, r0
  2d1d42:	6a70      	ldr	r0, [r6, #36]
  2d1d44:	f7ad ea22 	blx	27f18c <_stack+0x1ff18c>
  2d1d48:	1c01      	adds	r1, r0, #0
  2d1d4a:	4640      	mov	r0, r8
  2d1d4c:	f7ad e946 	blx	27efdc <_stack+0x1fefdc>
  2d1d50:	1c01      	adds	r1, r0, #0
  2d1d52:	6b70      	ldr	r0, [r6, #52]
  2d1d54:	f7ad e942 	blx	27efdc <_stack+0x1fefdc>
  2d1d58:	9028      	str	r0, [sp, #160]
  2d1d5a:	1c29      	adds	r1, r5, #0
  2d1d5c:	68b0      	ldr	r0, [r6, #8]
  2d1d5e:	f7ad ea16 	blx	27f18c <_stack+0x1ff18c>
  2d1d62:	1c21      	adds	r1, r4, #0
  2d1d64:	1c05      	adds	r5, r0, #0
  2d1d66:	69b0      	ldr	r0, [r6, #24]
  2d1d68:	f7ad ea10 	blx	27f18c <_stack+0x1ff18c>
  2d1d6c:	1c01      	adds	r1, r0, #0
  2d1d6e:	1c28      	adds	r0, r5, #0
  2d1d70:	f7ad e934 	blx	27efdc <_stack+0x1fefdc>
  2d1d74:	1c39      	adds	r1, r7, #0
  2d1d76:	1c04      	adds	r4, r0, #0
  2d1d78:	6ab0      	ldr	r0, [r6, #40]
  2d1d7a:	f7ad ea08 	blx	27f18c <_stack+0x1ff18c>
  2d1d7e:	1c01      	adds	r1, r0, #0
  2d1d80:	1c20      	adds	r0, r4, #0
  2d1d82:	f7ad e92c 	blx	27efdc <_stack+0x1fefdc>
  2d1d86:	1c01      	adds	r1, r0, #0
  2d1d88:	6bb0      	ldr	r0, [r6, #56]
  2d1d8a:	f7ad e928 	blx	27efdc <_stack+0x1fefdc>
  2d1d8e:	9029      	str	r0, [sp, #164]
  2d1d90:	991f      	ldr	r1, [sp, #124]
  2d1d92:	9813      	ldr	r0, [sp, #76]
  2d1d94:	9c0e      	ldr	r4, [sp, #56]
  2d1d96:	1840      	adds	r0, r0, r1
  2d1d98:	9025      	str	r0, [sp, #148]
  2d1d9a:	8803      	ldrh	r3, [r0, #0]
  2d1d9c:	4658      	mov	r0, fp
  2d1d9e:	1c1a      	adds	r2, r3, #0
  2d1da0:	4653      	mov	r3, sl
  2d1da2:	4353      	muls	r3, r2
  2d1da4:	18e3      	adds	r3, r4, r3
  2d1da6:	681d      	ldr	r5, [r3, #0]
  2d1da8:	685c      	ldr	r4, [r3, #4]
  2d1daa:	689f      	ldr	r7, [r3, #8]
  2d1dac:	1c29      	adds	r1, r5, #0
  2d1dae:	f7ad e9ee 	blx	27f18c <_stack+0x1ff18c>
  2d1db2:	1c21      	adds	r1, r4, #0
  2d1db4:	4680      	mov	r8, r0
  2d1db6:	6930      	ldr	r0, [r6, #16]
  2d1db8:	f7ad e9e8 	blx	27f18c <_stack+0x1ff18c>
  2d1dbc:	1c01      	adds	r1, r0, #0
  2d1dbe:	4640      	mov	r0, r8
  2d1dc0:	f7ad e90c 	blx	27efdc <_stack+0x1fefdc>
  2d1dc4:	1c39      	adds	r1, r7, #0
  2d1dc6:	4680      	mov	r8, r0
  2d1dc8:	6a30      	ldr	r0, [r6, #32]
  2d1dca:	f7ad e9e0 	blx	27f18c <_stack+0x1ff18c>
  2d1dce:	1c01      	adds	r1, r0, #0
  2d1dd0:	4640      	mov	r0, r8
  2d1dd2:	f7ad e904 	blx	27efdc <_stack+0x1fefdc>
  2d1dd6:	1c01      	adds	r1, r0, #0
  2d1dd8:	6b30      	ldr	r0, [r6, #48]
  2d1dda:	f7ad e900 	blx	27efdc <_stack+0x1fefdc>
  2d1dde:	1c29      	adds	r1, r5, #0
  2d1de0:	4680      	mov	r8, r0
  2d1de2:	6870      	ldr	r0, [r6, #4]
  2d1de4:	f7ad e9d2 	blx	27f18c <_stack+0x1ff18c>
  2d1de8:	1c21      	adds	r1, r4, #0
  2d1dea:	4682      	mov	sl, r0
  2d1dec:	6970      	ldr	r0, [r6, #20]
  2d1dee:	f7ad e9ce 	blx	27f18c <_stack+0x1ff18c>
  2d1df2:	1c01      	adds	r1, r0, #0
  2d1df4:	4650      	mov	r0, sl
  2d1df6:	f7ad e8f2 	blx	27efdc <_stack+0x1fefdc>
  2d1dfa:	1c39      	adds	r1, r7, #0
  2d1dfc:	4682      	mov	sl, r0
  2d1dfe:	6a70      	ldr	r0, [r6, #36]
  2d1e00:	f7ad e9c4 	blx	27f18c <_stack+0x1ff18c>
  2d1e04:	1c01      	adds	r1, r0, #0
  2d1e06:	4650      	mov	r0, sl
  2d1e08:	f7ad e8e8 	blx	27efdc <_stack+0x1fefdc>
  2d1e0c:	1c01      	adds	r1, r0, #0
  2d1e0e:	6b70      	ldr	r0, [r6, #52]
  2d1e10:	f7ad e8e4 	blx	27efdc <_stack+0x1fefdc>
  2d1e14:	1c29      	adds	r1, r5, #0
  2d1e16:	4682      	mov	sl, r0
  2d1e18:	68b0      	ldr	r0, [r6, #8]
  2d1e1a:	f7ad e9b8 	blx	27f18c <_stack+0x1ff18c>
  2d1e1e:	1c21      	adds	r1, r4, #0
  2d1e20:	1c05      	adds	r5, r0, #0
  2d1e22:	69b0      	ldr	r0, [r6, #24]
  2d1e24:	f7ad e9b2 	blx	27f18c <_stack+0x1ff18c>
  2d1e28:	1c01      	adds	r1, r0, #0
  2d1e2a:	1c28      	adds	r0, r5, #0
  2d1e2c:	f7ad e8d6 	blx	27efdc <_stack+0x1fefdc>
  2d1e30:	1c39      	adds	r1, r7, #0
  2d1e32:	1c04      	adds	r4, r0, #0
  2d1e34:	6ab0      	ldr	r0, [r6, #40]
  2d1e36:	f7ad e9aa 	blx	27f18c <_stack+0x1ff18c>
  2d1e3a:	1c01      	adds	r1, r0, #0
  2d1e3c:	1c20      	adds	r0, r4, #0
  2d1e3e:	f7ad e8ce 	blx	27efdc <_stack+0x1fefdc>
  2d1e42:	1c01      	adds	r1, r0, #0
  2d1e44:	6bb0      	ldr	r0, [r6, #56]
  2d1e46:	f7ad e8ca 	blx	27efdc <_stack+0x1fefdc>
  2d1e4a:	4649      	mov	r1, r9
  2d1e4c:	1c04      	adds	r4, r0, #0
  2d1e4e:	4640      	mov	r0, r8
  2d1e50:	f7ac eb96 	blx	27e580 <_stack+0x1fe580>
  2d1e54:	2800      	cmp	r0, #0
  2d1e56:	d100      	bne.n	2d1e5a <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x83e>
  2d1e58:	e11e      	b.n	2d2098 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa7c>
  2d1e5a:	4650      	mov	r0, sl
  2d1e5c:	9905      	ldr	r1, [sp, #20]
  2d1e5e:	f7ac eb90 	blx	27e580 <_stack+0x1fe580>
  2d1e62:	2800      	cmp	r0, #0
  2d1e64:	d100      	bne.n	2d1e68 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x84c>
  2d1e66:	e117      	b.n	2d2098 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa7c>
  2d1e68:	1c20      	adds	r0, r4, #0
  2d1e6a:	990b      	ldr	r1, [sp, #44]
  2d1e6c:	f7ac eb88 	blx	27e580 <_stack+0x1fe580>
  2d1e70:	2800      	cmp	r0, #0
  2d1e72:	d100      	bne.n	2d1e76 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x85a>
  2d1e74:	e110      	b.n	2d2098 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa7c>
  2d1e76:	9810      	ldr	r0, [sp, #64]
  2d1e78:	9909      	ldr	r1, [sp, #36]
  2d1e7a:	f7ac eb82 	blx	27e580 <_stack+0x1fe580>
  2d1e7e:	2800      	cmp	r0, #0
  2d1e80:	d100      	bne.n	2d1e84 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x868>
  2d1e82:	e109      	b.n	2d2098 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa7c>
  2d1e84:	9811      	ldr	r0, [sp, #68]
  2d1e86:	9900      	ldr	r1, [sp, #0]
  2d1e88:	f7ac eb7a 	blx	27e580 <_stack+0x1fe580>
  2d1e8c:	2800      	cmp	r0, #0
  2d1e8e:	d100      	bne.n	2d1e92 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x876>
  2d1e90:	e102      	b.n	2d2098 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa7c>
  2d1e92:	9812      	ldr	r0, [sp, #72]
  2d1e94:	9923      	ldr	r1, [sp, #140]
  2d1e96:	f7ac eb74 	blx	27e580 <_stack+0x1fe580>
  2d1e9a:	2800      	cmp	r0, #0
  2d1e9c:	d100      	bne.n	2d1ea0 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x884>
  2d1e9e:	e0fb      	b.n	2d2098 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa7c>
  2d1ea0:	9931      	ldr	r1, [sp, #196]
  2d1ea2:	9824      	ldr	r0, [sp, #144]
  2d1ea4:	f7ac ecfe 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1ea8:	9d2f      	ldr	r5, [sp, #188]
  2d1eaa:	6028      	str	r0, [r5, #0]
  2d1eac:	9932      	ldr	r1, [sp, #200]
  2d1eae:	9828      	ldr	r0, [sp, #160]
  2d1eb0:	f7ac ecf8 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1eb4:	6068      	str	r0, [r5, #4]
  2d1eb6:	9933      	ldr	r1, [sp, #204]
  2d1eb8:	9829      	ldr	r0, [sp, #164]
  2d1eba:	f7ac ecf4 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1ebe:	60a8      	str	r0, [r5, #8]
  2d1ec0:	982f      	ldr	r0, [sp, #188]
  2d1ec2:	f7bd ffd9 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2d1ec6:	9a0f      	ldr	r2, [sp, #60]
  2d1ec8:	1c04      	adds	r4, r0, #0
  2d1eca:	6800      	ldr	r0, [r0, #0]
  2d1ecc:	6811      	ldr	r1, [r2, #0]
  2d1ece:	f7ad e95e 	blx	27f18c <_stack+0x1ff18c>
  2d1ed2:	9b0f      	ldr	r3, [sp, #60]
  2d1ed4:	1c05      	adds	r5, r0, #0
  2d1ed6:	6860      	ldr	r0, [r4, #4]
  2d1ed8:	6859      	ldr	r1, [r3, #4]
  2d1eda:	f7ad e958 	blx	27f18c <_stack+0x1ff18c>
  2d1ede:	1c01      	adds	r1, r0, #0
  2d1ee0:	1c28      	adds	r0, r5, #0
  2d1ee2:	f7ad e87c 	blx	27efdc <_stack+0x1fefdc>
  2d1ee6:	1c05      	adds	r5, r0, #0
  2d1ee8:	68a0      	ldr	r0, [r4, #8]
  2d1eea:	9c0f      	ldr	r4, [sp, #60]
  2d1eec:	68a1      	ldr	r1, [r4, #8]
  2d1eee:	f7ad e94e 	blx	27f18c <_stack+0x1ff18c>
  2d1ef2:	1c01      	adds	r1, r0, #0
  2d1ef4:	1c28      	adds	r0, r5, #0
  2d1ef6:	f7ad e872 	blx	27efdc <_stack+0x1fefdc>
  2d1efa:	490f      	ldr	r1, [pc, #60]	(2d1f38 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x91c>)
  2d1efc:	1c04      	adds	r4, r0, #0
  2d1efe:	f7ac ec9c 	blx	27e838 <_stack+0x1fe838>
  2d1f02:	2800      	cmp	r0, #0
  2d1f04:	d100      	bne.n	2d1f08 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x8ec>
  2d1f06:	e144      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d1f08:	1c20      	adds	r0, r4, #0
  2d1f0a:	490c      	ldr	r1, [pc, #48]	(2d1f3c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x920>)
  2d1f0c:	f7ac ee68 	blx	27ebe0 <_stack+0x1febe0>
  2d1f10:	2800      	cmp	r0, #0
  2d1f12:	d100      	bne.n	2d1f16 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x8fa>
  2d1f14:	e13d      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d1f16:	9d26      	ldr	r5, [sp, #152]
  2d1f18:	9824      	ldr	r0, [sp, #144]
  2d1f1a:	9928      	ldr	r1, [sp, #160]
  2d1f1c:	882d      	ldrh	r5, [r5, #0]
  2d1f1e:	9a29      	ldr	r2, [sp, #164]
  2d1f20:	9009      	str	r0, [sp, #36]
  2d1f22:	46ab      	mov	fp, r5
  2d1f24:	9100      	str	r1, [sp, #0]
  2d1f26:	9223      	str	r2, [sp, #140]
  2d1f28:	4805      	ldr	r0, [pc, #20]	(2d1f40 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x924>)
  2d1f2a:	4583      	cmp	fp, r0
  2d1f2c:	d100      	bne.n	2d1f30 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x914>
  2d1f2e:	e130      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d1f30:	e008      	b.n	2d1f44 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x928>
  2d1f32:	46c0      	nop			(mov r8, r8)
  2d1f34:	3eaaaaab 	.word	0x3eaaaaab
  2d1f38:	bd4ccccd 	.word	0xbd4ccccd
  2d1f3c:	3d4ccccd 	.word	0x3d4ccccd
  2d1f40:	0000ffff 	.word	0x0000ffff
  2d1f44:	992d      	ldr	r1, [sp, #180]
  2d1f46:	982e      	ldr	r0, [sp, #184]
  2d1f48:	f7ad e920 	blx	27f18c <_stack+0x1ff18c>
  2d1f4c:	1c01      	adds	r1, r0, #0
  2d1f4e:	980c      	ldr	r0, [sp, #48]
  2d1f50:	f7ac eca8 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1f54:	1c01      	adds	r1, r0, #0
  2d1f56:	20fe      	movs	r0, #254
  2d1f58:	0580      	lsls	r0, r0, #22
  2d1f5a:	f7ad e8ac 	blx	27f0b4 <_stack+0x1ff0b4>
  2d1f5e:	9908      	ldr	r1, [sp, #32]
  2d1f60:	1c04      	adds	r4, r0, #0
  2d1f62:	9809      	ldr	r0, [sp, #36]
  2d1f64:	f7ac ec9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1f68:	9905      	ldr	r1, [sp, #20]
  2d1f6a:	1c05      	adds	r5, r0, #0
  2d1f6c:	980a      	ldr	r0, [sp, #40]
  2d1f6e:	f7ac ec9a 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1f72:	1c01      	adds	r1, r0, #0
  2d1f74:	1c28      	adds	r0, r5, #0
  2d1f76:	f7ad e90a 	blx	27f18c <_stack+0x1ff18c>
  2d1f7a:	4649      	mov	r1, r9
  2d1f7c:	1c07      	adds	r7, r0, #0
  2d1f7e:	9808      	ldr	r0, [sp, #32]
  2d1f80:	f7ac ec90 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1f84:	990a      	ldr	r1, [sp, #40]
  2d1f86:	1c05      	adds	r5, r0, #0
  2d1f88:	9800      	ldr	r0, [sp, #0]
  2d1f8a:	f7ac ec8c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1f8e:	1c01      	adds	r1, r0, #0
  2d1f90:	1c28      	adds	r0, r5, #0
  2d1f92:	f7ad e8fc 	blx	27f18c <_stack+0x1ff18c>
  2d1f96:	1c01      	adds	r1, r0, #0
  2d1f98:	1c38      	adds	r0, r7, #0
  2d1f9a:	f7ac ec84 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1f9e:	1c21      	adds	r1, r4, #0
  2d1fa0:	f7ad e8f4 	blx	27f18c <_stack+0x1ff18c>
  2d1fa4:	4649      	mov	r1, r9
  2d1fa6:	4682      	mov	sl, r0
  2d1fa8:	9809      	ldr	r0, [sp, #36]
  2d1faa:	f7ac ec7c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1fae:	9911      	ldr	r1, [sp, #68]
  2d1fb0:	1c05      	adds	r5, r0, #0
  2d1fb2:	9805      	ldr	r0, [sp, #20]
  2d1fb4:	f7ac ec76 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1fb8:	1c01      	adds	r1, r0, #0
  2d1fba:	1c28      	adds	r0, r5, #0
  2d1fbc:	f7ad e8e6 	blx	27f18c <_stack+0x1ff18c>
  2d1fc0:	9910      	ldr	r1, [sp, #64]
  2d1fc2:	1c07      	adds	r7, r0, #0
  2d1fc4:	4648      	mov	r0, r9
  2d1fc6:	f7ac ec6e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1fca:	9905      	ldr	r1, [sp, #20]
  2d1fcc:	1c05      	adds	r5, r0, #0
  2d1fce:	9800      	ldr	r0, [sp, #0]
  2d1fd0:	f7ac ec68 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1fd4:	1c01      	adds	r1, r0, #0
  2d1fd6:	1c28      	adds	r0, r5, #0
  2d1fd8:	f7ad e8d8 	blx	27f18c <_stack+0x1ff18c>
  2d1fdc:	1c01      	adds	r1, r0, #0
  2d1fde:	1c38      	adds	r0, r7, #0
  2d1fe0:	f7ac ec60 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1fe4:	1c21      	adds	r1, r4, #0
  2d1fe6:	f7ad e8d2 	blx	27f18c <_stack+0x1ff18c>
  2d1fea:	9910      	ldr	r1, [sp, #64]
  2d1fec:	1c05      	adds	r5, r0, #0
  2d1fee:	9809      	ldr	r0, [sp, #36]
  2d1ff0:	f7ac ec58 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1ff4:	990a      	ldr	r1, [sp, #40]
  2d1ff6:	1c07      	adds	r7, r0, #0
  2d1ff8:	9811      	ldr	r0, [sp, #68]
  2d1ffa:	f7ac ec54 	blx	27e8a4 <_stack+0x1fe8a4>
  2d1ffe:	1c01      	adds	r1, r0, #0
  2d2000:	1c38      	adds	r0, r7, #0
  2d2002:	f7ad e8c4 	blx	27f18c <_stack+0x1ff18c>
  2d2006:	9908      	ldr	r1, [sp, #32]
  2d2008:	4680      	mov	r8, r0
  2d200a:	9810      	ldr	r0, [sp, #64]
  2d200c:	f7ac ec4a 	blx	27e8a4 <_stack+0x1fe8a4>
  2d2010:	9911      	ldr	r1, [sp, #68]
  2d2012:	1c07      	adds	r7, r0, #0
  2d2014:	9800      	ldr	r0, [sp, #0]
  2d2016:	f7ac ec46 	blx	27e8a4 <_stack+0x1fe8a4>
  2d201a:	1c01      	adds	r1, r0, #0
  2d201c:	1c38      	adds	r0, r7, #0
  2d201e:	f7ad e8b6 	blx	27f18c <_stack+0x1ff18c>
  2d2022:	1c01      	adds	r1, r0, #0
  2d2024:	4640      	mov	r0, r8
  2d2026:	f7ac ec3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d202a:	1c21      	adds	r1, r4, #0
  2d202c:	f7ad e8ae 	blx	27f18c <_stack+0x1ff18c>
  2d2030:	49c3      	ldr	r1, [pc, #780]	(2d2340 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd24>)
  2d2032:	1c04      	adds	r4, r0, #0
  2d2034:	4650      	mov	r0, sl
  2d2036:	f7ac edd4 	blx	27ebe0 <_stack+0x1febe0>
  2d203a:	2800      	cmp	r0, #0
  2d203c:	d100      	bne.n	2d2040 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa24>
  2d203e:	e189      	b.n	2d2354 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd38>
  2d2040:	1c28      	adds	r0, r5, #0
  2d2042:	49c0      	ldr	r1, [pc, #768]	(2d2344 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd28>)
  2d2044:	f7ac edcc 	blx	27ebe0 <_stack+0x1febe0>
  2d2048:	2800      	cmp	r0, #0
  2d204a:	d000      	beq.n	2d204e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa32>
  2d204c:	e0a1      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d204e:	1c20      	adds	r0, r4, #0
  2d2050:	49bc      	ldr	r1, [pc, #752]	(2d2344 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd28>)
  2d2052:	f7ac edc6 	blx	27ebe0 <_stack+0x1febe0>
  2d2056:	2800      	cmp	r0, #0
  2d2058:	d000      	beq.n	2d205c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa40>
  2d205a:	e09a      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d205c:	9a09      	ldr	r2, [sp, #36]
  2d205e:	9b00      	ldr	r3, [sp, #0]
  2d2060:	9923      	ldr	r1, [sp, #140]
  2d2062:	4658      	mov	r0, fp
  2d2064:	9c15      	ldr	r4, [sp, #84]
  2d2066:	4db8      	ldr	r5, [pc, #736]	(2d2348 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd2c>)
  2d2068:	42ac      	cmp	r4, r5
  2d206a:	d100      	bne.n	2d206e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa52>
  2d206c:	e095      	b.n	2d219a <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb7e>
  2d206e:	9107      	str	r1, [sp, #28]
  2d2070:	9936      	ldr	r1, [sp, #216]
  2d2072:	9001      	str	r0, [sp, #4]
  2d2074:	9835      	ldr	r0, [sp, #212]
  2d2076:	9c05      	ldr	r4, [sp, #20]
  2d2078:	9202      	str	r2, [sp, #8]
  2d207a:	468a      	mov	sl, r1
  2d207c:	9a0b      	ldr	r2, [sp, #44]
  2d207e:	9915      	ldr	r1, [sp, #84]
  2d2080:	464d      	mov	r5, r9
  2d2082:	4680      	mov	r8, r0
  2d2084:	4648      	mov	r0, r9
  2d2086:	9506      	str	r5, [sp, #24]
  2d2088:	9f37      	ldr	r7, [sp, #220]
  2d208a:	9d34      	ldr	r5, [sp, #208]
  2d208c:	9223      	str	r2, [sp, #140]
  2d208e:	9400      	str	r4, [sp, #0]
  2d2090:	9305      	str	r3, [sp, #20]
  2d2092:	9009      	str	r0, [sp, #36]
  2d2094:	9104      	str	r1, [sp, #16]
  2d2096:	e181      	b.n	2d239c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd80>
  2d2098:	9809      	ldr	r0, [sp, #36]
  2d209a:	4649      	mov	r1, r9
  2d209c:	f7ac ea70 	blx	27e580 <_stack+0x1fe580>
  2d20a0:	2800      	cmp	r0, #0
  2d20a2:	d01e      	beq.n	2d20e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xac6>
  2d20a4:	9800      	ldr	r0, [sp, #0]
  2d20a6:	9905      	ldr	r1, [sp, #20]
  2d20a8:	f7ac ea6a 	blx	27e580 <_stack+0x1fe580>
  2d20ac:	2800      	cmp	r0, #0
  2d20ae:	d018      	beq.n	2d20e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xac6>
  2d20b0:	9823      	ldr	r0, [sp, #140]
  2d20b2:	990b      	ldr	r1, [sp, #44]
  2d20b4:	f7ac ea64 	blx	27e580 <_stack+0x1fe580>
  2d20b8:	2800      	cmp	r0, #0
  2d20ba:	d012      	beq.n	2d20e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xac6>
  2d20bc:	9810      	ldr	r0, [sp, #64]
  2d20be:	4641      	mov	r1, r8
  2d20c0:	f7ac ea5e 	blx	27e580 <_stack+0x1fe580>
  2d20c4:	2800      	cmp	r0, #0
  2d20c6:	d00c      	beq.n	2d20e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xac6>
  2d20c8:	9811      	ldr	r0, [sp, #68]
  2d20ca:	4651      	mov	r1, sl
  2d20cc:	f7ac ea58 	blx	27e580 <_stack+0x1fe580>
  2d20d0:	2800      	cmp	r0, #0
  2d20d2:	d006      	beq.n	2d20e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xac6>
  2d20d4:	9812      	ldr	r0, [sp, #72]
  2d20d6:	1c21      	adds	r1, r4, #0
  2d20d8:	f7ac ea52 	blx	27e580 <_stack+0x1fe580>
  2d20dc:	2800      	cmp	r0, #0
  2d20de:	d000      	beq.n	2d20e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xac6>
  2d20e0:	e6de      	b.n	2d1ea0 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x884>
  2d20e2:	9810      	ldr	r0, [sp, #64]
  2d20e4:	9909      	ldr	r1, [sp, #36]
  2d20e6:	f7ac ea4c 	blx	27e580 <_stack+0x1fe580>
  2d20ea:	2800      	cmp	r0, #0
  2d20ec:	d079      	beq.n	2d21e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbc6>
  2d20ee:	9811      	ldr	r0, [sp, #68]
  2d20f0:	9900      	ldr	r1, [sp, #0]
  2d20f2:	f7ac ea46 	blx	27e580 <_stack+0x1fe580>
  2d20f6:	2800      	cmp	r0, #0
  2d20f8:	d073      	beq.n	2d21e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbc6>
  2d20fa:	9812      	ldr	r0, [sp, #72]
  2d20fc:	9923      	ldr	r1, [sp, #140]
  2d20fe:	f7ac ea40 	blx	27e580 <_stack+0x1fe580>
  2d2102:	2800      	cmp	r0, #0
  2d2104:	d06d      	beq.n	2d21e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbc6>
  2d2106:	9808      	ldr	r0, [sp, #32]
  2d2108:	9924      	ldr	r1, [sp, #144]
  2d210a:	f7ac ea3a 	blx	27e580 <_stack+0x1fe580>
  2d210e:	2800      	cmp	r0, #0
  2d2110:	d067      	beq.n	2d21e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbc6>
  2d2112:	9828      	ldr	r0, [sp, #160]
  2d2114:	990a      	ldr	r1, [sp, #40]
  2d2116:	f7ac ea34 	blx	27e580 <_stack+0x1fe580>
  2d211a:	2800      	cmp	r0, #0
  2d211c:	d061      	beq.n	2d21e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbc6>
  2d211e:	9829      	ldr	r0, [sp, #164]
  2d2120:	9917      	ldr	r1, [sp, #92]
  2d2122:	f7ac ea2e 	blx	27e580 <_stack+0x1fe580>
  2d2126:	2800      	cmp	r0, #0
  2d2128:	d05b      	beq.n	2d21e2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbc6>
  2d212a:	9931      	ldr	r1, [sp, #196]
  2d212c:	4640      	mov	r0, r8
  2d212e:	f7ac ebba 	blx	27e8a4 <_stack+0x1fe8a4>
  2d2132:	9b30      	ldr	r3, [sp, #192]
  2d2134:	6018      	str	r0, [r3, #0]
  2d2136:	9932      	ldr	r1, [sp, #200]
  2d2138:	4650      	mov	r0, sl
  2d213a:	f7ac ebb4 	blx	27e8a4 <_stack+0x1fe8a4>
  2d213e:	9d30      	ldr	r5, [sp, #192]
  2d2140:	6068      	str	r0, [r5, #4]
  2d2142:	9933      	ldr	r1, [sp, #204]
  2d2144:	1c20      	adds	r0, r4, #0
  2d2146:	f7ac ebae 	blx	27e8a4 <_stack+0x1fe8a4>
  2d214a:	60a8      	str	r0, [r5, #8]
  2d214c:	9830      	ldr	r0, [sp, #192]
  2d214e:	f7bd fe93 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2d2152:	9a0f      	ldr	r2, [sp, #60]
  2d2154:	1c05      	adds	r5, r0, #0
  2d2156:	6800      	ldr	r0, [r0, #0]
  2d2158:	6811      	ldr	r1, [r2, #0]
  2d215a:	f7ad e818 	blx	27f18c <_stack+0x1ff18c>
  2d215e:	9b0f      	ldr	r3, [sp, #60]
  2d2160:	1c07      	adds	r7, r0, #0
  2d2162:	6868      	ldr	r0, [r5, #4]
  2d2164:	6859      	ldr	r1, [r3, #4]
  2d2166:	f7ad e812 	blx	27f18c <_stack+0x1ff18c>
  2d216a:	1c01      	adds	r1, r0, #0
  2d216c:	1c38      	adds	r0, r7, #0
  2d216e:	f7ac ef36 	blx	27efdc <_stack+0x1fefdc>
  2d2172:	1c07      	adds	r7, r0, #0
  2d2174:	68a8      	ldr	r0, [r5, #8]
  2d2176:	9d0f      	ldr	r5, [sp, #60]
  2d2178:	68a9      	ldr	r1, [r5, #8]
  2d217a:	f7ad e808 	blx	27f18c <_stack+0x1ff18c>
  2d217e:	1c01      	adds	r1, r0, #0
  2d2180:	1c38      	adds	r0, r7, #0
  2d2182:	f7ac ef2c 	blx	27efdc <_stack+0x1fefdc>
  2d2186:	4971      	ldr	r1, [pc, #452]	(2d234c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd30>)
  2d2188:	1c05      	adds	r5, r0, #0
  2d218a:	f7ac eb56 	blx	27e838 <_stack+0x1fe838>
  2d218e:	2800      	cmp	r0, #0
  2d2190:	d118      	bne.n	2d21c4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xba8>
  2d2192:	9b05      	ldr	r3, [sp, #20]
  2d2194:	990b      	ldr	r1, [sp, #44]
  2d2196:	9815      	ldr	r0, [sp, #84]
  2d2198:	464a      	mov	r2, r9
  2d219a:	9c21      	ldr	r4, [sp, #132]
  2d219c:	9d20      	ldr	r5, [sp, #128]
  2d219e:	3406      	adds	r4, #6
  2d21a0:	9421      	str	r4, [sp, #132]
  2d21a2:	9c1f      	ldr	r4, [sp, #124]
  2d21a4:	3506      	adds	r5, #6
  2d21a6:	9520      	str	r5, [sp, #128]
  2d21a8:	3406      	adds	r4, #6
  2d21aa:	9d1e      	ldr	r5, [sp, #120]
  2d21ac:	941f      	str	r4, [sp, #124]
  2d21ae:	9c14      	ldr	r4, [sp, #80]
  2d21b0:	3501      	adds	r5, #1
  2d21b2:	951e      	str	r5, [sp, #120]
  2d21b4:	42ac      	cmp	r4, r5
  2d21b6:	dc00      	bgt.n	2d21ba <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb9e>
  2d21b8:	e298      	b.n	2d26ec <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10d0>
  2d21ba:	4691      	mov	r9, r2
  2d21bc:	9305      	str	r3, [sp, #20]
  2d21be:	910b      	str	r1, [sp, #44]
  2d21c0:	9015      	str	r0, [sp, #84]
  2d21c2:	e527      	b.n	2d1c14 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x5f8>
  2d21c4:	1c28      	adds	r0, r5, #0
  2d21c6:	4962      	ldr	r1, [pc, #392]	(2d2350 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd34>)
  2d21c8:	f7ac ed0a 	blx	27ebe0 <_stack+0x1febe0>
  2d21cc:	2800      	cmp	r0, #0
  2d21ce:	d0e0      	beq.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d21d0:	9825      	ldr	r0, [sp, #148]
  2d21d2:	4642      	mov	r2, r8
  2d21d4:	4655      	mov	r5, sl
  2d21d6:	8800      	ldrh	r0, [r0, #0]
  2d21d8:	9209      	str	r2, [sp, #36]
  2d21da:	9500      	str	r5, [sp, #0]
  2d21dc:	4683      	mov	fp, r0
  2d21de:	9423      	str	r4, [sp, #140]
  2d21e0:	e6a2      	b.n	2d1f28 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x90c>
  2d21e2:	9810      	ldr	r0, [sp, #64]
  2d21e4:	9924      	ldr	r1, [sp, #144]
  2d21e6:	f7ac e9cc 	blx	27e580 <_stack+0x1fe580>
  2d21ea:	2800      	cmp	r0, #0
  2d21ec:	d011      	beq.n	2d2212 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbf6>
  2d21ee:	9811      	ldr	r0, [sp, #68]
  2d21f0:	9928      	ldr	r1, [sp, #160]
  2d21f2:	f7ac e9c6 	blx	27e580 <_stack+0x1fe580>
  2d21f6:	2800      	cmp	r0, #0
  2d21f8:	d00b      	beq.n	2d2212 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbf6>
  2d21fa:	9812      	ldr	r0, [sp, #72]
  2d21fc:	9929      	ldr	r1, [sp, #164]
  2d21fe:	f7ac e9c0 	blx	27e580 <_stack+0x1fe580>
  2d2202:	2800      	cmp	r0, #0
  2d2204:	d005      	beq.n	2d2212 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbf6>
  2d2206:	9808      	ldr	r0, [sp, #32]
  2d2208:	9909      	ldr	r1, [sp, #36]
  2d220a:	f7ac e9ba 	blx	27e580 <_stack+0x1fe580>
  2d220e:	2800      	cmp	r0, #0
  2d2210:	d17a      	bne.n	2d2308 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xcec>
  2d2212:	9808      	ldr	r0, [sp, #32]
  2d2214:	9924      	ldr	r1, [sp, #144]
  2d2216:	f7ac e9b4 	blx	27e580 <_stack+0x1fe580>
  2d221a:	2800      	cmp	r0, #0
  2d221c:	d011      	beq.n	2d2242 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xc26>
  2d221e:	9828      	ldr	r0, [sp, #160]
  2d2220:	990a      	ldr	r1, [sp, #40]
  2d2222:	f7ac e9ae 	blx	27e580 <_stack+0x1fe580>
  2d2226:	2800      	cmp	r0, #0
  2d2228:	d00b      	beq.n	2d2242 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xc26>
  2d222a:	9829      	ldr	r0, [sp, #164]
  2d222c:	9917      	ldr	r1, [sp, #92]
  2d222e:	f7ac e9a8 	blx	27e580 <_stack+0x1fe580>
  2d2232:	2800      	cmp	r0, #0
  2d2234:	d005      	beq.n	2d2242 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xc26>
  2d2236:	4640      	mov	r0, r8
  2d2238:	4649      	mov	r1, r9
  2d223a:	f7ac e9a2 	blx	27e580 <_stack+0x1fe580>
  2d223e:	2800      	cmp	r0, #0
  2d2240:	d171      	bne.n	2d2326 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd0a>
  2d2242:	9808      	ldr	r0, [sp, #32]
  2d2244:	4641      	mov	r1, r8
  2d2246:	f7ac e99c 	blx	27e580 <_stack+0x1fe580>
  2d224a:	2800      	cmp	r0, #0
  2d224c:	d0a1      	beq.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d224e:	4650      	mov	r0, sl
  2d2250:	990a      	ldr	r1, [sp, #40]
  2d2252:	f7ac e996 	blx	27e580 <_stack+0x1fe580>
  2d2256:	2800      	cmp	r0, #0
  2d2258:	d09b      	beq.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d225a:	1c20      	adds	r0, r4, #0
  2d225c:	9917      	ldr	r1, [sp, #92]
  2d225e:	f7ac e990 	blx	27e580 <_stack+0x1fe580>
  2d2262:	2800      	cmp	r0, #0
  2d2264:	d095      	beq.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d2266:	9824      	ldr	r0, [sp, #144]
  2d2268:	4649      	mov	r1, r9
  2d226a:	f7ac e98a 	blx	27e580 <_stack+0x1fe580>
  2d226e:	2800      	cmp	r0, #0
  2d2270:	d08f      	beq.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d2272:	9828      	ldr	r0, [sp, #160]
  2d2274:	9905      	ldr	r1, [sp, #20]
  2d2276:	f7ac e984 	blx	27e580 <_stack+0x1fe580>
  2d227a:	2800      	cmp	r0, #0
  2d227c:	d089      	beq.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d227e:	9829      	ldr	r0, [sp, #164]
  2d2280:	990b      	ldr	r1, [sp, #44]
  2d2282:	f7ac e97e 	blx	27e580 <_stack+0x1fe580>
  2d2286:	2800      	cmp	r0, #0
  2d2288:	d083      	beq.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d228a:	9931      	ldr	r1, [sp, #196]
  2d228c:	9809      	ldr	r0, [sp, #36]
  2d228e:	f7ac eb0a 	blx	27e8a4 <_stack+0x1fe8a4>
  2d2292:	9932      	ldr	r1, [sp, #200]
  2d2294:	9049      	str	r0, [sp, #292]
  2d2296:	9800      	ldr	r0, [sp, #0]
  2d2298:	f7ac eb04 	blx	27e8a4 <_stack+0x1fe8a4>
  2d229c:	ac49      	add	r4, sp, #292
  2d229e:	6060      	str	r0, [r4, #4]
  2d22a0:	9933      	ldr	r1, [sp, #204]
  2d22a2:	9823      	ldr	r0, [sp, #140]
  2d22a4:	f7ac eafe 	blx	27e8a4 <_stack+0x1fe8a4>
  2d22a8:	60a0      	str	r0, [r4, #8]
  2d22aa:	1c20      	adds	r0, r4, #0
  2d22ac:	f7bd fde4 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2d22b0:	9a0f      	ldr	r2, [sp, #60]
  2d22b2:	1c04      	adds	r4, r0, #0
  2d22b4:	6800      	ldr	r0, [r0, #0]
  2d22b6:	6811      	ldr	r1, [r2, #0]
  2d22b8:	f7ac ef68 	blx	27f18c <_stack+0x1ff18c>
  2d22bc:	9b0f      	ldr	r3, [sp, #60]
  2d22be:	1c05      	adds	r5, r0, #0
  2d22c0:	6860      	ldr	r0, [r4, #4]
  2d22c2:	6859      	ldr	r1, [r3, #4]
  2d22c4:	f7ac ef62 	blx	27f18c <_stack+0x1ff18c>
  2d22c8:	1c01      	adds	r1, r0, #0
  2d22ca:	1c28      	adds	r0, r5, #0
  2d22cc:	f7ac ee86 	blx	27efdc <_stack+0x1fefdc>
  2d22d0:	1c05      	adds	r5, r0, #0
  2d22d2:	68a0      	ldr	r0, [r4, #8]
  2d22d4:	9c0f      	ldr	r4, [sp, #60]
  2d22d6:	68a1      	ldr	r1, [r4, #8]
  2d22d8:	f7ac ef58 	blx	27f18c <_stack+0x1ff18c>
  2d22dc:	1c01      	adds	r1, r0, #0
  2d22de:	1c28      	adds	r0, r5, #0
  2d22e0:	f7ac ee7c 	blx	27efdc <_stack+0x1fefdc>
  2d22e4:	4919      	ldr	r1, [pc, #100]	(2d234c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd30>)
  2d22e6:	1c04      	adds	r4, r0, #0
  2d22e8:	f7ac eaa6 	blx	27e838 <_stack+0x1fe838>
  2d22ec:	2800      	cmp	r0, #0
  2d22ee:	d100      	bne.n	2d22f2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xcd6>
  2d22f0:	e74f      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d22f2:	1c20      	adds	r0, r4, #0
  2d22f4:	4916      	ldr	r1, [pc, #88]	(2d2350 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd34>)
  2d22f6:	f7ac ec74 	blx	27ebe0 <_stack+0x1febe0>
  2d22fa:	2800      	cmp	r0, #0
  2d22fc:	d100      	bne.n	2d2300 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xce4>
  2d22fe:	e748      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d2300:	9d27      	ldr	r5, [sp, #156]
  2d2302:	882d      	ldrh	r5, [r5, #0]
  2d2304:	46ab      	mov	fp, r5
  2d2306:	e60f      	b.n	2d1f28 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x90c>
  2d2308:	9800      	ldr	r0, [sp, #0]
  2d230a:	990a      	ldr	r1, [sp, #40]
  2d230c:	f7ac e938 	blx	27e580 <_stack+0x1fe580>
  2d2310:	2800      	cmp	r0, #0
  2d2312:	d100      	bne.n	2d2316 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xcfa>
  2d2314:	e77d      	b.n	2d2212 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbf6>
  2d2316:	9823      	ldr	r0, [sp, #140]
  2d2318:	9917      	ldr	r1, [sp, #92]
  2d231a:	f7ac e932 	blx	27e580 <_stack+0x1fe580>
  2d231e:	2800      	cmp	r0, #0
  2d2320:	d100      	bne.n	2d2324 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd08>
  2d2322:	e776      	b.n	2d2212 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xbf6>
  2d2324:	e701      	b.n	2d212a <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb0e>
  2d2326:	4650      	mov	r0, sl
  2d2328:	9905      	ldr	r1, [sp, #20]
  2d232a:	f7ac e92a 	blx	27e580 <_stack+0x1fe580>
  2d232e:	2800      	cmp	r0, #0
  2d2330:	d087      	beq.n	2d2242 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xc26>
  2d2332:	1c20      	adds	r0, r4, #0
  2d2334:	990b      	ldr	r1, [sp, #44]
  2d2336:	f7ac e924 	blx	27e580 <_stack+0x1fe580>
  2d233a:	2800      	cmp	r0, #0
  2d233c:	d1a5      	bne.n	2d228a <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xc6e>
  2d233e:	e780      	b.n	2d2242 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xc26>
  2d2340:	bc23d70a 	.word	0xbc23d70a
  2d2344:	3c23d70a 	.word	0x3c23d70a
  2d2348:	0000ffff 	.word	0x0000ffff
  2d234c:	bd4ccccd 	.word	0xbd4ccccd
  2d2350:	3d4ccccd 	.word	0x3d4ccccd
  2d2354:	1c28      	adds	r0, r5, #0
  2d2356:	49de      	ldr	r1, [pc, #888]	(2d26d0 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10b4>)
  2d2358:	f7ac ec42 	blx	27ebe0 <_stack+0x1febe0>
  2d235c:	2800      	cmp	r0, #0
  2d235e:	d100      	bne.n	2d2362 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd46>
  2d2360:	e143      	b.n	2d25ea <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xfce>
  2d2362:	4650      	mov	r0, sl
  2d2364:	49db      	ldr	r1, [pc, #876]	(2d26d4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10b8>)
  2d2366:	f7ac ec3c 	blx	27ebe0 <_stack+0x1febe0>
  2d236a:	2800      	cmp	r0, #0
  2d236c:	d000      	beq.n	2d2370 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd54>
  2d236e:	e710      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d2370:	1c20      	adds	r0, r4, #0
  2d2372:	49d8      	ldr	r1, [pc, #864]	(2d26d4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10b8>)
  2d2374:	f7ac ec34 	blx	27ebe0 <_stack+0x1febe0>
  2d2378:	2800      	cmp	r0, #0
  2d237a:	d000      	beq.n	2d237e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd62>
  2d237c:	e709      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d237e:	464a      	mov	r2, r9
  2d2380:	465b      	mov	r3, fp
  2d2382:	9206      	str	r2, [sp, #24]
  2d2384:	9304      	str	r3, [sp, #16]
  2d2386:	9835      	ldr	r0, [sp, #212]
  2d2388:	9936      	ldr	r1, [sp, #216]
  2d238a:	9202      	str	r2, [sp, #8]
  2d238c:	9b15      	ldr	r3, [sp, #84]
  2d238e:	9a0b      	ldr	r2, [sp, #44]
  2d2390:	9d34      	ldr	r5, [sp, #208]
  2d2392:	9f37      	ldr	r7, [sp, #220]
  2d2394:	4680      	mov	r8, r0
  2d2396:	468a      	mov	sl, r1
  2d2398:	9207      	str	r2, [sp, #28]
  2d239a:	9301      	str	r3, [sp, #4]
  2d239c:	9a16      	ldr	r2, [sp, #88]
  2d239e:	9b2b      	ldr	r3, [sp, #172]
  2d23a0:	429a      	cmp	r2, r3
  2d23a2:	d100      	bne.n	2d23a6 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd8a>
  2d23a4:	e286      	b.n	2d28b4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1298>
  2d23a6:	9c1e      	ldr	r4, [sp, #120]
  2d23a8:	c210      	stmia	r2!, {r4}
  2d23aa:	9216      	str	r2, [sp, #88]
  2d23ac:	4668      	mov	r0, sp
  2d23ae:	3015      	adds	r0, #21
  2d23b0:	30ff      	adds	r0, #255
  2d23b2:	ac39      	add	r4, sp, #228
  2d23b4:	1c23      	adds	r3, r4, #0
  2d23b6:	900d      	str	r0, [sp, #52]
  2d23b8:	1c02      	adds	r2, r0, #0
  2d23ba:	2000      	movs	r0, #0
  2d23bc:	6018      	str	r0, [r3, #0]
  2d23be:	6058      	str	r0, [r3, #4]
  2d23c0:	6098      	str	r0, [r3, #8]
  2d23c2:	330c      	adds	r3, #12
  2d23c4:	429a      	cmp	r2, r3
  2d23c6:	d1f8      	bne.n	2d23ba <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd9e>
  2d23c8:	9910      	ldr	r1, [sp, #64]
  2d23ca:	9808      	ldr	r0, [sp, #32]
  2d23cc:	f7ac ea6a 	blx	27e8a4 <_stack+0x1fe8a4>
  2d23d0:	9911      	ldr	r1, [sp, #68]
  2d23d2:	1c07      	adds	r7, r0, #0
  2d23d4:	980a      	ldr	r0, [sp, #40]
  2d23d6:	f7ac ea66 	blx	27e8a4 <_stack+0x1fe8a4>
  2d23da:	9912      	ldr	r1, [sp, #72]
  2d23dc:	4681      	mov	r9, r0
  2d23de:	9817      	ldr	r0, [sp, #92]
  2d23e0:	f7ac ea60 	blx	27e8a4 <_stack+0x1fe8a4>
  2d23e4:	4649      	mov	r1, r9
  2d23e6:	6027      	str	r7, [r4, #0]
  2d23e8:	6061      	str	r1, [r4, #4]
  2d23ea:	60a0      	str	r0, [r4, #8]
  2d23ec:	9908      	ldr	r1, [sp, #32]
  2d23ee:	4683      	mov	fp, r0
  2d23f0:	9802      	ldr	r0, [sp, #8]
  2d23f2:	f7ac ea58 	blx	27e8a4 <_stack+0x1fe8a4>
  2d23f6:	60e0      	str	r0, [r4, #12]
  2d23f8:	990a      	ldr	r1, [sp, #40]
  2d23fa:	9805      	ldr	r0, [sp, #20]
  2d23fc:	f7ac ea52 	blx	27e8a4 <_stack+0x1fe8a4>
  2d2400:	6120      	str	r0, [r4, #16]
  2d2402:	9917      	ldr	r1, [sp, #92]
  2d2404:	9807      	ldr	r0, [sp, #28]
  2d2406:	f7ac ea4e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d240a:	6160      	str	r0, [r4, #20]
  2d240c:	9902      	ldr	r1, [sp, #8]
  2d240e:	9809      	ldr	r0, [sp, #36]
  2d2410:	f7ac ea48 	blx	27e8a4 <_stack+0x1fe8a4>
  2d2414:	61a0      	str	r0, [r4, #24]
  2d2416:	9905      	ldr	r1, [sp, #20]
  2d2418:	9800      	ldr	r0, [sp, #0]
  2d241a:	f7ac ea44 	blx	27e8a4 <_stack+0x1fe8a4>
  2d241e:	61e0      	str	r0, [r4, #28]
  2d2420:	9907      	ldr	r1, [sp, #28]
  2d2422:	9823      	ldr	r0, [sp, #140]
  2d2424:	f7ac ea3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d2428:	6220      	str	r0, [r4, #32]
  2d242a:	9909      	ldr	r1, [sp, #36]
  2d242c:	9810      	ldr	r0, [sp, #64]
  2d242e:	f7ac ea3a 	blx	27e8a4 <_stack+0x1fe8a4>
  2d2432:	6260      	str	r0, [r4, #36]
  2d2434:	9900      	ldr	r1, [sp, #0]
  2d2436:	9811      	ldr	r0, [sp, #68]
  2d2438:	f7ac ea34 	blx	27e8a4 <_stack+0x1fe8a4>
  2d243c:	62a0      	str	r0, [r4, #40]
  2d243e:	9923      	ldr	r1, [sp, #140]
  2d2440:	9812      	ldr	r0, [sp, #72]
  2d2442:	f7ac ea30 	blx	27e8a4 <_stack+0x1fe8a4>
  2d2446:	1c39      	adds	r1, r7, #0
  2d2448:	62e0      	str	r0, [r4, #44]
  2d244a:	1c38      	adds	r0, r7, #0
  2d244c:	f7ac ee9e 	blx	27f18c <_stack+0x1ff18c>
  2d2450:	4649      	mov	r1, r9
  2d2452:	1c07      	adds	r7, r0, #0
  2d2454:	4648      	mov	r0, r9
  2d2456:	f7ac ee9a 	blx	27f18c <_stack+0x1ff18c>
  2d245a:	1c01      	adds	r1, r0, #0
  2d245c:	1c38      	adds	r0, r7, #0
  2d245e:	f7ac edbe 	blx	27efdc <_stack+0x1fefdc>
  2d2462:	4659      	mov	r1, fp
  2d2464:	1c07      	adds	r7, r0, #0
  2d2466:	4658      	mov	r0, fp
  2d2468:	f7ac ee90 	blx	27f18c <_stack+0x1ff18c>
  2d246c:	1c01      	adds	r1, r0, #0
  2d246e:	1c38      	adds	r0, r7, #0
  2d2470:	f7ac edb4 	blx	27efdc <_stack+0x1fefdc>
  2d2474:	f7ac ec32 	blx	27ecdc <_stack+0x1fecdc>
  2d2478:	f7ac e95a 	blx	27e730 <_stack+0x1fe730>
  2d247c:	f7ac eb92 	blx	27eba4 <_stack+0x1feba4>
  2d2480:	9a0d      	ldr	r2, [sp, #52]
  2d2482:	9005      	str	r0, [sp, #20]
  2d2484:	6010      	str	r0, [r2, #0]
  2d2486:	68e1      	ldr	r1, [r4, #12]
  2d2488:	6963      	ldr	r3, [r4, #20]
  2d248a:	6927      	ldr	r7, [r4, #16]
  2d248c:	1c08      	adds	r0, r1, #0
  2d248e:	469b      	mov	fp, r3
  2d2490:	f7ac ee7c 	blx	27f18c <_stack+0x1ff18c>
  2d2494:	1c39      	adds	r1, r7, #0
  2d2496:	4681      	mov	r9, r0
  2d2498:	1c38      	adds	r0, r7, #0
  2d249a:	f7ac ee78 	blx	27f18c <_stack+0x1ff18c>
  2d249e:	1c01      	adds	r1, r0, #0
  2d24a0:	4648      	mov	r0, r9
  2d24a2:	f7ac ed9c 	blx	27efdc <_stack+0x1fefdc>
  2d24a6:	4659      	mov	r1, fp
  2d24a8:	1c07      	adds	r7, r0, #0
  2d24aa:	4658      	mov	r0, fp
  2d24ac:	f7ac ee6e 	blx	27f18c <_stack+0x1ff18c>
  2d24b0:	1c01      	adds	r1, r0, #0
  2d24b2:	1c38      	adds	r0, r7, #0
  2d24b4:	f7ac ed92 	blx	27efdc <_stack+0x1fefdc>
  2d24b8:	f7ac ec10 	blx	27ecdc <_stack+0x1fecdc>
  2d24bc:	f7ac e938 	blx	27e730 <_stack+0x1fe730>
  2d24c0:	f7ac eb70 	blx	27eba4 <_stack+0x1feba4>
  2d24c4:	990d      	ldr	r1, [sp, #52]
  2d24c6:	9009      	str	r0, [sp, #36]
  2d24c8:	6048      	str	r0, [r1, #4]
  2d24ca:	69a1      	ldr	r1, [r4, #24]
  2d24cc:	6a22      	ldr	r2, [r4, #32]
  2d24ce:	69e7      	ldr	r7, [r4, #28]
  2d24d0:	1c08      	adds	r0, r1, #0
  2d24d2:	4693      	mov	fp, r2
  2d24d4:	f7ac ee5a 	blx	27f18c <_stack+0x1ff18c>
  2d24d8:	1c39      	adds	r1, r7, #0
  2d24da:	4681      	mov	r9, r0
  2d24dc:	1c38      	adds	r0, r7, #0
  2d24de:	f7ac ee56 	blx	27f18c <_stack+0x1ff18c>
  2d24e2:	1c01      	adds	r1, r0, #0
  2d24e4:	4648      	mov	r0, r9
  2d24e6:	f7ac ed7a 	blx	27efdc <_stack+0x1fefdc>
  2d24ea:	4659      	mov	r1, fp
  2d24ec:	1c07      	adds	r7, r0, #0
  2d24ee:	4658      	mov	r0, fp
  2d24f0:	f7ac ee4c 	blx	27f18c <_stack+0x1ff18c>
  2d24f4:	1c01      	adds	r1, r0, #0
  2d24f6:	1c38      	adds	r0, r7, #0
  2d24f8:	f7ac ed70 	blx	27efdc <_stack+0x1fefdc>
  2d24fc:	f7ac ebee 	blx	27ecdc <_stack+0x1fecdc>
  2d2500:	f7ac e916 	blx	27e730 <_stack+0x1fe730>
  2d2504:	f7ac eb4e 	blx	27eba4 <_stack+0x1feba4>
  2d2508:	9b0d      	ldr	r3, [sp, #52]
  2d250a:	6098      	str	r0, [r3, #8]
  2d250c:	6a61      	ldr	r1, [r4, #36]
  2d250e:	6ae0      	ldr	r0, [r4, #44]
  2d2510:	6aa7      	ldr	r7, [r4, #40]
  2d2512:	4683      	mov	fp, r0
  2d2514:	1c08      	adds	r0, r1, #0
  2d2516:	f7ac ee3a 	blx	27f18c <_stack+0x1ff18c>
  2d251a:	1c39      	adds	r1, r7, #0
  2d251c:	4681      	mov	r9, r0
  2d251e:	1c38      	adds	r0, r7, #0
  2d2520:	f7ac ee34 	blx	27f18c <_stack+0x1ff18c>
  2d2524:	1c01      	adds	r1, r0, #0
  2d2526:	4648      	mov	r0, r9
  2d2528:	f7ac ed58 	blx	27efdc <_stack+0x1fefdc>
  2d252c:	4659      	mov	r1, fp
  2d252e:	1c07      	adds	r7, r0, #0
  2d2530:	4658      	mov	r0, fp
  2d2532:	f7ac ee2c 	blx	27f18c <_stack+0x1ff18c>
  2d2536:	1c01      	adds	r1, r0, #0
  2d2538:	1c38      	adds	r0, r7, #0
  2d253a:	f7ac ed50 	blx	27efdc <_stack+0x1fefdc>
  2d253e:	f7ac ebce 	blx	27ecdc <_stack+0x1fecdc>
  2d2542:	f7ac e8f6 	blx	27e730 <_stack+0x1fe730>
  2d2546:	f7ac eb2e 	blx	27eba4 <_stack+0x1feba4>
  2d254a:	990d      	ldr	r1, [sp, #52]
  2d254c:	2201      	movs	r2, #1
  2d254e:	46ab      	mov	fp, r5
  2d2550:	60c8      	str	r0, [r1, #12]
  2d2552:	1c27      	adds	r7, r4, #0
  2d2554:	1c15      	adds	r5, r2, #0
  2d2556:	46b1      	mov	r9, r6
  2d2558:	2303      	movs	r3, #3
  2d255a:	402b      	ands	r3, r5
  2d255c:	005e      	lsls	r6, r3, #1
  2d255e:	18f6      	adds	r6, r6, r3
  2d2560:	9500      	str	r5, [sp, #0]
  2d2562:	00b6      	lsls	r6, r6, #2
  2d2564:	59a1      	ldr	r1, [r4, r6]
  2d2566:	6838      	ldr	r0, [r7, #0]
  2d2568:	f7ac ee10 	blx	27f18c <_stack+0x1ff18c>
  2d256c:	19a6      	adds	r6, r4, r6
  2d256e:	9006      	str	r0, [sp, #24]
  2d2570:	6871      	ldr	r1, [r6, #4]
  2d2572:	6878      	ldr	r0, [r7, #4]
  2d2574:	f7ac ee0a 	blx	27f18c <_stack+0x1ff18c>
  2d2578:	1c01      	adds	r1, r0, #0
  2d257a:	9806      	ldr	r0, [sp, #24]
  2d257c:	f7ac ed2e 	blx	27efdc <_stack+0x1fefdc>
  2d2580:	9006      	str	r0, [sp, #24]
  2d2582:	68b1      	ldr	r1, [r6, #8]
  2d2584:	68b8      	ldr	r0, [r7, #8]
  2d2586:	f7ac ee02 	blx	27f18c <_stack+0x1ff18c>
  2d258a:	1c01      	adds	r1, r0, #0
  2d258c:	9806      	ldr	r0, [sp, #24]
  2d258e:	f7ac ed26 	blx	27efdc <_stack+0x1fefdc>
  2d2592:	9909      	ldr	r1, [sp, #36]
  2d2594:	1c06      	adds	r6, r0, #0
  2d2596:	9805      	ldr	r0, [sp, #20]
  2d2598:	f7ac edf8 	blx	27f18c <_stack+0x1ff18c>
  2d259c:	1c01      	adds	r1, r0, #0
  2d259e:	1c30      	adds	r0, r6, #0
  2d25a0:	f7ac ed88 	blx	27f0b4 <_stack+0x1ff0b4>
  2d25a4:	f7ac e996 	blx	27e8d4 <_stack+0x1fe8d4>
  2d25a8:	494b      	ldr	r1, [pc, #300]	(2d26d8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10bc>)
  2d25aa:	f7ac edf0 	blx	27f18c <_stack+0x1ff18c>
  2d25ae:	2180      	movs	r1, #128
  2d25b0:	05c9      	lsls	r1, r1, #23
  2d25b2:	1c06      	adds	r6, r0, #0
  2d25b4:	f7ac ec0a 	blx	27edcc <_stack+0x1fedcc>
  2d25b8:	2800      	cmp	r0, #0
  2d25ba:	d000      	beq.n	2d25be <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xfa2>
  2d25bc:	e176      	b.n	2d28ac <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1290>
  2d25be:	1c30      	adds	r0, r6, #0
  2d25c0:	4946      	ldr	r1, [pc, #280]	(2d26dc <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10c0>)
  2d25c2:	f7ac e9dc 	blx	27e97c <_stack+0x1fe97c>
  2d25c6:	2800      	cmp	r0, #0
  2d25c8:	d000      	beq.n	2d25cc <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xfb0>
  2d25ca:	e16f      	b.n	2d28ac <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1290>
  2d25cc:	370c      	adds	r7, #12
  2d25ce:	2d04      	cmp	r5, #4
  2d25d0:	d02d      	beq.n	2d262e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1012>
  2d25d2:	9800      	ldr	r0, [sp, #0]
  2d25d4:	990d      	ldr	r1, [sp, #52]
  2d25d6:	3501      	adds	r5, #1
  2d25d8:	0083      	lsls	r3, r0, #2
  2d25da:	58cb      	ldr	r3, [r1, r3]
  2d25dc:	9305      	str	r3, [sp, #20]
  2d25de:	2303      	movs	r3, #3
  2d25e0:	402b      	ands	r3, r5
  2d25e2:	009b      	lsls	r3, r3, #2
  2d25e4:	58cb      	ldr	r3, [r1, r3]
  2d25e6:	9309      	str	r3, [sp, #36]
  2d25e8:	e7b6      	b.n	2d2558 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xf3c>
  2d25ea:	1c20      	adds	r0, r4, #0
  2d25ec:	4938      	ldr	r1, [pc, #224]	(2d26d0 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10b4>)
  2d25ee:	f7ac eaf8 	blx	27ebe0 <_stack+0x1febe0>
  2d25f2:	2800      	cmp	r0, #0
  2d25f4:	d100      	bne.n	2d25f8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xfdc>
  2d25f6:	e5cc      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d25f8:	1c28      	adds	r0, r5, #0
  2d25fa:	4936      	ldr	r1, [pc, #216]	(2d26d4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10b8>)
  2d25fc:	f7ac eaf0 	blx	27ebe0 <_stack+0x1febe0>
  2d2600:	2800      	cmp	r0, #0
  2d2602:	d000      	beq.n	2d2606 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xfea>
  2d2604:	e5c5      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d2606:	4650      	mov	r0, sl
  2d2608:	4932      	ldr	r1, [pc, #200]	(2d26d4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10b8>)
  2d260a:	f7ac eaea 	blx	27ebe0 <_stack+0x1febe0>
  2d260e:	2800      	cmp	r0, #0
  2d2610:	d000      	beq.n	2d2614 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xff8>
  2d2612:	e5be      	b.n	2d2192 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xb76>
  2d2614:	9c09      	ldr	r4, [sp, #36]
  2d2616:	9823      	ldr	r0, [sp, #140]
  2d2618:	9d00      	ldr	r5, [sp, #0]
  2d261a:	9a08      	ldr	r2, [sp, #32]
  2d261c:	9408      	str	r4, [sp, #32]
  2d261e:	465c      	mov	r4, fp
  2d2620:	9b0a      	ldr	r3, [sp, #40]
  2d2622:	9917      	ldr	r1, [sp, #92]
  2d2624:	950a      	str	r5, [sp, #40]
  2d2626:	9017      	str	r0, [sp, #92]
  2d2628:	9818      	ldr	r0, [sp, #96]
  2d262a:	9418      	str	r4, [sp, #96]
  2d262c:	e51a      	b.n	2d2064 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xa48>
  2d262e:	992a      	ldr	r1, [sp, #168]
  2d2630:	9c19      	ldr	r4, [sp, #100]
  2d2632:	9818      	ldr	r0, [sp, #96]
  2d2634:	040b      	lsls	r3, r1, #16
  2d2636:	0c1b      	lsrs	r3, r3, #16
  2d2638:	1ae2      	subs	r2, r4, r3
  2d263a:	0412      	lsls	r2, r2, #16
  2d263c:	0c12      	lsrs	r2, r2, #16
  2d263e:	9209      	str	r2, [sp, #36]
  2d2640:	9901      	ldr	r1, [sp, #4]
  2d2642:	9a04      	ldr	r2, [sp, #16]
  2d2644:	1ac4      	subs	r4, r0, r3
  2d2646:	1acf      	subs	r7, r1, r3
  2d2648:	1ad3      	subs	r3, r2, r3
  2d264a:	041b      	lsls	r3, r3, #16
  2d264c:	0424      	lsls	r4, r4, #16
  2d264e:	043f      	lsls	r7, r7, #16
  2d2650:	0c1b      	lsrs	r3, r3, #16
  2d2652:	464e      	mov	r6, r9
  2d2654:	465d      	mov	r5, fp
  2d2656:	0c24      	lsrs	r4, r4, #16
  2d2658:	0c3f      	lsrs	r7, r7, #16
  2d265a:	4699      	mov	r9, r3
  2d265c:	9b0f      	ldr	r3, [sp, #60]
  2d265e:	4920      	ldr	r1, [pc, #128]	(2d26e0 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10c4>)
  2d2660:	689b      	ldr	r3, [r3, #8]
  2d2662:	1c18      	adds	r0, r3, #0
  2d2664:	469b      	mov	fp, r3
  2d2666:	f7ac ebb2 	blx	27edcc <_stack+0x1fedcc>
  2d266a:	2800      	cmp	r0, #0
  2d266c:	d000      	beq.n	2d2670 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1054>
  2d266e:	e0e8      	b.n	2d2842 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1226>
  2d2670:	4658      	mov	r0, fp
  2d2672:	491c      	ldr	r1, [pc, #112]	(2d26e4 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10c8>)
  2d2674:	f7ac e982 	blx	27e97c <_stack+0x1fe97c>
  2d2678:	2800      	cmp	r0, #0
  2d267a:	d101      	bne.n	2d2680 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1064>
  2d267c:	f7ff f9ea 	bl	2d1a54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x438>
  2d2680:	2324      	movs	r3, #36
  2d2682:	4669      	mov	r1, sp
  2d2684:	5a59      	ldrh	r1, [r3, r1]
  2d2686:	aa55      	add	r2, sp, #340
  2d2688:	464b      	mov	r3, r9
  2d268a:	80d3      	strh	r3, [r2, #6]
  2d268c:	2301      	movs	r3, #1
  2d268e:	8011      	strh	r1, [r2, #0]
  2d2690:	8054      	strh	r4, [r2, #2]
  2d2692:	8097      	strh	r7, [r2, #4]
  2d2694:	7213      	strb	r3, [r2, #8]
  2d2696:	9c22      	ldr	r4, [sp, #136]
  2d2698:	68e1      	ldr	r1, [r4, #12]
  2d269a:	6923      	ldr	r3, [r4, #16]
  2d269c:	4299      	cmp	r1, r3
  2d269e:	d100      	bne.n	2d26a2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1086>
  2d26a0:	e125      	b.n	2d28ee <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x12d2>
  2d26a2:	1c08      	adds	r0, r1, #0
  2d26a4:	1c11      	adds	r1, r2, #0
  2d26a6:	2209      	movs	r2, #9
  2d26a8:	f7ac eb00 	blx	27ecac <_stack+0x1fecac>
  2d26ac:	68e3      	ldr	r3, [r4, #12]
  2d26ae:	330a      	adds	r3, #10
  2d26b0:	60e3      	str	r3, [r4, #12]
  2d26b2:	4b0d      	ldr	r3, [pc, #52]	(2d26e8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10cc>)
  2d26b4:	981b      	ldr	r0, [sp, #108]
  2d26b6:	18c3      	adds	r3, r0, r3
  2d26b8:	685a      	ldr	r2, [r3, #4]
  2d26ba:	3201      	adds	r2, #1
  2d26bc:	605a      	str	r2, [r3, #4]
  2d26be:	f7ff f9c9 	bl	2d1a54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x438>
  2d26c2:	6823      	ldr	r3, [r4, #0]
  2d26c4:	1c20      	adds	r0, r4, #0
  2d26c6:	6a5b      	ldr	r3, [r3, #36]
  2d26c8:	4798      	blx	r3
  2d26ca:	f7ff fa40 	bl	2d1b4e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x532>
  2d26ce:	46c0      	nop			(mov r8, r8)
  2d26d0:	bc23d70a 	.word	0xbc23d70a
  2d26d4:	3c23d70a 	.word	0x3c23d70a
  2d26d8:	42652ee0 	.word	0x42652ee0
  2d26dc:	43320000 	.word	0x43320000
  2d26e0:	be31d0d7 	.word	0xbe31d0d7
  2d26e4:	3e31d0d7 	.word	0x3e31d0d7
  2d26e8:	00431964 	.word	0x00431964
  2d26ec:	9a35      	ldr	r2, [sp, #212]
  2d26ee:	9b36      	ldr	r3, [sp, #216]
  2d26f0:	9d34      	ldr	r5, [sp, #208]
  2d26f2:	9001      	str	r0, [sp, #4]
  2d26f4:	4690      	mov	r8, r2
  2d26f6:	469a      	mov	sl, r3
  2d26f8:	985c      	ldr	r0, [sp, #368]
  2d26fa:	9c5b      	ldr	r4, [sp, #364]
  2d26fc:	4681      	mov	r9, r0
  2d26fe:	4649      	mov	r1, r9
  2d2700:	1c20      	adds	r0, r4, #0
  2d2702:	f7ac ea6e 	blx	27ebe0 <_stack+0x1febe0>
  2d2706:	2800      	cmp	r0, #0
  2d2708:	d000      	beq.n	2d270c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10f0>
  2d270a:	e0b4      	b.n	2d2876 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x125a>
  2d270c:	22b8      	movs	r2, #184
  2d270e:	0052      	lsls	r2, r2, #1
  2d2710:	446a      	add	r2, sp
  2d2712:	4648      	mov	r0, r9
  2d2714:	4693      	mov	fp, r2
  2d2716:	9f5d      	ldr	r7, [sp, #372]
  2d2718:	1c39      	adds	r1, r7, #0
  2d271a:	f7ac ea62 	blx	27ebe0 <_stack+0x1febe0>
  2d271e:	2800      	cmp	r0, #0
  2d2720:	d103      	bne.n	2d272a <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x110e>
  2d2722:	23ba      	movs	r3, #186
  2d2724:	005b      	lsls	r3, r3, #1
  2d2726:	446b      	add	r3, sp
  2d2728:	469b      	mov	fp, r3
  2d272a:	4658      	mov	r0, fp
  2d272c:	6800      	ldr	r0, [r0, #0]
  2d272e:	4649      	mov	r1, r9
  2d2730:	4683      	mov	fp, r0
  2d2732:	1c20      	adds	r0, r4, #0
  2d2734:	f7ac e880 	blx	27e838 <_stack+0x1fe838>
  2d2738:	2800      	cmp	r0, #0
  2d273a:	d100      	bne.n	2d273e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1122>
  2d273c:	e0b0      	b.n	2d28a0 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1284>
  2d273e:	466a      	mov	r2, sp
  2d2740:	326d      	adds	r2, #109
  2d2742:	32ff      	adds	r2, #255
  2d2744:	1c21      	adds	r1, r4, #0
  2d2746:	9209      	str	r2, [sp, #36]
  2d2748:	1c38      	adds	r0, r7, #0
  2d274a:	f7ac ea4a 	blx	27ebe0 <_stack+0x1febe0>
  2d274e:	2800      	cmp	r0, #0
  2d2750:	d103      	bne.n	2d275a <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x113e>
  2d2752:	4668      	mov	r0, sp
  2d2754:	3075      	adds	r0, #117
  2d2756:	30ff      	adds	r0, #255
  2d2758:	9009      	str	r0, [sp, #36]
  2d275a:	9909      	ldr	r1, [sp, #36]
  2d275c:	4658      	mov	r0, fp
  2d275e:	6809      	ldr	r1, [r1, #0]
  2d2760:	9109      	str	r1, [sp, #36]
  2d2762:	1c39      	adds	r1, r7, #0
  2d2764:	f7ac ea3c 	blx	27ebe0 <_stack+0x1febe0>
  2d2768:	2800      	cmp	r0, #0
  2d276a:	d100      	bne.n	2d276e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1152>
  2d276c:	e089      	b.n	2d2882 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1266>
  2d276e:	9809      	ldr	r0, [sp, #36]
  2d2770:	1c39      	adds	r1, r7, #0
  2d2772:	f7ac e862 	blx	27e838 <_stack+0x1fe838>
  2d2776:	2800      	cmp	r0, #0
  2d2778:	d100      	bne.n	2d277c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1160>
  2d277a:	e082      	b.n	2d2882 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1266>
  2d277c:	1c3c      	adds	r4, r7, #0
  2d277e:	1c20      	adds	r0, r4, #0
  2d2780:	f7ab ef9a 	blx	27e6b8 <_stack+0x1fe6b8>
  2d2784:	1c07      	adds	r7, r0, #0
  2d2786:	9809      	ldr	r0, [sp, #36]
  2d2788:	f7ab ef96 	blx	27e6b8 <_stack+0x1fe6b8>
  2d278c:	9909      	ldr	r1, [sp, #36]
  2d278e:	4681      	mov	r9, r0
  2d2790:	1c20      	adds	r0, r4, #0
  2d2792:	f7ac ec24 	blx	27efdc <_stack+0x1fefdc>
  2d2796:	4659      	mov	r1, fp
  2d2798:	f7ac e884 	blx	27e8a4 <_stack+0x1fe8a4>
  2d279c:	1c39      	adds	r1, r7, #0
  2d279e:	900d      	str	r0, [sp, #52]
  2d27a0:	1c38      	adds	r0, r7, #0
  2d27a2:	f7ac ec1c 	blx	27efdc <_stack+0x1fefdc>
  2d27a6:	4649      	mov	r1, r9
  2d27a8:	f7ac ecf0 	blx	27f18c <_stack+0x1ff18c>
  2d27ac:	1c01      	adds	r1, r0, #0
  2d27ae:	980d      	ldr	r0, [sp, #52]
  2d27b0:	f7ac ec80 	blx	27f0b4 <_stack+0x1ff0b4>
  2d27b4:	f7ac e88e 	blx	27e8d4 <_stack+0x1fe8d4>
  2d27b8:	494f      	ldr	r1, [pc, #316]	(2d28f8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x12dc>)
  2d27ba:	f7ac ece8 	blx	27f18c <_stack+0x1ff18c>
  2d27be:	2180      	movs	r1, #128
  2d27c0:	05c9      	lsls	r1, r1, #23
  2d27c2:	f7ac eb04 	blx	27edcc <_stack+0x1fedcc>
  2d27c6:	2800      	cmp	r0, #0
  2d27c8:	d001      	beq.n	2d27ce <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x11b2>
  2d27ca:	f7ff f943 	bl	2d1a54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x438>
  2d27ce:	4658      	mov	r0, fp
  2d27d0:	f7ab ef72 	blx	27e6b8 <_stack+0x1fe6b8>
  2d27d4:	1c07      	adds	r7, r0, #0
  2d27d6:	1c20      	adds	r0, r4, #0
  2d27d8:	f7ab ef6e 	blx	27e6b8 <_stack+0x1fe6b8>
  2d27dc:	1c21      	adds	r1, r4, #0
  2d27de:	4681      	mov	r9, r0
  2d27e0:	4658      	mov	r0, fp
  2d27e2:	f7ac ebfc 	blx	27efdc <_stack+0x1fefdc>
  2d27e6:	9909      	ldr	r1, [sp, #36]
  2d27e8:	f7ac e85c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d27ec:	1c39      	adds	r1, r7, #0
  2d27ee:	1c04      	adds	r4, r0, #0
  2d27f0:	1c38      	adds	r0, r7, #0
  2d27f2:	f7ac ebf4 	blx	27efdc <_stack+0x1fefdc>
  2d27f6:	4649      	mov	r1, r9
  2d27f8:	f7ac ecc8 	blx	27f18c <_stack+0x1ff18c>
  2d27fc:	1c01      	adds	r1, r0, #0
  2d27fe:	1c20      	adds	r0, r4, #0
  2d2800:	f7ac ec58 	blx	27f0b4 <_stack+0x1ff0b4>
  2d2804:	f7ac e866 	blx	27e8d4 <_stack+0x1fe8d4>
  2d2808:	493b      	ldr	r1, [pc, #236]	(2d28f8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x12dc>)
  2d280a:	f7ac ecc0 	blx	27f18c <_stack+0x1ff18c>
  2d280e:	493b      	ldr	r1, [pc, #236]	(2d28fc <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x12e0>)
  2d2810:	f7ac e8b4 	blx	27e97c <_stack+0x1fe97c>
  2d2814:	2800      	cmp	r0, #0
  2d2816:	d001      	beq.n	2d281c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1200>
  2d2818:	f7ff f91c 	bl	2d1a54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x438>
  2d281c:	9a2a      	ldr	r2, [sp, #168]
  2d281e:	9c19      	ldr	r4, [sp, #100]
  2d2820:	9818      	ldr	r0, [sp, #96]
  2d2822:	0413      	lsls	r3, r2, #16
  2d2824:	0c1b      	lsrs	r3, r3, #16
  2d2826:	1ae2      	subs	r2, r4, r3
  2d2828:	0412      	lsls	r2, r2, #16
  2d282a:	9901      	ldr	r1, [sp, #4]
  2d282c:	0c12      	lsrs	r2, r2, #16
  2d282e:	9209      	str	r2, [sp, #36]
  2d2830:	4a33      	ldr	r2, [pc, #204]	(2d2900 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x12e4>)
  2d2832:	1ac4      	subs	r4, r0, r3
  2d2834:	1acf      	subs	r7, r1, r3
  2d2836:	0424      	lsls	r4, r4, #16
  2d2838:	043f      	lsls	r7, r7, #16
  2d283a:	0c24      	lsrs	r4, r4, #16
  2d283c:	0c3f      	lsrs	r7, r7, #16
  2d283e:	4691      	mov	r9, r2
  2d2840:	e70c      	b.n	2d265c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1040>
  2d2842:	2124      	movs	r1, #36
  2d2844:	4668      	mov	r0, sp
  2d2846:	5a08      	ldrh	r0, [r1, r0]
  2d2848:	aa58      	add	r2, sp, #352
  2d284a:	4649      	mov	r1, r9
  2d284c:	2300      	movs	r3, #0
  2d284e:	8010      	strh	r0, [r2, #0]
  2d2850:	8054      	strh	r4, [r2, #2]
  2d2852:	8097      	strh	r7, [r2, #4]
  2d2854:	80d1      	strh	r1, [r2, #6]
  2d2856:	7213      	strb	r3, [r2, #8]
  2d2858:	9b22      	ldr	r3, [sp, #136]
  2d285a:	68d9      	ldr	r1, [r3, #12]
  2d285c:	691b      	ldr	r3, [r3, #16]
  2d285e:	4299      	cmp	r1, r3
  2d2860:	d045      	beq.n	2d28ee <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x12d2>
  2d2862:	1c08      	adds	r0, r1, #0
  2d2864:	1c11      	adds	r1, r2, #0
  2d2866:	2209      	movs	r2, #9
  2d2868:	f7ac ea20 	blx	27ecac <_stack+0x1fecac>
  2d286c:	9c22      	ldr	r4, [sp, #136]
  2d286e:	68e3      	ldr	r3, [r4, #12]
  2d2870:	330a      	adds	r3, #10
  2d2872:	60e3      	str	r3, [r4, #12]
  2d2874:	e71d      	b.n	2d26b2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1096>
  2d2876:	21b6      	movs	r1, #182
  2d2878:	0049      	lsls	r1, r1, #1
  2d287a:	4469      	add	r1, sp
  2d287c:	1c20      	adds	r0, r4, #0
  2d287e:	468b      	mov	fp, r1
  2d2880:	e749      	b.n	2d2716 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x10fa>
  2d2882:	4658      	mov	r0, fp
  2d2884:	1c21      	adds	r1, r4, #0
  2d2886:	f7ac e9ac 	blx	27ebe0 <_stack+0x1febe0>
  2d288a:	2800      	cmp	r0, #0
  2d288c:	d006      	beq.n	2d289c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1280>
  2d288e:	9809      	ldr	r0, [sp, #36]
  2d2890:	1c21      	adds	r1, r4, #0
  2d2892:	f7ab efd2 	blx	27e838 <_stack+0x1fe838>
  2d2896:	2800      	cmp	r0, #0
  2d2898:	d000      	beq.n	2d289c <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1280>
  2d289a:	e770      	b.n	2d277e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1162>
  2d289c:	464c      	mov	r4, r9
  2d289e:	e76e      	b.n	2d277e <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1162>
  2d28a0:	466b      	mov	r3, sp
  2d28a2:	3371      	adds	r3, #113
  2d28a4:	33ff      	adds	r3, #255
  2d28a6:	4649      	mov	r1, r9
  2d28a8:	9309      	str	r3, [sp, #36]
  2d28aa:	e74d      	b.n	2d2748 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x112c>
  2d28ac:	465d      	mov	r5, fp
  2d28ae:	464e      	mov	r6, r9
  2d28b0:	f7ff f8d0 	bl	2d1a54 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x438>
  2d28b4:	1e3b      	subs	r3, r7, #0
  2d28b6:	d100      	bne.n	2d28ba <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x129e>
  2d28b8:	2301      	movs	r3, #1
  2d28ba:	19db      	adds	r3, r3, r7
  2d28bc:	009f      	lsls	r7, r3, #2
  2d28be:	1c38      	adds	r0, r7, #0
  2d28c0:	f7ae fef2 	bl	2816a8 <_Z11CustomAllocj>
  2d28c4:	990d      	ldr	r1, [sp, #52]
  2d28c6:	1c04      	adds	r4, r0, #0
  2d28c8:	2900      	cmp	r1, #0
  2d28ca:	d005      	beq.n	2d28d8 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x12bc>
  2d28cc:	9a0d      	ldr	r2, [sp, #52]
  2d28ce:	1c29      	adds	r1, r5, #0
  2d28d0:	f7ab ee32 	blx	27e538 <_stack+0x1fe538>
  2d28d4:	9a0d      	ldr	r2, [sp, #52]
  2d28d6:	1880      	adds	r0, r0, r2
  2d28d8:	9b1e      	ldr	r3, [sp, #120]
  2d28da:	2100      	movs	r1, #0
  2d28dc:	19e7      	adds	r7, r4, r7
  2d28de:	c008      	stmia	r0!, {r3}
  2d28e0:	9016      	str	r0, [sp, #88]
  2d28e2:	1c28      	adds	r0, r5, #0
  2d28e4:	f7ae fd68 	bl	2813b8 <_Z10CustomFreePvi>
  2d28e8:	1c25      	adds	r5, r4, #0
  2d28ea:	972b      	str	r7, [sp, #172]
  2d28ec:	e55e      	b.n	2d23ac <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0xd90>
  2d28ee:	982c      	ldr	r0, [sp, #176]
  2d28f0:	f7fc ffb2 	bl	2cf858 <_ZNSt6vectorI21SCollisionVertexIndex13GameAllocatorIS0_EE22_M_insert_overflow_auxEPS0_RKS0_RKSt12__false_typejb.clone.21>
  2d28f4:	e6dd      	b.n	2d26b2 <_ZN25CCustomBatchGridSceneNode20CreateCollisionsListERKN6glitch5scene12SCompileInfoEPNS1_10CBatchMesh8SSegmentEP11SSegmentExtRKNS0_4core8CMatrix4IfEE+0x1096>
  2d28f6:	46c0      	nop			(mov r8, r8)
  2d28f8:	42652ee0 	.word	0x42652ee0
  2d28fc:	43320000 	.word	0x43320000
  2d2900:	0000ffff 	.word	0x0000ffff
