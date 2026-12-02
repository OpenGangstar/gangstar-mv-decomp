/* _ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE
 * CollisionHelpers::getClosestPoint(glitch::core::line3d<float> const&, glitch::core::vector3d<float> const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54232
 * Address: 0x0029c639  Size: 0x15c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionHelpers
 * Source file candidate: CollisionHelpers.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54232
 * Status: analysis listing
 */

0029c638 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE>:
  29c638:	b5f0      	push	{r4, r5, r6, r7, lr}
  29c63a:	465f      	mov	r7, fp
  29c63c:	4656      	mov	r6, sl
  29c63e:	464d      	mov	r5, r9
  29c640:	4644      	mov	r4, r8
  29c642:	b4f0      	push	{r4, r5, r6, r7}
  29c644:	680b      	ldr	r3, [r1, #0]
  29c646:	b085      	sub	sp, #20
  29c648:	1c0c      	adds	r4, r1, #0
  29c64a:	4699      	mov	r9, r3
  29c64c:	684b      	ldr	r3, [r1, #4]
  29c64e:	1c05      	adds	r5, r0, #0
  29c650:	4692      	mov	sl, r2
  29c652:	469b      	mov	fp, r3
  29c654:	688b      	ldr	r3, [r1, #8]
  29c656:	9302      	str	r3, [sp, #8]
  29c658:	68cb      	ldr	r3, [r1, #12]
  29c65a:	4649      	mov	r1, r9
  29c65c:	1c18      	adds	r0, r3, #0
  29c65e:	9303      	str	r3, [sp, #12]
  29c660:	f7e2 e920 	blx	27e8a4 <_stack+0x1fe8a4>
  29c664:	4659      	mov	r1, fp
  29c666:	1c06      	adds	r6, r0, #0
  29c668:	6920      	ldr	r0, [r4, #16]
  29c66a:	f7e2 e91c 	blx	27e8a4 <_stack+0x1fe8a4>
  29c66e:	9902      	ldr	r1, [sp, #8]
  29c670:	1c07      	adds	r7, r0, #0
  29c672:	6960      	ldr	r0, [r4, #20]
  29c674:	f7e2 e916 	blx	27e8a4 <_stack+0x1fe8a4>
  29c678:	1c31      	adds	r1, r6, #0
  29c67a:	4680      	mov	r8, r0
  29c67c:	1c30      	adds	r0, r6, #0
  29c67e:	f7e2 ed86 	blx	27f18c <_stack+0x1ff18c>
  29c682:	1c39      	adds	r1, r7, #0
  29c684:	9000      	str	r0, [sp, #0]
  29c686:	1c38      	adds	r0, r7, #0
  29c688:	f7e2 ed80 	blx	27f18c <_stack+0x1ff18c>
  29c68c:	1c01      	adds	r1, r0, #0
  29c68e:	9800      	ldr	r0, [sp, #0]
  29c690:	f7e2 eca4 	blx	27efdc <_stack+0x1fefdc>
  29c694:	4641      	mov	r1, r8
  29c696:	9000      	str	r0, [sp, #0]
  29c698:	4640      	mov	r0, r8
  29c69a:	f7e2 ed78 	blx	27f18c <_stack+0x1ff18c>
  29c69e:	1c01      	adds	r1, r0, #0
  29c6a0:	9800      	ldr	r0, [sp, #0]
  29c6a2:	f7e2 ec9c 	blx	27efdc <_stack+0x1fefdc>
  29c6a6:	4653      	mov	r3, sl
  29c6a8:	9000      	str	r0, [sp, #0]
  29c6aa:	6818      	ldr	r0, [r3, #0]
  29c6ac:	4649      	mov	r1, r9
  29c6ae:	f7e2 e8fa 	blx	27e8a4 <_stack+0x1fe8a4>
  29c6b2:	1c31      	adds	r1, r6, #0
  29c6b4:	f7e2 ed6a 	blx	27f18c <_stack+0x1ff18c>
  29c6b8:	4653      	mov	r3, sl
  29c6ba:	9001      	str	r0, [sp, #4]
  29c6bc:	6858      	ldr	r0, [r3, #4]
  29c6be:	4659      	mov	r1, fp
  29c6c0:	f7e2 e8f0 	blx	27e8a4 <_stack+0x1fe8a4>
  29c6c4:	1c39      	adds	r1, r7, #0
  29c6c6:	f7e2 ed62 	blx	27f18c <_stack+0x1ff18c>
  29c6ca:	1c01      	adds	r1, r0, #0
  29c6cc:	9801      	ldr	r0, [sp, #4]
  29c6ce:	f7e2 ec86 	blx	27efdc <_stack+0x1fefdc>
  29c6d2:	4653      	mov	r3, sl
  29c6d4:	9001      	str	r0, [sp, #4]
  29c6d6:	6898      	ldr	r0, [r3, #8]
  29c6d8:	9902      	ldr	r1, [sp, #8]
  29c6da:	f7e2 e8e4 	blx	27e8a4 <_stack+0x1fe8a4>
  29c6de:	4641      	mov	r1, r8
  29c6e0:	f7e2 ed54 	blx	27f18c <_stack+0x1ff18c>
  29c6e4:	1c01      	adds	r1, r0, #0
  29c6e6:	9801      	ldr	r0, [sp, #4]
  29c6e8:	f7e2 ec78 	blx	27efdc <_stack+0x1fefdc>
  29c6ec:	2100      	movs	r1, #0
  29c6ee:	4682      	mov	sl, r0
  29c6f0:	9800      	ldr	r0, [sp, #0]
  29c6f2:	f7e2 e8a2 	blx	27e838 <_stack+0x1fe838>
  29c6f6:	2800      	cmp	r0, #0
  29c6f8:	d02b      	beq.n	29c752 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x11a>
  29c6fa:	4650      	mov	r0, sl
  29c6fc:	2100      	movs	r1, #0
  29c6fe:	f7e2 ea70 	blx	27ebe0 <_stack+0x1febe0>
  29c702:	2800      	cmp	r0, #0
  29c704:	d138      	bne.n	29c778 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x140>
  29c706:	9800      	ldr	r0, [sp, #0]
  29c708:	4651      	mov	r1, sl
  29c70a:	f7e2 ea6a 	blx	27ebe0 <_stack+0x1febe0>
  29c70e:	2800      	cmp	r0, #0
  29c710:	d12b      	bne.n	29c76a <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x132>
  29c712:	9900      	ldr	r1, [sp, #0]
  29c714:	4650      	mov	r0, sl
  29c716:	f7e2 ecce 	blx	27f0b4 <_stack+0x1ff0b4>
  29c71a:	1c31      	adds	r1, r6, #0
  29c71c:	1c04      	adds	r4, r0, #0
  29c71e:	f7e2 ed36 	blx	27f18c <_stack+0x1ff18c>
  29c722:	1c01      	adds	r1, r0, #0
  29c724:	4648      	mov	r0, r9
  29c726:	f7e2 ec5a 	blx	27efdc <_stack+0x1fefdc>
  29c72a:	1c39      	adds	r1, r7, #0
  29c72c:	6028      	str	r0, [r5, #0]
  29c72e:	1c20      	adds	r0, r4, #0
  29c730:	f7e2 ed2c 	blx	27f18c <_stack+0x1ff18c>
  29c734:	1c01      	adds	r1, r0, #0
  29c736:	4658      	mov	r0, fp
  29c738:	f7e2 ec50 	blx	27efdc <_stack+0x1fefdc>
  29c73c:	4641      	mov	r1, r8
  29c73e:	6068      	str	r0, [r5, #4]
  29c740:	1c20      	adds	r0, r4, #0
  29c742:	f7e2 ed24 	blx	27f18c <_stack+0x1ff18c>
  29c746:	1c01      	adds	r1, r0, #0
  29c748:	9802      	ldr	r0, [sp, #8]
  29c74a:	f7e2 ec48 	blx	27efdc <_stack+0x1fefdc>
  29c74e:	60a8      	str	r0, [r5, #8]
  29c750:	e018      	b.n	29c784 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x14c>
  29c752:	4650      	mov	r0, sl
  29c754:	2100      	movs	r1, #0
  29c756:	f7e2 e870 	blx	27e838 <_stack+0x1fe838>
  29c75a:	2800      	cmp	r0, #0
  29c75c:	d10c      	bne.n	29c778 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x140>
  29c75e:	9800      	ldr	r0, [sp, #0]
  29c760:	4651      	mov	r1, sl
  29c762:	f7e2 e86a 	blx	27e838 <_stack+0x1fe838>
  29c766:	2800      	cmp	r0, #0
  29c768:	d0d3      	beq.n	29c712 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0xda>
  29c76a:	9b03      	ldr	r3, [sp, #12]
  29c76c:	602b      	str	r3, [r5, #0]
  29c76e:	6923      	ldr	r3, [r4, #16]
  29c770:	606b      	str	r3, [r5, #4]
  29c772:	6963      	ldr	r3, [r4, #20]
  29c774:	60ab      	str	r3, [r5, #8]
  29c776:	e005      	b.n	29c784 <_ZN16CollisionHelpers15getClosestPointERKN6glitch4core6line3dIfEERKNS1_8vector3dIfEE+0x14c>
  29c778:	464b      	mov	r3, r9
  29c77a:	602b      	str	r3, [r5, #0]
  29c77c:	465b      	mov	r3, fp
  29c77e:	606b      	str	r3, [r5, #4]
  29c780:	9b02      	ldr	r3, [sp, #8]
  29c782:	60ab      	str	r3, [r5, #8]
  29c784:	b005      	add	sp, #20
  29c786:	1c28      	adds	r0, r5, #0
  29c788:	bc3c      	pop	{r2, r3, r4, r5}
  29c78a:	4690      	mov	r8, r2
  29c78c:	4699      	mov	r9, r3
  29c78e:	46a2      	mov	sl, r4
  29c790:	46ab      	mov	fp, r5
  29c792:	bdf0      	pop	{r4, r5, r6, r7, pc}
