/* _ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo
 * PhysicAttributes::SetHeightAttributes(glitch::core::vector3d<float> const&, PhysicInfo&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69186
 * Address: 0x002ad585  Size: 0x334
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69186
 * Status: analysis listing
 */

002ad584 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo>:
  2ad584:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ad586:	465f      	mov	r7, fp
  2ad588:	4656      	mov	r6, sl
  2ad58a:	464d      	mov	r5, r9
  2ad58c:	4644      	mov	r4, r8
  2ad58e:	b4f0      	push	{r4, r5, r6, r7}
  2ad590:	b099      	sub	sp, #100
  2ad592:	4bc3      	ldr	r3, [pc, #780]	(2ad8a0 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x31c>)
  2ad594:	920f      	str	r2, [sp, #60]
  2ad596:	4ac3      	ldr	r2, [pc, #780]	(2ad8a4 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x320>)
  2ad598:	447b      	add	r3, pc
  2ad59a:	9106      	str	r1, [sp, #24]
  2ad59c:	589a      	ldr	r2, [r3, r2]
  2ad59e:	6812      	ldr	r2, [r2, #0]
  2ad5a0:	9212      	str	r2, [sp, #72]
  2ad5a2:	2a00      	cmp	r2, #0
  2ad5a4:	dc00      	bgt.n	2ad5a8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x24>
  2ad5a6:	e102      	b.n	2ad7ae <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x22a>
  2ad5a8:	4abf      	ldr	r2, [pc, #764]	(2ad8a8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x324>)
  2ad5aa:	2100      	movs	r1, #0
  2ad5ac:	910c      	str	r1, [sp, #48]
  2ad5ae:	589a      	ldr	r2, [r3, r2]
  2ad5b0:	9111      	str	r1, [sp, #68]
  2ad5b2:	6812      	ldr	r2, [r2, #0]
  2ad5b4:	9213      	str	r2, [sp, #76]
  2ad5b6:	4abd      	ldr	r2, [pc, #756]	(2ad8ac <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x328>)
  2ad5b8:	589a      	ldr	r2, [r3, r2]
  2ad5ba:	6812      	ldr	r2, [r2, #0]
  2ad5bc:	9204      	str	r2, [sp, #16]
  2ad5be:	4abc      	ldr	r2, [pc, #752]	(2ad8b0 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x32c>)
  2ad5c0:	589a      	ldr	r2, [r3, r2]
  2ad5c2:	6812      	ldr	r2, [r2, #0]
  2ad5c4:	920e      	str	r2, [sp, #56]
  2ad5c6:	4abb      	ldr	r2, [pc, #748]	(2ad8b4 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x330>)
  2ad5c8:	589b      	ldr	r3, [r3, r2]
  2ad5ca:	681b      	ldr	r3, [r3, #0]
  2ad5cc:	9310      	str	r3, [sp, #64]
  2ad5ce:	9b10      	ldr	r3, [sp, #64]
  2ad5d0:	881b      	ldrh	r3, [r3, #0]
  2ad5d2:	9307      	str	r3, [sp, #28]
  2ad5d4:	2b00      	cmp	r3, #0
  2ad5d6:	d100      	bne.n	2ad5da <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x56>
  2ad5d8:	e0dc      	b.n	2ad794 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x210>
  2ad5da:	9913      	ldr	r1, [sp, #76]
  2ad5dc:	9a0c      	ldr	r2, [sp, #48]
  2ad5de:	2502      	movs	r5, #2
  2ad5e0:	2400      	movs	r4, #0
  2ad5e2:	588b      	ldr	r3, [r1, r2]
  2ad5e4:	68db      	ldr	r3, [r3, #12]
  2ad5e6:	9308      	str	r3, [sp, #32]
  2ad5e8:	1c20      	adds	r0, r4, #0
  2ad5ea:	2103      	movs	r1, #3
  2ad5ec:	f7d1 ed38 	blx	27f060 <_stack+0x1ff060>
  2ad5f0:	9b08      	ldr	r3, [sp, #32]
  2ad5f2:	0040      	lsls	r0, r0, #1
  2ad5f4:	5ac2      	ldrh	r2, [r0, r3]
  2ad5f6:	2303      	movs	r3, #3
  2ad5f8:	4013      	ands	r3, r2
  2ad5fa:	3b01      	subs	r3, #1
  2ad5fc:	2b01      	cmp	r3, #1
  2ad5fe:	d800      	bhi.n	2ad602 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x7e>
  2ad600:	e0c2      	b.n	2ad788 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x204>
  2ad602:	990e      	ldr	r1, [sp, #56]
  2ad604:	9a0c      	ldr	r2, [sp, #48]
  2ad606:	0063      	lsls	r3, r4, #1
  2ad608:	588f      	ldr	r7, [r1, r2]
  2ad60a:	5bdb      	ldrh	r3, [r3, r7]
  2ad60c:	005e      	lsls	r6, r3, #1
  2ad60e:	18f6      	adds	r6, r6, r3
  2ad610:	9b04      	ldr	r3, [sp, #16]
  2ad612:	0076      	lsls	r6, r6, #1
  2ad614:	199e      	adds	r6, r3, r6
  2ad616:	2100      	movs	r1, #0
  2ad618:	5e70      	ldrsh	r0, [r6, r1]
  2ad61a:	0080      	lsls	r0, r0, #2
  2ad61c:	f7d1 ebb8 	blx	27ed90 <_stack+0x1fed90>
  2ad620:	4682      	mov	sl, r0
  2ad622:	2202      	movs	r2, #2
  2ad624:	5eb0      	ldrsh	r0, [r6, r2]
  2ad626:	0080      	lsls	r0, r0, #2
  2ad628:	f7d1 ebb2 	blx	27ed90 <_stack+0x1fed90>
  2ad62c:	88b6      	ldrh	r6, [r6, #4]
  2ad62e:	4681      	mov	r9, r0
  2ad630:	960b      	str	r6, [sp, #44]
  2ad632:	5b7b      	ldrh	r3, [r7, r5]
  2ad634:	197f      	adds	r7, r7, r5
  2ad636:	005e      	lsls	r6, r3, #1
  2ad638:	18f6      	adds	r6, r6, r3
  2ad63a:	9b04      	ldr	r3, [sp, #16]
  2ad63c:	0076      	lsls	r6, r6, #1
  2ad63e:	199e      	adds	r6, r3, r6
  2ad640:	2100      	movs	r1, #0
  2ad642:	5e70      	ldrsh	r0, [r6, r1]
  2ad644:	0080      	lsls	r0, r0, #2
  2ad646:	f7d1 eba4 	blx	27ed90 <_stack+0x1fed90>
  2ad64a:	4683      	mov	fp, r0
  2ad64c:	2202      	movs	r2, #2
  2ad64e:	5eb0      	ldrsh	r0, [r6, r2]
  2ad650:	0080      	lsls	r0, r0, #2
  2ad652:	f7d1 eb9e 	blx	27ed90 <_stack+0x1fed90>
  2ad656:	9002      	str	r0, [sp, #8]
  2ad658:	88b6      	ldrh	r6, [r6, #4]
  2ad65a:	960a      	str	r6, [sp, #40]
  2ad65c:	887b      	ldrh	r3, [r7, #2]
  2ad65e:	005e      	lsls	r6, r3, #1
  2ad660:	18f6      	adds	r6, r6, r3
  2ad662:	9b04      	ldr	r3, [sp, #16]
  2ad664:	0076      	lsls	r6, r6, #1
  2ad666:	199e      	adds	r6, r3, r6
  2ad668:	8871      	ldrh	r1, [r6, #2]
  2ad66a:	9b06      	ldr	r3, [sp, #24]
  2ad66c:	9105      	str	r1, [sp, #20]
  2ad66e:	88b2      	ldrh	r2, [r6, #4]
  2ad670:	9209      	str	r2, [sp, #36]
  2ad672:	6819      	ldr	r1, [r3, #0]
  2ad674:	685f      	ldr	r7, [r3, #4]
  2ad676:	4688      	mov	r8, r1
  2ad678:	1c38      	adds	r0, r7, #0
  2ad67a:	4649      	mov	r1, r9
  2ad67c:	f7d1 e912 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad680:	4651      	mov	r1, sl
  2ad682:	9001      	str	r0, [sp, #4]
  2ad684:	4658      	mov	r0, fp
  2ad686:	f7d1 e90e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad68a:	1c01      	adds	r1, r0, #0
  2ad68c:	9801      	ldr	r0, [sp, #4]
  2ad68e:	f7d1 ed7e 	blx	27f18c <_stack+0x1ff18c>
  2ad692:	4651      	mov	r1, sl
  2ad694:	9001      	str	r0, [sp, #4]
  2ad696:	4640      	mov	r0, r8
  2ad698:	f7d1 e904 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad69c:	4649      	mov	r1, r9
  2ad69e:	9003      	str	r0, [sp, #12]
  2ad6a0:	9802      	ldr	r0, [sp, #8]
  2ad6a2:	f7d1 e900 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad6a6:	1c01      	adds	r1, r0, #0
  2ad6a8:	9803      	ldr	r0, [sp, #12]
  2ad6aa:	f7d1 ed70 	blx	27f18c <_stack+0x1ff18c>
  2ad6ae:	1c01      	adds	r1, r0, #0
  2ad6b0:	9801      	ldr	r0, [sp, #4]
  2ad6b2:	f7d1 e8f8 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad6b6:	2100      	movs	r1, #0
  2ad6b8:	f7d1 ea92 	blx	27ebe0 <_stack+0x1febe0>
  2ad6bc:	2800      	cmp	r0, #0
  2ad6be:	d163      	bne.n	2ad788 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x204>
  2ad6c0:	2200      	movs	r2, #0
  2ad6c2:	5eb0      	ldrsh	r0, [r6, r2]
  2ad6c4:	0080      	lsls	r0, r0, #2
  2ad6c6:	f7d1 eb64 	blx	27ed90 <_stack+0x1fed90>
  2ad6ca:	9b05      	ldr	r3, [sp, #20]
  2ad6cc:	9001      	str	r0, [sp, #4]
  2ad6ce:	0418      	lsls	r0, r3, #16
  2ad6d0:	1380      	asrs	r0, r0, #14
  2ad6d2:	f7d1 eb5e 	blx	27ed90 <_stack+0x1fed90>
  2ad6d6:	4659      	mov	r1, fp
  2ad6d8:	1c06      	adds	r6, r0, #0
  2ad6da:	9801      	ldr	r0, [sp, #4]
  2ad6dc:	f7d1 e8e2 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad6e0:	9902      	ldr	r1, [sp, #8]
  2ad6e2:	9003      	str	r0, [sp, #12]
  2ad6e4:	1c30      	adds	r0, r6, #0
  2ad6e6:	f7d1 e8de 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad6ea:	9902      	ldr	r1, [sp, #8]
  2ad6ec:	9005      	str	r0, [sp, #20]
  2ad6ee:	1c38      	adds	r0, r7, #0
  2ad6f0:	f7d1 e8d8 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad6f4:	9903      	ldr	r1, [sp, #12]
  2ad6f6:	f7d1 ed4a 	blx	27f18c <_stack+0x1ff18c>
  2ad6fa:	4659      	mov	r1, fp
  2ad6fc:	900d      	str	r0, [sp, #52]
  2ad6fe:	4640      	mov	r0, r8
  2ad700:	f7d1 e8d0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad704:	9905      	ldr	r1, [sp, #20]
  2ad706:	f7d1 ed42 	blx	27f18c <_stack+0x1ff18c>
  2ad70a:	1c01      	adds	r1, r0, #0
  2ad70c:	980d      	ldr	r0, [sp, #52]
  2ad70e:	f7d1 e8ca 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad712:	2100      	movs	r1, #0
  2ad714:	f7d1 ea64 	blx	27ebe0 <_stack+0x1febe0>
  2ad718:	2800      	cmp	r0, #0
  2ad71a:	d135      	bne.n	2ad788 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x204>
  2ad71c:	990b      	ldr	r1, [sp, #44]
  2ad71e:	0408      	lsls	r0, r1, #16
  2ad720:	1400      	asrs	r0, r0, #16
  2ad722:	f7d1 eb36 	blx	27ed90 <_stack+0x1fed90>
  2ad726:	9a0a      	ldr	r2, [sp, #40]
  2ad728:	900d      	str	r0, [sp, #52]
  2ad72a:	0410      	lsls	r0, r2, #16
  2ad72c:	1400      	asrs	r0, r0, #16
  2ad72e:	f7d1 eb30 	blx	27ed90 <_stack+0x1fed90>
  2ad732:	9b09      	ldr	r3, [sp, #36]
  2ad734:	900a      	str	r0, [sp, #40]
  2ad736:	0418      	lsls	r0, r3, #16
  2ad738:	1400      	asrs	r0, r0, #16
  2ad73a:	f7d1 eb2a 	blx	27ed90 <_stack+0x1fed90>
  2ad73e:	1c31      	adds	r1, r6, #0
  2ad740:	900b      	str	r0, [sp, #44]
  2ad742:	1c38      	adds	r0, r7, #0
  2ad744:	f7d1 e8ae 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad748:	9901      	ldr	r1, [sp, #4]
  2ad74a:	1c07      	adds	r7, r0, #0
  2ad74c:	4650      	mov	r0, sl
  2ad74e:	f7d1 e8aa 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad752:	1c01      	adds	r1, r0, #0
  2ad754:	1c38      	adds	r0, r7, #0
  2ad756:	f7d1 ed1a 	blx	27f18c <_stack+0x1ff18c>
  2ad75a:	9901      	ldr	r1, [sp, #4]
  2ad75c:	9009      	str	r0, [sp, #36]
  2ad75e:	4640      	mov	r0, r8
  2ad760:	f7d1 e8a0 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad764:	1c31      	adds	r1, r6, #0
  2ad766:	1c07      	adds	r7, r0, #0
  2ad768:	4648      	mov	r0, r9
  2ad76a:	f7d1 e89c 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad76e:	1c01      	adds	r1, r0, #0
  2ad770:	1c38      	adds	r0, r7, #0
  2ad772:	f7d1 ed0c 	blx	27f18c <_stack+0x1ff18c>
  2ad776:	1c01      	adds	r1, r0, #0
  2ad778:	9809      	ldr	r0, [sp, #36]
  2ad77a:	f7d1 e894 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad77e:	2100      	movs	r1, #0
  2ad780:	f7d1 ea2e 	blx	27ebe0 <_stack+0x1febe0>
  2ad784:	2800      	cmp	r0, #0
  2ad786:	d019      	beq.n	2ad7bc <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x238>
  2ad788:	9b07      	ldr	r3, [sp, #28]
  2ad78a:	3403      	adds	r4, #3
  2ad78c:	3506      	adds	r5, #6
  2ad78e:	429c      	cmp	r4, r3
  2ad790:	d200      	bcs.n	2ad794 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x210>
  2ad792:	e729      	b.n	2ad5e8 <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x64>
  2ad794:	9a10      	ldr	r2, [sp, #64]
  2ad796:	9911      	ldr	r1, [sp, #68]
  2ad798:	9b0c      	ldr	r3, [sp, #48]
  2ad79a:	3202      	adds	r2, #2
  2ad79c:	9210      	str	r2, [sp, #64]
  2ad79e:	9a12      	ldr	r2, [sp, #72]
  2ad7a0:	3101      	adds	r1, #1
  2ad7a2:	3304      	adds	r3, #4
  2ad7a4:	9111      	str	r1, [sp, #68]
  2ad7a6:	930c      	str	r3, [sp, #48]
  2ad7a8:	4291      	cmp	r1, r2
  2ad7aa:	da00      	bge.n	2ad7ae <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x22a>
  2ad7ac:	e70f      	b.n	2ad5ce <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x4a>
  2ad7ae:	b019      	add	sp, #100
  2ad7b0:	bc3c      	pop	{r2, r3, r4, r5}
  2ad7b2:	4690      	mov	r8, r2
  2ad7b4:	4699      	mov	r9, r3
  2ad7b6:	46a2      	mov	sl, r4
  2ad7b8:	46ab      	mov	fp, r5
  2ad7ba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ad7bc:	a911      	add	r1, sp, #68
  2ad7be:	880a      	ldrh	r2, [r1, #0]
  2ad7c0:	990f      	ldr	r1, [sp, #60]
  2ad7c2:	4650      	mov	r0, sl
  2ad7c4:	800a      	strh	r2, [r1, #0]
  2ad7c6:	9b0f      	ldr	r3, [sp, #60]
  2ad7c8:	4651      	mov	r1, sl
  2ad7ca:	464a      	mov	r2, r9
  2ad7cc:	805c      	strh	r4, [r3, #2]
  2ad7ce:	609a      	str	r2, [r3, #8]
  2ad7d0:	6059      	str	r1, [r3, #4]
  2ad7d2:	990d      	ldr	r1, [sp, #52]
  2ad7d4:	465a      	mov	r2, fp
  2ad7d6:	611a      	str	r2, [r3, #16]
  2ad7d8:	60d9      	str	r1, [r3, #12]
  2ad7da:	9902      	ldr	r1, [sp, #8]
  2ad7dc:	ac15      	add	r4, sp, #84
  2ad7de:	6159      	str	r1, [r3, #20]
  2ad7e0:	9a0a      	ldr	r2, [sp, #40]
  2ad7e2:	619a      	str	r2, [r3, #24]
  2ad7e4:	9901      	ldr	r1, [sp, #4]
  2ad7e6:	621e      	str	r6, [r3, #32]
  2ad7e8:	61d9      	str	r1, [r3, #28]
  2ad7ea:	9a0b      	ldr	r2, [sp, #44]
  2ad7ec:	4659      	mov	r1, fp
  2ad7ee:	625a      	str	r2, [r3, #36]
  2ad7f0:	f7d1 e858 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad7f4:	9902      	ldr	r1, [sp, #8]
  2ad7f6:	4680      	mov	r8, r0
  2ad7f8:	4648      	mov	r0, r9
  2ad7fa:	f7d1 e854 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad7fe:	990a      	ldr	r1, [sp, #40]
  2ad800:	1c07      	adds	r7, r0, #0
  2ad802:	980d      	ldr	r0, [sp, #52]
  2ad804:	f7d1 e84e 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad808:	990a      	ldr	r1, [sp, #40]
  2ad80a:	1c05      	adds	r5, r0, #0
  2ad80c:	980b      	ldr	r0, [sp, #44]
  2ad80e:	f7d1 e84a 	blx	27e8a4 <_stack+0x1fe8a4>
  2ad812:	2280      	movs	r2, #128
  2ad814:	0612      	lsls	r2, r2, #24
  2ad816:	18b9      	adds	r1, r7, r2
  2ad818:	1c06      	adds	r6, r0, #0
  2ad81a:	f7d1 ecb8 	blx	27f18c <_stack+0x1ff18c>
  2ad81e:	9905      	ldr	r1, [sp, #20]
  2ad820:	4682      	mov	sl, r0
  2ad822:	1c28      	adds	r0, r5, #0
  2ad824:	f7d1 ecb2 	blx	27f18c <_stack+0x1ff18c>
  2ad828:	1c01      	adds	r1, r0, #0
  2ad82a:	4650      	mov	r0, sl
  2ad82c:	f7d1 ebd6 	blx	27efdc <_stack+0x1fefdc>
  2ad830:	2380      	movs	r3, #128
  2ad832:	061b      	lsls	r3, r3, #24
  2ad834:	18e9      	adds	r1, r5, r3
  2ad836:	9015      	str	r0, [sp, #84]
  2ad838:	9803      	ldr	r0, [sp, #12]
  2ad83a:	f7d1 eca8 	blx	27f18c <_stack+0x1ff18c>
  2ad83e:	1c31      	adds	r1, r6, #0
  2ad840:	1c05      	adds	r5, r0, #0
  2ad842:	4640      	mov	r0, r8
  2ad844:	f7d1 eca2 	blx	27f18c <_stack+0x1ff18c>
  2ad848:	1c01      	adds	r1, r0, #0
  2ad84a:	1c28      	adds	r0, r5, #0
  2ad84c:	f7d1 ebc6 	blx	27efdc <_stack+0x1fefdc>
  2ad850:	2280      	movs	r2, #128
  2ad852:	0612      	lsls	r2, r2, #24
  2ad854:	1c11      	adds	r1, r2, #0
  2ad856:	6060      	str	r0, [r4, #4]
  2ad858:	9805      	ldr	r0, [sp, #20]
  2ad85a:	4441      	add	r1, r8
  2ad85c:	f7d1 ec96 	blx	27f18c <_stack+0x1ff18c>
  2ad860:	9903      	ldr	r1, [sp, #12]
  2ad862:	1c05      	adds	r5, r0, #0
  2ad864:	1c38      	adds	r0, r7, #0
  2ad866:	f7d1 ec92 	blx	27f18c <_stack+0x1ff18c>
  2ad86a:	1c01      	adds	r1, r0, #0
  2ad86c:	1c28      	adds	r0, r5, #0
  2ad86e:	f7d1 ebb6 	blx	27efdc <_stack+0x1fefdc>
  2ad872:	60a0      	str	r0, [r4, #8]
  2ad874:	1c20      	adds	r0, r4, #0
  2ad876:	f7e2 faff 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2ad87a:	990f      	ldr	r1, [sp, #60]
  2ad87c:	6803      	ldr	r3, [r0, #0]
  2ad87e:	2201      	movs	r2, #1
  2ad880:	628b      	str	r3, [r1, #40]
  2ad882:	6843      	ldr	r3, [r0, #4]
  2ad884:	62cb      	str	r3, [r1, #44]
  2ad886:	6883      	ldr	r3, [r0, #8]
  2ad888:	630b      	str	r3, [r1, #48]
  2ad88a:	2334      	movs	r3, #52
  2ad88c:	54ca      	strb	r2, [r1, r3]
  2ad88e:	9a06      	ldr	r2, [sp, #24]
  2ad890:	6813      	ldr	r3, [r2, #0]
  2ad892:	638b      	str	r3, [r1, #56]
  2ad894:	6853      	ldr	r3, [r2, #4]
  2ad896:	63cb      	str	r3, [r1, #60]
  2ad898:	6893      	ldr	r3, [r2, #8]
  2ad89a:	640b      	str	r3, [r1, #64]
  2ad89c:	e787      	b.n	2ad7ae <_ZN16PhysicAttributes19SetHeightAttributesERKN6glitch4core8vector3dIfEER10PhysicInfo+0x22a>
  2ad89e:	46c0      	nop			(mov r8, r8)
  2ad8a0:	003c65ec 	.word	0x003c65ec
  2ad8a4:	0000342c 	.word	0x0000342c
  2ad8a8:	00003640 	.word	0x00003640
  2ad8ac:	0000250c 	.word	0x0000250c
  2ad8b0:	000024c4 	.word	0x000024c4
  2ad8b4:	00001d8c 	.word	0x00001d8c
