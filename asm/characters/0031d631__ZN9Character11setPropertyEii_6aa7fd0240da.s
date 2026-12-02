/* _ZN9Character11setPropertyEii
 * Character::setProperty(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62704
 * Address: 0x0031d631  Size: 0x58c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62704
 * Status: analysis listing
 */

0031d630 <_ZN9Character11setPropertyEii>:
  31d630:	b570      	push	{r4, r5, r6, lr}
  31d632:	4bcb      	ldr	r3, [pc, #812]	(31d960 <_ZN9Character11setPropertyEii+0x330>)
  31d634:	1c04      	adds	r4, r0, #0
  31d636:	1c15      	adds	r5, r2, #0
  31d638:	447b      	add	r3, pc
  31d63a:	29a0      	cmp	r1, #160
  31d63c:	d81c      	bhi.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d63e:	4ac9      	ldr	r2, [pc, #804]	(31d964 <_ZN9Character11setPropertyEii+0x334>)
  31d640:	0089      	lsls	r1, r1, #2
  31d642:	189b      	adds	r3, r3, r2
  31d644:	585a      	ldr	r2, [r3, r1]
  31d646:	18d3      	adds	r3, r2, r3
  31d648:	469f      	mov	pc, r3
  31d64a:	4bc7      	ldr	r3, [pc, #796]	(31d968 <_ZN9Character11setPropertyEii+0x338>)
  31d64c:	58e3      	ldr	r3, [r4, r3]
  31d64e:	019a      	lsls	r2, r3, #6
  31d650:	d500      	bpl.n	31d654 <_ZN9Character11setPropertyEii+0x24>
  31d652:	e28b      	b.n	31db6c <_ZN9Character11setPropertyEii+0x53c>
  31d654:	2d02      	cmp	r5, #2
  31d656:	d100      	bne.n	31d65a <_ZN9Character11setPropertyEii+0x2a>
  31d658:	e291      	b.n	31db7e <_ZN9Character11setPropertyEii+0x54e>
  31d65a:	2d03      	cmp	r5, #3
  31d65c:	d000      	beq.n	31d660 <_ZN9Character11setPropertyEii+0x30>
  31d65e:	e27a      	b.n	31db56 <_ZN9Character11setPropertyEii+0x526>
  31d660:	6823      	ldr	r3, [r4, #0]
  31d662:	1c20      	adds	r0, r4, #0
  31d664:	6b1b      	ldr	r3, [r3, #48]
  31d666:	4798      	blx	r3
  31d668:	6802      	ldr	r2, [r0, #0]
  31d66a:	23ec      	movs	r3, #236
  31d66c:	1c21      	adds	r1, r4, #0
  31d66e:	58d3      	ldr	r3, [r2, r3]
  31d670:	4798      	blx	r3
  31d672:	23ce      	movs	r3, #206
  31d674:	00db      	lsls	r3, r3, #3
  31d676:	50e0      	str	r0, [r4, r3]
  31d678:	bd70      	pop	{r4, r5, r6, pc}
  31d67a:	1e6b      	subs	r3, r5, #1
  31d67c:	419d      	sbcs	r5, r3
  31d67e:	4bbb      	ldr	r3, [pc, #748]	(31d96c <_ZN9Character11setPropertyEii+0x33c>)
  31d680:	54c5      	strb	r5, [r0, r3]
  31d682:	e7f9      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d684:	1e6b      	subs	r3, r5, #1
  31d686:	419d      	sbcs	r5, r3
  31d688:	4bb9      	ldr	r3, [pc, #740]	(31d970 <_ZN9Character11setPropertyEii+0x340>)
  31d68a:	54c5      	strb	r5, [r0, r3]
  31d68c:	e7f4      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d68e:	6803      	ldr	r3, [r0, #0]
  31d690:	6b1b      	ldr	r3, [r3, #48]
  31d692:	4798      	blx	r3
  31d694:	2800      	cmp	r0, #0
  31d696:	d0ef      	beq.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d698:	6823      	ldr	r3, [r4, #0]
  31d69a:	1c20      	adds	r0, r4, #0
  31d69c:	6b1b      	ldr	r3, [r3, #48]
  31d69e:	4798      	blx	r3
  31d6a0:	6803      	ldr	r3, [r0, #0]
  31d6a2:	2190      	movs	r1, #144
  31d6a4:	1c2a      	adds	r2, r5, #0
  31d6a6:	6b9b      	ldr	r3, [r3, #56]
  31d6a8:	4798      	blx	r3
  31d6aa:	e7e5      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d6ac:	2d00      	cmp	r5, #0
  31d6ae:	d100      	bne.n	31d6b2 <_ZN9Character11setPropertyEii+0x82>
  31d6b0:	e1fc      	b.n	31daac <_ZN9Character11setPropertyEii+0x47c>
  31d6b2:	4bb0      	ldr	r3, [pc, #704]	(31d974 <_ZN9Character11setPropertyEii+0x344>)
  31d6b4:	2207      	movs	r2, #7
  31d6b6:	50c2      	str	r2, [r0, r3]
  31d6b8:	e7de      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d6ba:	1e6b      	subs	r3, r5, #1
  31d6bc:	419d      	sbcs	r5, r3
  31d6be:	4bae      	ldr	r3, [pc, #696]	(31d978 <_ZN9Character11setPropertyEii+0x348>)
  31d6c0:	54c5      	strb	r5, [r0, r3]
  31d6c2:	e7d9      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d6c4:	2100      	movs	r1, #0
  31d6c6:	f7ef fb79 	bl	30cdbc <_ZNK9Character21getClosestVehicleFromEb>
  31d6ca:	1c01      	adds	r1, r0, #0
  31d6cc:	1c20      	adds	r0, r4, #0
  31d6ce:	f7ef fae3 	bl	30cc98 <_ZN9Character16setTaggedVehicleEP7Vehicle>
  31d6d2:	4daa      	ldr	r5, [pc, #680]	(31d97c <_ZN9Character11setPropertyEii+0x34c>)
  31d6d4:	6823      	ldr	r3, [r4, #0]
  31d6d6:	1c20      	adds	r0, r4, #0
  31d6d8:	5961      	ldr	r1, [r4, r5]
  31d6da:	6adb      	ldr	r3, [r3, #44]
  31d6dc:	4798      	blx	r3
  31d6de:	5962      	ldr	r2, [r4, r5]
  31d6e0:	23a0      	movs	r3, #160
  31d6e2:	009b      	lsls	r3, r3, #2
  31d6e4:	58d3      	ldr	r3, [r2, r3]
  31d6e6:	2b00      	cmp	r3, #0
  31d6e8:	d0c6      	beq.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d6ea:	4aa5      	ldr	r2, [pc, #660]	(31d980 <_ZN9Character11setPropertyEii+0x350>)
  31d6ec:	2101      	movs	r1, #1
  31d6ee:	5499      	strb	r1, [r3, r2]
  31d6f0:	e7c2      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d6f2:	2d00      	cmp	r5, #0
  31d6f4:	d100      	bne.n	31d6f8 <_ZN9Character11setPropertyEii+0xc8>
  31d6f6:	e113      	b.n	31d920 <_ZN9Character11setPropertyEii+0x2f0>
  31d6f8:	4a9b      	ldr	r2, [pc, #620]	(31d968 <_ZN9Character11setPropertyEii+0x338>)
  31d6fa:	2380      	movs	r3, #128
  31d6fc:	041b      	lsls	r3, r3, #16
  31d6fe:	58a1      	ldr	r1, [r4, r2]
  31d700:	430b      	orrs	r3, r1
  31d702:	50a3      	str	r3, [r4, r2]
  31d704:	e7b8      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d706:	2d00      	cmp	r5, #0
  31d708:	d100      	bne.n	31d70c <_ZN9Character11setPropertyEii+0xdc>
  31d70a:	e1b0      	b.n	31da6e <_ZN9Character11setPropertyEii+0x43e>
  31d70c:	4a96      	ldr	r2, [pc, #600]	(31d968 <_ZN9Character11setPropertyEii+0x338>)
  31d70e:	2380      	movs	r3, #128
  31d710:	039b      	lsls	r3, r3, #14
  31d712:	5881      	ldr	r1, [r0, r2]
  31d714:	430b      	orrs	r3, r1
  31d716:	5083      	str	r3, [r0, r2]
  31d718:	e7ae      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d71a:	2d00      	cmp	r5, #0
  31d71c:	d100      	bne.n	31d720 <_ZN9Character11setPropertyEii+0xf0>
  31d71e:	e19f      	b.n	31da60 <_ZN9Character11setPropertyEii+0x430>
  31d720:	238c      	movs	r3, #140
  31d722:	00db      	lsls	r3, r3, #3
  31d724:	58c1      	ldr	r1, [r0, r3]
  31d726:	2280      	movs	r2, #128
  31d728:	0052      	lsls	r2, r2, #1
  31d72a:	430a      	orrs	r2, r1
  31d72c:	50c2      	str	r2, [r0, r3]
  31d72e:	e7a3      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d730:	2d00      	cmp	r5, #0
  31d732:	d100      	bne.n	31d736 <_ZN9Character11setPropertyEii+0x106>
  31d734:	e1a1      	b.n	31da7a <_ZN9Character11setPropertyEii+0x44a>
  31d736:	4a8c      	ldr	r2, [pc, #560]	(31d968 <_ZN9Character11setPropertyEii+0x338>)
  31d738:	2380      	movs	r3, #128
  31d73a:	03db      	lsls	r3, r3, #15
  31d73c:	5881      	ldr	r1, [r0, r2]
  31d73e:	430b      	orrs	r3, r1
  31d740:	5083      	str	r3, [r0, r2]
  31d742:	e799      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d744:	1e6b      	subs	r3, r5, #1
  31d746:	419d      	sbcs	r5, r3
  31d748:	2390      	movs	r3, #144
  31d74a:	00db      	lsls	r3, r3, #3
  31d74c:	006d      	lsls	r5, r5, #1
  31d74e:	50c5      	str	r5, [r0, r3]
  31d750:	4b8c      	ldr	r3, [pc, #560]	(31d984 <_ZN9Character11setPropertyEii+0x354>)
  31d752:	2200      	movs	r2, #0
  31d754:	54c2      	strb	r2, [r0, r3]
  31d756:	e78f      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d758:	2390      	movs	r3, #144
  31d75a:	00db      	lsls	r3, r3, #3
  31d75c:	1e6a      	subs	r2, r5, #1
  31d75e:	4195      	sbcs	r5, r2
  31d760:	50c5      	str	r5, [r0, r3]
  31d762:	4b88      	ldr	r3, [pc, #544]	(31d984 <_ZN9Character11setPropertyEii+0x354>)
  31d764:	2201      	movs	r2, #1
  31d766:	54c2      	strb	r2, [r0, r3]
  31d768:	e786      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d76a:	2d00      	cmp	r5, #0
  31d76c:	d100      	bne.n	31d770 <_ZN9Character11setPropertyEii+0x140>
  31d76e:	e18a      	b.n	31da86 <_ZN9Character11setPropertyEii+0x456>
  31d770:	238c      	movs	r3, #140
  31d772:	00db      	lsls	r3, r3, #3
  31d774:	58c1      	ldr	r1, [r0, r3]
  31d776:	2280      	movs	r2, #128
  31d778:	430a      	orrs	r2, r1
  31d77a:	50c2      	str	r2, [r0, r3]
  31d77c:	e77c      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d77e:	2d00      	cmp	r5, #0
  31d780:	d100      	bne.n	31d784 <_ZN9Character11setPropertyEii+0x154>
  31d782:	e187      	b.n	31da94 <_ZN9Character11setPropertyEii+0x464>
  31d784:	238c      	movs	r3, #140
  31d786:	00db      	lsls	r3, r3, #3
  31d788:	58c1      	ldr	r1, [r0, r3]
  31d78a:	2240      	movs	r2, #64
  31d78c:	430a      	orrs	r2, r1
  31d78e:	50c2      	str	r2, [r0, r3]
  31d790:	4b7d      	ldr	r3, [pc, #500]	(31d988 <_ZN9Character11setPropertyEii+0x358>)
  31d792:	2201      	movs	r2, #1
  31d794:	54c2      	strb	r2, [r0, r3]
  31d796:	e76f      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d798:	2d00      	cmp	r5, #0
  31d79a:	d100      	bne.n	31d79e <_ZN9Character11setPropertyEii+0x16e>
  31d79c:	e189      	b.n	31dab2 <_ZN9Character11setPropertyEii+0x482>
  31d79e:	238c      	movs	r3, #140
  31d7a0:	00db      	lsls	r3, r3, #3
  31d7a2:	58c1      	ldr	r1, [r0, r3]
  31d7a4:	2208      	movs	r2, #8
  31d7a6:	430a      	orrs	r2, r1
  31d7a8:	50c2      	str	r2, [r0, r3]
  31d7aa:	e765      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d7ac:	2d00      	cmp	r5, #0
  31d7ae:	d100      	bne.n	31d7b2 <_ZN9Character11setPropertyEii+0x182>
  31d7b0:	e186      	b.n	31dac0 <_ZN9Character11setPropertyEii+0x490>
  31d7b2:	238c      	movs	r3, #140
  31d7b4:	00db      	lsls	r3, r3, #3
  31d7b6:	58c1      	ldr	r1, [r0, r3]
  31d7b8:	2204      	movs	r2, #4
  31d7ba:	430a      	orrs	r2, r1
  31d7bc:	50c2      	str	r2, [r0, r3]
  31d7be:	e75b      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d7c0:	2d00      	cmp	r5, #0
  31d7c2:	d000      	beq.n	31d7c6 <_ZN9Character11setPropertyEii+0x196>
  31d7c4:	e758      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d7c6:	4b71      	ldr	r3, [pc, #452]	(31d98c <_ZN9Character11setPropertyEii+0x35c>)
  31d7c8:	50c5      	str	r5, [r0, r3]
  31d7ca:	239b      	movs	r3, #155
  31d7cc:	00db      	lsls	r3, r3, #3
  31d7ce:	50c5      	str	r5, [r0, r3]
  31d7d0:	e752      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d7d2:	2d00      	cmp	r5, #0
  31d7d4:	d100      	bne.n	31d7d8 <_ZN9Character11setPropertyEii+0x1a8>
  31d7d6:	e17a      	b.n	31dace <_ZN9Character11setPropertyEii+0x49e>
  31d7d8:	238c      	movs	r3, #140
  31d7da:	00db      	lsls	r3, r3, #3
  31d7dc:	58c1      	ldr	r1, [r0, r3]
  31d7de:	2202      	movs	r2, #2
  31d7e0:	430a      	orrs	r2, r1
  31d7e2:	50c2      	str	r2, [r0, r3]
  31d7e4:	e748      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d7e6:	1e6b      	subs	r3, r5, #1
  31d7e8:	419d      	sbcs	r5, r3
  31d7ea:	4b69      	ldr	r3, [pc, #420]	(31d990 <_ZN9Character11setPropertyEii+0x360>)
  31d7ec:	54c5      	strb	r5, [r0, r3]
  31d7ee:	e743      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d7f0:	2306      	movs	r3, #6
  31d7f2:	2d00      	cmp	r5, #0
  31d7f4:	d106      	bne.n	31d804 <_ZN9Character11setPropertyEii+0x1d4>
  31d7f6:	4b67      	ldr	r3, [pc, #412]	(31d994 <_ZN9Character11setPropertyEii+0x364>)
  31d7f8:	58c3      	ldr	r3, [r0, r3]
  31d7fa:	1f9a      	subs	r2, r3, #6
  31d7fc:	1e51      	subs	r1, r2, #1
  31d7fe:	418a      	sbcs	r2, r1
  31d800:	4252      	negs	r2, r2
  31d802:	4013      	ands	r3, r2
  31d804:	4a63      	ldr	r2, [pc, #396]	(31d994 <_ZN9Character11setPropertyEii+0x364>)
  31d806:	50a3      	str	r3, [r4, r2]
  31d808:	e736      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d80a:	2304      	movs	r3, #4
  31d80c:	2d00      	cmp	r5, #0
  31d80e:	d1f9      	bne.n	31d804 <_ZN9Character11setPropertyEii+0x1d4>
  31d810:	4b60      	ldr	r3, [pc, #384]	(31d994 <_ZN9Character11setPropertyEii+0x364>)
  31d812:	58c3      	ldr	r3, [r0, r3]
  31d814:	1f1a      	subs	r2, r3, #4
  31d816:	1e51      	subs	r1, r2, #1
  31d818:	418a      	sbcs	r2, r1
  31d81a:	4252      	negs	r2, r2
  31d81c:	4013      	ands	r3, r2
  31d81e:	e7f1      	b.n	31d804 <_ZN9Character11setPropertyEii+0x1d4>
  31d820:	2301      	movs	r3, #1
  31d822:	2d00      	cmp	r5, #0
  31d824:	d1ee      	bne.n	31d804 <_ZN9Character11setPropertyEii+0x1d4>
  31d826:	4b5b      	ldr	r3, [pc, #364]	(31d994 <_ZN9Character11setPropertyEii+0x364>)
  31d828:	58c3      	ldr	r3, [r0, r3]
  31d82a:	1e5a      	subs	r2, r3, #1
  31d82c:	1e51      	subs	r1, r2, #1
  31d82e:	418a      	sbcs	r2, r1
  31d830:	4252      	negs	r2, r2
  31d832:	4013      	ands	r3, r2
  31d834:	e7e6      	b.n	31d804 <_ZN9Character11setPropertyEii+0x1d4>
  31d836:	2305      	movs	r3, #5
  31d838:	2d00      	cmp	r5, #0
  31d83a:	d1e3      	bne.n	31d804 <_ZN9Character11setPropertyEii+0x1d4>
  31d83c:	4b55      	ldr	r3, [pc, #340]	(31d994 <_ZN9Character11setPropertyEii+0x364>)
  31d83e:	58c3      	ldr	r3, [r0, r3]
  31d840:	1f5a      	subs	r2, r3, #5
  31d842:	1e51      	subs	r1, r2, #1
  31d844:	418a      	sbcs	r2, r1
  31d846:	4252      	negs	r2, r2
  31d848:	4013      	ands	r3, r2
  31d84a:	e7db      	b.n	31d804 <_ZN9Character11setPropertyEii+0x1d4>
  31d84c:	2d00      	cmp	r5, #0
  31d84e:	d000      	beq.n	31d852 <_ZN9Character11setPropertyEii+0x222>
  31d850:	e15e      	b.n	31db10 <_ZN9Character11setPropertyEii+0x4e0>
  31d852:	4b50      	ldr	r3, [pc, #320]	(31d994 <_ZN9Character11setPropertyEii+0x364>)
  31d854:	2201      	movs	r2, #1
  31d856:	58c0      	ldr	r0, [r0, r3]
  31d858:	1e83      	subs	r3, r0, #2
  31d85a:	429a      	cmp	r2, r3
  31d85c:	419b      	sbcs	r3, r3
  31d85e:	4018      	ands	r0, r3
  31d860:	4b4c      	ldr	r3, [pc, #304]	(31d994 <_ZN9Character11setPropertyEii+0x364>)
  31d862:	50e0      	str	r0, [r4, r3]
  31d864:	e708      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d866:	1e6b      	subs	r3, r5, #1
  31d868:	419d      	sbcs	r5, r3
  31d86a:	2394      	movs	r3, #148
  31d86c:	00db      	lsls	r3, r3, #3
  31d86e:	54c5      	strb	r5, [r0, r3]
  31d870:	e702      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d872:	1c29      	adds	r1, r5, #0
  31d874:	1e4b      	subs	r3, r1, #1
  31d876:	4199      	sbcs	r1, r3
  31d878:	f7f2 f86c 	bl	30f954 <_ZN9Character18setDriveRecklesslyEb>
  31d87c:	e6fc      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d87e:	2393      	movs	r3, #147
  31d880:	00db      	lsls	r3, r3, #3
  31d882:	2202      	movs	r2, #2
  31d884:	50c2      	str	r2, [r0, r3]
  31d886:	e6f7      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d888:	23ab      	movs	r3, #171
  31d88a:	00db      	lsls	r3, r3, #3
  31d88c:	58c3      	ldr	r3, [r0, r3]
  31d88e:	2b00      	cmp	r3, #0
  31d890:	d100      	bne.n	31d894 <_ZN9Character11setPropertyEii+0x264>
  31d892:	e6f1      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d894:	699b      	ldr	r3, [r3, #24]
  31d896:	6b1a      	ldr	r2, [r3, #48]
  31d898:	1e6b      	subs	r3, r5, #1
  31d89a:	419d      	sbcs	r5, r3
  31d89c:	2358      	movs	r3, #88
  31d89e:	54d5      	strb	r5, [r2, r3]
  31d8a0:	e6ea      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d8a2:	f7ef f9df 	bl	30cc64 <_ZN9Character16resetProgressionEv>
  31d8a6:	e6e7      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d8a8:	2d00      	cmp	r5, #0
  31d8aa:	d100      	bne.n	31d8ae <_ZN9Character11setPropertyEii+0x27e>
  31d8ac:	e0f9      	b.n	31daa2 <_ZN9Character11setPropertyEii+0x472>
  31d8ae:	8d02      	ldrh	r2, [r0, #40]
  31d8b0:	2340      	movs	r3, #64
  31d8b2:	4313      	orrs	r3, r2
  31d8b4:	8503      	strh	r3, [r0, #40]
  31d8b6:	e6df      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d8b8:	1e6b      	subs	r3, r5, #1
  31d8ba:	419d      	sbcs	r5, r3
  31d8bc:	238a      	movs	r3, #138
  31d8be:	00db      	lsls	r3, r3, #3
  31d8c0:	54c5      	strb	r5, [r0, r3]
  31d8c2:	e6d9      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d8c4:	1e6b      	subs	r3, r5, #1
  31d8c6:	419d      	sbcs	r5, r3
  31d8c8:	2395      	movs	r3, #149
  31d8ca:	00db      	lsls	r3, r3, #3
  31d8cc:	54c5      	strb	r5, [r0, r3]
  31d8ce:	4b32      	ldr	r3, [pc, #200]	(31d998 <_ZN9Character11setPropertyEii+0x368>)
  31d8d0:	2200      	movs	r2, #0
  31d8d2:	54c2      	strb	r2, [r0, r3]
  31d8d4:	e6d0      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d8d6:	2d00      	cmp	r5, #0
  31d8d8:	d100      	bne.n	31d8dc <_ZN9Character11setPropertyEii+0x2ac>
  31d8da:	e105      	b.n	31dae8 <_ZN9Character11setPropertyEii+0x4b8>
  31d8dc:	4b22      	ldr	r3, [pc, #136]	(31d968 <_ZN9Character11setPropertyEii+0x338>)
  31d8de:	2201      	movs	r2, #1
  31d8e0:	58c1      	ldr	r1, [r0, r3]
  31d8e2:	430a      	orrs	r2, r1
  31d8e4:	50c2      	str	r2, [r0, r3]
  31d8e6:	e6c7      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d8e8:	f764 fd8e 	bl	282408 <_ZN11Application11GetInstanceEv>
  31d8ec:	4b2b      	ldr	r3, [pc, #172]	(31d99c <_ZN9Character11setPropertyEii+0x36c>)
  31d8ee:	58c3      	ldr	r3, [r0, r3]
  31d8f0:	6a18      	ldr	r0, [r3, #32]
  31d8f2:	6803      	ldr	r3, [r0, #0]
  31d8f4:	691b      	ldr	r3, [r3, #16]
  31d8f6:	4798      	blx	r3
  31d8f8:	4b29      	ldr	r3, [pc, #164]	(31d9a0 <_ZN9Character11setPropertyEii+0x370>)
  31d8fa:	50e0      	str	r0, [r4, r3]
  31d8fc:	e6bc      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d8fe:	2d00      	cmp	r5, #0
  31d900:	d000      	beq.n	31d904 <_ZN9Character11setPropertyEii+0x2d4>
  31d902:	e102      	b.n	31db0a <_ZN9Character11setPropertyEii+0x4da>
  31d904:	4b27      	ldr	r3, [pc, #156]	(31d9a4 <_ZN9Character11setPropertyEii+0x374>)
  31d906:	50c5      	str	r5, [r0, r3]
  31d908:	3b03      	subs	r3, #3
  31d90a:	54c5      	strb	r5, [r0, r3]
  31d90c:	e6b4      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d90e:	1e6b      	subs	r3, r5, #1
  31d910:	419d      	sbcs	r5, r3
  31d912:	23b5      	movs	r3, #181
  31d914:	00db      	lsls	r3, r3, #3
  31d916:	54c5      	strb	r5, [r0, r3]
  31d918:	e6ae      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d91a:	2d00      	cmp	r5, #0
  31d91c:	d000      	beq.n	31d920 <_ZN9Character11setPropertyEii+0x2f0>
  31d91e:	e0ee      	b.n	31dafe <_ZN9Character11setPropertyEii+0x4ce>
  31d920:	4b11      	ldr	r3, [pc, #68]	(31d968 <_ZN9Character11setPropertyEii+0x338>)
  31d922:	4a21      	ldr	r2, [pc, #132]	(31d9a8 <_ZN9Character11setPropertyEii+0x378>)
  31d924:	58e1      	ldr	r1, [r4, r3]
  31d926:	400a      	ands	r2, r1
  31d928:	50e2      	str	r2, [r4, r3]
  31d92a:	e6a5      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d92c:	1e6b      	subs	r3, r5, #1
  31d92e:	419d      	sbcs	r5, r3
  31d930:	4b1e      	ldr	r3, [pc, #120]	(31d9ac <_ZN9Character11setPropertyEii+0x37c>)
  31d932:	54c5      	strb	r5, [r0, r3]
  31d934:	e6a0      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d936:	2d00      	cmp	r5, #0
  31d938:	d100      	bne.n	31d93c <_ZN9Character11setPropertyEii+0x30c>
  31d93a:	e083      	b.n	31da44 <_ZN9Character11setPropertyEii+0x414>
  31d93c:	238c      	movs	r3, #140
  31d93e:	00db      	lsls	r3, r3, #3
  31d940:	58c1      	ldr	r1, [r0, r3]
  31d942:	2220      	movs	r2, #32
  31d944:	430a      	orrs	r2, r1
  31d946:	50c2      	str	r2, [r0, r3]
  31d948:	e696      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d94a:	2d00      	cmp	r5, #0
  31d94c:	d100      	bne.n	31d950 <_ZN9Character11setPropertyEii+0x320>
  31d94e:	e080      	b.n	31da52 <_ZN9Character11setPropertyEii+0x422>
  31d950:	238c      	movs	r3, #140
  31d952:	00db      	lsls	r3, r3, #3
  31d954:	58c1      	ldr	r1, [r0, r3]
  31d956:	2210      	movs	r2, #16
  31d958:	430a      	orrs	r2, r1
  31d95a:	50c2      	str	r2, [r0, r3]
  31d95c:	e68c      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d95e:	46c0      	nop			(mov r8, r8)
  31d960:	0035654c 	.word	0x0035654c
  31d964:	fff49464 	.word	0xfff49464
  31d968:	00000584 	.word	0x00000584
  31d96c:	000005a5 	.word	0x000005a5
  31d970:	000005a4 	.word	0x000005a4
  31d974:	00000564 	.word	0x00000564
  31d978:	0000047d 	.word	0x0000047d
  31d97c:	000004e4 	.word	0x000004e4
  31d980:	00000451 	.word	0x00000451
  31d984:	000003d6 	.word	0x000003d6
  31d988:	0000045e 	.word	0x0000045e
  31d98c:	0000064c 	.word	0x0000064c
  31d990:	000004ab 	.word	0x000004ab
  31d994:	0000049c 	.word	0x0000049c
  31d998:	000004a9 	.word	0x000004a9
  31d99c:	000179bc 	.word	0x000179bc
  31d9a0:	00000684 	.word	0x00000684
  31d9a4:	000005ac 	.word	0x000005ac
  31d9a8:	ff7fffff 	.word	0xff7fffff
  31d9ac:	0000045f 	.word	0x0000045f
  31d9b0:	23ab      	movs	r3, #171
  31d9b2:	00db      	lsls	r3, r3, #3
  31d9b4:	58c0      	ldr	r0, [r0, r3]
  31d9b6:	2800      	cmp	r0, #0
  31d9b8:	d100      	bne.n	31d9bc <_ZN9Character11setPropertyEii+0x38c>
  31d9ba:	e65d      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d9bc:	6803      	ldr	r3, [r0, #0]
  31d9be:	2146      	movs	r1, #70
  31d9c0:	1c2a      	adds	r2, r5, #0
  31d9c2:	6b9b      	ldr	r3, [r3, #56]
  31d9c4:	4798      	blx	r3
  31d9c6:	e657      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d9c8:	2d00      	cmp	r5, #0
  31d9ca:	d100      	bne.n	31d9ce <_ZN9Character11setPropertyEii+0x39e>
  31d9cc:	e086      	b.n	31dadc <_ZN9Character11setPropertyEii+0x4ac>
  31d9ce:	4a6e      	ldr	r2, [pc, #440]	(31db88 <_ZN9Character11setPropertyEii+0x558>)
  31d9d0:	2380      	movs	r3, #128
  31d9d2:	029b      	lsls	r3, r3, #10
  31d9d4:	5881      	ldr	r1, [r0, r2]
  31d9d6:	430b      	orrs	r3, r1
  31d9d8:	5083      	str	r3, [r0, r2]
  31d9da:	e64d      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d9dc:	1e6b      	subs	r3, r5, #1
  31d9de:	419d      	sbcs	r5, r3
  31d9e0:	4b6a      	ldr	r3, [pc, #424]	(31db8c <_ZN9Character11setPropertyEii+0x55c>)
  31d9e2:	54c5      	strb	r5, [r0, r3]
  31d9e4:	e648      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d9e6:	23b2      	movs	r3, #178
  31d9e8:	00db      	lsls	r3, r3, #3
  31d9ea:	50c5      	str	r5, [r0, r3]
  31d9ec:	e644      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d9ee:	4b68      	ldr	r3, [pc, #416]	(31db90 <_ZN9Character11setPropertyEii+0x560>)
  31d9f0:	50c5      	str	r5, [r0, r3]
  31d9f2:	e641      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31d9f4:	2d01      	cmp	r5, #1
  31d9f6:	d100      	bne.n	31d9fa <_ZN9Character11setPropertyEii+0x3ca>
  31d9f8:	e091      	b.n	31db1e <_ZN9Character11setPropertyEii+0x4ee>
  31d9fa:	f7ee fafb 	bl	30bff4 <_ZNK9Character9isDrivingEv>
  31d9fe:	2800      	cmp	r0, #0
  31da00:	d100      	bne.n	31da04 <_ZN9Character11setPropertyEii+0x3d4>
  31da02:	e622      	b.n	31d64a <_ZN9Character11setPropertyEii+0x1a>
  31da04:	23ce      	movs	r3, #206
  31da06:	00db      	lsls	r3, r3, #3
  31da08:	2201      	movs	r2, #1
  31da0a:	50e2      	str	r2, [r4, r3]
  31da0c:	e634      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da0e:	1e6b      	subs	r3, r5, #1
  31da10:	419d      	sbcs	r5, r3
  31da12:	4b60      	ldr	r3, [pc, #384]	(31db94 <_ZN9Character11setPropertyEii+0x564>)
  31da14:	54c5      	strb	r5, [r0, r3]
  31da16:	e62f      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da18:	1e6b      	subs	r3, r5, #1
  31da1a:	419d      	sbcs	r5, r3
  31da1c:	4b5e      	ldr	r3, [pc, #376]	(31db98 <_ZN9Character11setPropertyEii+0x568>)
  31da1e:	54c5      	strb	r5, [r0, r3]
  31da20:	3b0d      	subs	r3, #13
  31da22:	54c5      	strb	r5, [r0, r3]
  31da24:	e628      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da26:	23af      	movs	r3, #175
  31da28:	00db      	lsls	r3, r3, #3
  31da2a:	50c5      	str	r5, [r0, r3]
  31da2c:	e624      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da2e:	2d00      	cmp	r5, #0
  31da30:	d060      	beq.n	31daf4 <_ZN9Character11setPropertyEii+0x4c4>
  31da32:	4b5a      	ldr	r3, [pc, #360]	(31db9c <_ZN9Character11setPropertyEii+0x56c>)
  31da34:	2201      	movs	r2, #1
  31da36:	54c2      	strb	r2, [r0, r3]
  31da38:	e61e      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da3a:	1e6b      	subs	r3, r5, #1
  31da3c:	419d      	sbcs	r5, r3
  31da3e:	4b58      	ldr	r3, [pc, #352]	(31dba0 <_ZN9Character11setPropertyEii+0x570>)
  31da40:	54c5      	strb	r5, [r0, r3]
  31da42:	e619      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da44:	238c      	movs	r3, #140
  31da46:	00db      	lsls	r3, r3, #3
  31da48:	58c2      	ldr	r2, [r0, r3]
  31da4a:	2120      	movs	r1, #32
  31da4c:	438a      	bics	r2, r1
  31da4e:	50c2      	str	r2, [r0, r3]
  31da50:	e612      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da52:	238c      	movs	r3, #140
  31da54:	00db      	lsls	r3, r3, #3
  31da56:	58c2      	ldr	r2, [r0, r3]
  31da58:	2110      	movs	r1, #16
  31da5a:	438a      	bics	r2, r1
  31da5c:	50c2      	str	r2, [r0, r3]
  31da5e:	e60b      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da60:	238c      	movs	r3, #140
  31da62:	00db      	lsls	r3, r3, #3
  31da64:	58c1      	ldr	r1, [r0, r3]
  31da66:	4a4f      	ldr	r2, [pc, #316]	(31dba4 <_ZN9Character11setPropertyEii+0x574>)
  31da68:	400a      	ands	r2, r1
  31da6a:	50c2      	str	r2, [r0, r3]
  31da6c:	e604      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da6e:	4b46      	ldr	r3, [pc, #280]	(31db88 <_ZN9Character11setPropertyEii+0x558>)
  31da70:	4a4d      	ldr	r2, [pc, #308]	(31dba8 <_ZN9Character11setPropertyEii+0x578>)
  31da72:	58c1      	ldr	r1, [r0, r3]
  31da74:	400a      	ands	r2, r1
  31da76:	50c2      	str	r2, [r0, r3]
  31da78:	e5fe      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da7a:	4b43      	ldr	r3, [pc, #268]	(31db88 <_ZN9Character11setPropertyEii+0x558>)
  31da7c:	4a4b      	ldr	r2, [pc, #300]	(31dbac <_ZN9Character11setPropertyEii+0x57c>)
  31da7e:	58c1      	ldr	r1, [r0, r3]
  31da80:	400a      	ands	r2, r1
  31da82:	50c2      	str	r2, [r0, r3]
  31da84:	e5f8      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da86:	238c      	movs	r3, #140
  31da88:	00db      	lsls	r3, r3, #3
  31da8a:	58c2      	ldr	r2, [r0, r3]
  31da8c:	2180      	movs	r1, #128
  31da8e:	438a      	bics	r2, r1
  31da90:	50c2      	str	r2, [r0, r3]
  31da92:	e5f1      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31da94:	238c      	movs	r3, #140
  31da96:	00db      	lsls	r3, r3, #3
  31da98:	58c2      	ldr	r2, [r0, r3]
  31da9a:	2140      	movs	r1, #64
  31da9c:	438a      	bics	r2, r1
  31da9e:	50c2      	str	r2, [r0, r3]
  31daa0:	e5ea      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31daa2:	8d03      	ldrh	r3, [r0, #40]
  31daa4:	2240      	movs	r2, #64
  31daa6:	4393      	bics	r3, r2
  31daa8:	8503      	strh	r3, [r0, #40]
  31daaa:	e5e5      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31daac:	4b40      	ldr	r3, [pc, #256]	(31dbb0 <_ZN9Character11setPropertyEii+0x580>)
  31daae:	50c5      	str	r5, [r0, r3]
  31dab0:	e5e2      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31dab2:	238c      	movs	r3, #140
  31dab4:	00db      	lsls	r3, r3, #3
  31dab6:	58c2      	ldr	r2, [r0, r3]
  31dab8:	2108      	movs	r1, #8
  31daba:	438a      	bics	r2, r1
  31dabc:	50c2      	str	r2, [r0, r3]
  31dabe:	e5db      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31dac0:	238c      	movs	r3, #140
  31dac2:	00db      	lsls	r3, r3, #3
  31dac4:	58c2      	ldr	r2, [r0, r3]
  31dac6:	2104      	movs	r1, #4
  31dac8:	438a      	bics	r2, r1
  31daca:	50c2      	str	r2, [r0, r3]
  31dacc:	e5d4      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31dace:	238c      	movs	r3, #140
  31dad0:	00db      	lsls	r3, r3, #3
  31dad2:	58c2      	ldr	r2, [r0, r3]
  31dad4:	2102      	movs	r1, #2
  31dad6:	438a      	bics	r2, r1
  31dad8:	50c2      	str	r2, [r0, r3]
  31dada:	e5cd      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31dadc:	4b2a      	ldr	r3, [pc, #168]	(31db88 <_ZN9Character11setPropertyEii+0x558>)
  31dade:	4a35      	ldr	r2, [pc, #212]	(31dbb4 <_ZN9Character11setPropertyEii+0x584>)
  31dae0:	58c1      	ldr	r1, [r0, r3]
  31dae2:	400a      	ands	r2, r1
  31dae4:	50c2      	str	r2, [r0, r3]
  31dae6:	e5c7      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31dae8:	4b27      	ldr	r3, [pc, #156]	(31db88 <_ZN9Character11setPropertyEii+0x558>)
  31daea:	2101      	movs	r1, #1
  31daec:	58c2      	ldr	r2, [r0, r3]
  31daee:	438a      	bics	r2, r1
  31daf0:	50c2      	str	r2, [r0, r3]
  31daf2:	e5c1      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31daf4:	4b29      	ldr	r3, [pc, #164]	(31db9c <_ZN9Character11setPropertyEii+0x56c>)
  31daf6:	54c5      	strb	r5, [r0, r3]
  31daf8:	f7f2 ffe4 	bl	310ac4 <_ZN9Character15resetCollisionsEv>
  31dafc:	e5bc      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31dafe:	f7ee fea7 	bl	30c850 <_ZNK9Character17isSeatedInVehicleEv>
  31db02:	2800      	cmp	r0, #0
  31db04:	d100      	bne.n	31db08 <_ZN9Character11setPropertyEii+0x4d8>
  31db06:	e5b7      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31db08:	e5f6      	b.n	31d6f8 <_ZN9Character11setPropertyEii+0xc8>
  31db0a:	f7ef fdbb 	bl	30d684 <_ZN9Character8fallDownEv>
  31db0e:	e5b3      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31db10:	f185 fa14 	bl	4a2f3c <_ZN6glitch2os10Randomizer4randEv>
  31db14:	2301      	movs	r3, #1
  31db16:	4018      	ands	r0, r3
  31db18:	2303      	movs	r3, #3
  31db1a:	1a18      	subs	r0, r3, r0
  31db1c:	e6a0      	b.n	31d860 <_ZN9Character11setPropertyEii+0x230>
  31db1e:	f7ee fa69 	bl	30bff4 <_ZNK9Character9isDrivingEv>
  31db22:	2800      	cmp	r0, #0
  31db24:	d000      	beq.n	31db28 <_ZN9Character11setPropertyEii+0x4f8>
  31db26:	e76d      	b.n	31da04 <_ZN9Character11setPropertyEii+0x3d4>
  31db28:	4d23      	ldr	r5, [pc, #140]	(31dbb8 <_ZN9Character11setPropertyEii+0x588>)
  31db2a:	5960      	ldr	r0, [r4, r5]
  31db2c:	2800      	cmp	r0, #0
  31db2e:	d100      	bne.n	31db32 <_ZN9Character11setPropertyEii+0x502>
  31db30:	e768      	b.n	31da04 <_ZN9Character11setPropertyEii+0x3d4>
  31db32:	f77f fe85 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  31db36:	2800      	cmp	r0, #0
  31db38:	d100      	bne.n	31db3c <_ZN9Character11setPropertyEii+0x50c>
  31db3a:	e763      	b.n	31da04 <_ZN9Character11setPropertyEii+0x3d4>
  31db3c:	5965      	ldr	r5, [r4, r5]
  31db3e:	1c28      	adds	r0, r5, #0
  31db40:	f7ee fa58 	bl	30bff4 <_ZNK9Character9isDrivingEv>
  31db44:	2800      	cmp	r0, #0
  31db46:	d100      	bne.n	31db4a <_ZN9Character11setPropertyEii+0x51a>
  31db48:	e75c      	b.n	31da04 <_ZN9Character11setPropertyEii+0x3d4>
  31db4a:	682a      	ldr	r2, [r5, #0]
  31db4c:	2386      	movs	r3, #134
  31db4e:	005b      	lsls	r3, r3, #1
  31db50:	58d3      	ldr	r3, [r2, r3]
  31db52:	1c28      	adds	r0, r5, #0
  31db54:	e587      	b.n	31d666 <_ZN9Character11setPropertyEii+0x36>
  31db56:	6823      	ldr	r3, [r4, #0]
  31db58:	1c20      	adds	r0, r4, #0
  31db5a:	6b1b      	ldr	r3, [r3, #48]
  31db5c:	4798      	blx	r3
  31db5e:	2800      	cmp	r0, #0
  31db60:	d000      	beq.n	31db64 <_ZN9Character11setPropertyEii+0x534>
  31db62:	e57d      	b.n	31d660 <_ZN9Character11setPropertyEii+0x30>
  31db64:	23ce      	movs	r3, #206
  31db66:	00db      	lsls	r3, r3, #3
  31db68:	50e0      	str	r0, [r4, r3]
  31db6a:	e585      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31db6c:	6822      	ldr	r2, [r4, #0]
  31db6e:	2386      	movs	r3, #134
  31db70:	005b      	lsls	r3, r3, #1
  31db72:	58d3      	ldr	r3, [r2, r3]
  31db74:	1c20      	adds	r0, r4, #0
  31db76:	4798      	blx	r3
  31db78:	2800      	cmp	r0, #0
  31db7a:	d100      	bne.n	31db7e <_ZN9Character11setPropertyEii+0x54e>
  31db7c:	e56a      	b.n	31d654 <_ZN9Character11setPropertyEii+0x24>
  31db7e:	23ce      	movs	r3, #206
  31db80:	00db      	lsls	r3, r3, #3
  31db82:	2202      	movs	r2, #2
  31db84:	50e2      	str	r2, [r4, r3]
  31db86:	e577      	b.n	31d678 <_ZN9Character11setPropertyEii+0x48>
  31db88:	00000584 	.word	0x00000584
  31db8c:	000004a2 	.word	0x000004a2
  31db90:	0000058c 	.word	0x0000058c
  31db94:	00000452 	.word	0x00000452
  31db98:	0000045e 	.word	0x0000045e
  31db9c:	00000679 	.word	0x00000679
  31dba0:	000005a6 	.word	0x000005a6
  31dba4:	fffffeff 	.word	0xfffffeff
  31dba8:	ffdfffff 	.word	0xffdfffff
  31dbac:	ffbfffff 	.word	0xffbfffff
  31dbb0:	00000564 	.word	0x00000564
  31dbb4:	fffdffff 	.word	0xfffdffff
  31dbb8:	0000064c 	.word	0x0000064c
