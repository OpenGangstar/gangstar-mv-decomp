/* _ZN16PhysicAttributes25AddDynamicCollisionShapesEt
 * PhysicAttributes::AddDynamicCollisionShapes(unsigned short)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67479
 * Address: 0x002b06b9  Size: 0x258
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67479
 * Status: analysis listing
 */

002b06b8 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt>:
  2b06b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b06ba:	465f      	mov	r7, fp
  2b06bc:	4656      	mov	r6, sl
  2b06be:	464d      	mov	r5, r9
  2b06c0:	4644      	mov	r4, r8
  2b06c2:	b4f0      	push	{r4, r5, r6, r7}
  2b06c4:	4a89      	ldr	r2, [pc, #548]	(2b08ec <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x234>)
  2b06c6:	4b8a      	ldr	r3, [pc, #552]	(2b08f0 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x238>)
  2b06c8:	b09b      	sub	sp, #108
  2b06ca:	4690      	mov	r8, r2
  2b06cc:	44f8      	add	r8, pc
  2b06ce:	900e      	str	r0, [sp, #56]
  2b06d0:	4640      	mov	r0, r8
  2b06d2:	58c3      	ldr	r3, [r0, r3]
  2b06d4:	008a      	lsls	r2, r1, #2
  2b06d6:	3202      	adds	r2, #2
  2b06d8:	681b      	ldr	r3, [r3, #0]
  2b06da:	0089      	lsls	r1, r1, #2
  2b06dc:	5ad2      	ldrh	r2, [r2, r3]
  2b06de:	9214      	str	r2, [sp, #80]
  2b06e0:	5acb      	ldrh	r3, [r1, r3]
  2b06e2:	2a00      	cmp	r2, #0
  2b06e4:	d100      	bne.n	2b06e8 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x30>
  2b06e6:	e0f9      	b.n	2b08dc <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x224>
  2b06e8:	005b      	lsls	r3, r3, #1
  2b06ea:	469b      	mov	fp, r3
  2b06ec:	4b81      	ldr	r3, [pc, #516]	(2b08f4 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x23c>)
  2b06ee:	4a82      	ldr	r2, [pc, #520]	(2b08f8 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x240>)
  2b06f0:	2100      	movs	r1, #0
  2b06f2:	58c3      	ldr	r3, [r0, r3]
  2b06f4:	4881      	ldr	r0, [pc, #516]	(2b08fc <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x244>)
  2b06f6:	910a      	str	r1, [sp, #40]
  2b06f8:	4699      	mov	r9, r3
  2b06fa:	4b81      	ldr	r3, [pc, #516]	(2b0900 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x248>)
  2b06fc:	920f      	str	r2, [sp, #60]
  2b06fe:	9010      	str	r0, [sp, #64]
  2b0700:	9315      	str	r3, [sp, #84]
  2b0702:	4649      	mov	r1, r9
  2b0704:	680b      	ldr	r3, [r1, #0]
  2b0706:	465a      	mov	r2, fp
  2b0708:	5a9c      	ldrh	r4, [r3, r2]
  2b070a:	4b7e      	ldr	r3, [pc, #504]	(2b0904 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x24c>)
  2b070c:	429c      	cmp	r4, r3
  2b070e:	d100      	bne.n	2b0712 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x5a>
  2b0710:	e0db      	b.n	2b08ca <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x212>
  2b0712:	990f      	ldr	r1, [sp, #60]
  2b0714:	4640      	mov	r0, r8
  2b0716:	9a15      	ldr	r2, [sp, #84]
  2b0718:	5843      	ldr	r3, [r0, r1]
  2b071a:	9910      	ldr	r1, [sp, #64]
  2b071c:	681f      	ldr	r7, [r3, #0]
  2b071e:	5883      	ldr	r3, [r0, r2]
  2b0720:	00bf      	lsls	r7, r7, #2
  2b0722:	681e      	ldr	r6, [r3, #0]
  2b0724:	5843      	ldr	r3, [r0, r1]
  2b0726:	681b      	ldr	r3, [r3, #0]
  2b0728:	59da      	ldr	r2, [r3, r7]
  2b072a:	469a      	mov	sl, r3
  2b072c:	0063      	lsls	r3, r4, #1
  2b072e:	9205      	str	r2, [sp, #20]
  2b0730:	930b      	str	r3, [sp, #44]
  2b0732:	5a9b      	ldrh	r3, [r3, r2]
  2b0734:	005d      	lsls	r5, r3, #1
  2b0736:	18ed      	adds	r5, r5, r3
  2b0738:	006d      	lsls	r5, r5, #1
  2b073a:	1975      	adds	r5, r6, r5
  2b073c:	2100      	movs	r1, #0
  2b073e:	5e68      	ldrsh	r0, [r5, r1]
  2b0740:	0080      	lsls	r0, r0, #2
  2b0742:	f7ce eb26 	blx	27ed90 <_stack+0x1fed90>
  2b0746:	9011      	str	r0, [sp, #68]
  2b0748:	2202      	movs	r2, #2
  2b074a:	5ea8      	ldrsh	r0, [r5, r2]
  2b074c:	0080      	lsls	r0, r0, #2
  2b074e:	f7ce eb20 	blx	27ed90 <_stack+0x1fed90>
  2b0752:	9008      	str	r0, [sp, #32]
  2b0754:	2304      	movs	r3, #4
  2b0756:	5ee8      	ldrsh	r0, [r5, r3]
  2b0758:	f7ce eb1a 	blx	27ed90 <_stack+0x1fed90>
  2b075c:	1c63      	adds	r3, r4, #1
  2b075e:	9009      	str	r0, [sp, #36]
  2b0760:	9805      	ldr	r0, [sp, #20]
  2b0762:	005b      	lsls	r3, r3, #1
  2b0764:	930c      	str	r3, [sp, #48]
  2b0766:	5a1b      	ldrh	r3, [r3, r0]
  2b0768:	005a      	lsls	r2, r3, #1
  2b076a:	18d3      	adds	r3, r2, r3
  2b076c:	005b      	lsls	r3, r3, #1
  2b076e:	18f3      	adds	r3, r6, r3
  2b0770:	9306      	str	r3, [sp, #24]
  2b0772:	9906      	ldr	r1, [sp, #24]
  2b0774:	1ca3      	adds	r3, r4, #2
  2b0776:	005b      	lsls	r3, r3, #1
  2b0778:	930d      	str	r3, [sp, #52]
  2b077a:	5a1b      	ldrh	r3, [r3, r0]
  2b077c:	2200      	movs	r2, #0
  2b077e:	5e88      	ldrsh	r0, [r1, r2]
  2b0780:	005d      	lsls	r5, r3, #1
  2b0782:	0080      	lsls	r0, r0, #2
  2b0784:	18ed      	adds	r5, r5, r3
  2b0786:	f7ce eb04 	blx	27ed90 <_stack+0x1fed90>
  2b078a:	9911      	ldr	r1, [sp, #68]
  2b078c:	f7ce e88a 	blx	27e8a4 <_stack+0x1fe8a4>
  2b0790:	9b06      	ldr	r3, [sp, #24]
  2b0792:	9012      	str	r0, [sp, #72]
  2b0794:	006d      	lsls	r5, r5, #1
  2b0796:	2102      	movs	r1, #2
  2b0798:	5e58      	ldrsh	r0, [r3, r1]
  2b079a:	1975      	adds	r5, r6, r5
  2b079c:	0080      	lsls	r0, r0, #2
  2b079e:	f7ce eaf8 	blx	27ed90 <_stack+0x1fed90>
  2b07a2:	9908      	ldr	r1, [sp, #32]
  2b07a4:	f7ce e87e 	blx	27e8a4 <_stack+0x1fe8a4>
  2b07a8:	9a06      	ldr	r2, [sp, #24]
  2b07aa:	9013      	str	r0, [sp, #76]
  2b07ac:	2304      	movs	r3, #4
  2b07ae:	5ed0      	ldrsh	r0, [r2, r3]
  2b07b0:	f7ce eaee 	blx	27ed90 <_stack+0x1fed90>
  2b07b4:	9909      	ldr	r1, [sp, #36]
  2b07b6:	f7ce e876 	blx	27e8a4 <_stack+0x1fe8a4>
  2b07ba:	1c06      	adds	r6, r0, #0
  2b07bc:	2100      	movs	r1, #0
  2b07be:	5e68      	ldrsh	r0, [r5, r1]
  2b07c0:	0080      	lsls	r0, r0, #2
  2b07c2:	f7ce eae6 	blx	27ed90 <_stack+0x1fed90>
  2b07c6:	9911      	ldr	r1, [sp, #68]
  2b07c8:	f7ce e86c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b07cc:	9006      	str	r0, [sp, #24]
  2b07ce:	2202      	movs	r2, #2
  2b07d0:	5ea8      	ldrsh	r0, [r5, r2]
  2b07d2:	0080      	lsls	r0, r0, #2
  2b07d4:	f7ce eadc 	blx	27ed90 <_stack+0x1fed90>
  2b07d8:	9908      	ldr	r1, [sp, #32]
  2b07da:	f7ce e864 	blx	27e8a4 <_stack+0x1fe8a4>
  2b07de:	9008      	str	r0, [sp, #32]
  2b07e0:	2304      	movs	r3, #4
  2b07e2:	5ee8      	ldrsh	r0, [r5, r3]
  2b07e4:	f7ce ead4 	blx	27ed90 <_stack+0x1fed90>
  2b07e8:	9909      	ldr	r1, [sp, #36]
  2b07ea:	f7ce e85c 	blx	27e8a4 <_stack+0x1fe8a4>
  2b07ee:	1c05      	adds	r5, r0, #0
  2b07f0:	9808      	ldr	r0, [sp, #32]
  2b07f2:	2280      	movs	r2, #128
  2b07f4:	0612      	lsls	r2, r2, #24
  2b07f6:	1881      	adds	r1, r0, r2
  2b07f8:	1c30      	adds	r0, r6, #0
  2b07fa:	f7ce ecc8 	blx	27f18c <_stack+0x1ff18c>
  2b07fe:	1c29      	adds	r1, r5, #0
  2b0800:	9007      	str	r0, [sp, #28]
  2b0802:	9813      	ldr	r0, [sp, #76]
  2b0804:	f7ce ecc2 	blx	27f18c <_stack+0x1ff18c>
  2b0808:	1c01      	adds	r1, r0, #0
  2b080a:	9807      	ldr	r0, [sp, #28]
  2b080c:	f7ce ebe6 	blx	27efdc <_stack+0x1fefdc>
  2b0810:	2380      	movs	r3, #128
  2b0812:	061b      	lsls	r3, r3, #24
  2b0814:	18e9      	adds	r1, r5, r3
  2b0816:	9007      	str	r0, [sp, #28]
  2b0818:	9812      	ldr	r0, [sp, #72]
  2b081a:	f7ce ecb8 	blx	27f18c <_stack+0x1ff18c>
  2b081e:	9906      	ldr	r1, [sp, #24]
  2b0820:	1c05      	adds	r5, r0, #0
  2b0822:	1c30      	adds	r0, r6, #0
  2b0824:	f7ce ecb2 	blx	27f18c <_stack+0x1ff18c>
  2b0828:	1c01      	adds	r1, r0, #0
  2b082a:	1c28      	adds	r0, r5, #0
  2b082c:	f7ce ebd6 	blx	27efdc <_stack+0x1fefdc>
  2b0830:	9009      	str	r0, [sp, #36]
  2b0832:	9806      	ldr	r0, [sp, #24]
  2b0834:	2280      	movs	r2, #128
  2b0836:	0612      	lsls	r2, r2, #24
  2b0838:	1881      	adds	r1, r0, r2
  2b083a:	9813      	ldr	r0, [sp, #76]
  2b083c:	f7ce eca6 	blx	27f18c <_stack+0x1ff18c>
  2b0840:	9908      	ldr	r1, [sp, #32]
  2b0842:	1c05      	adds	r5, r0, #0
  2b0844:	9812      	ldr	r0, [sp, #72]
  2b0846:	f7ce eca2 	blx	27f18c <_stack+0x1ff18c>
  2b084a:	1c01      	adds	r1, r0, #0
  2b084c:	1c28      	adds	r0, r5, #0
  2b084e:	f7ce ebc6 	blx	27efdc <_stack+0x1fefdc>
  2b0852:	2103      	movs	r1, #3
  2b0854:	9008      	str	r0, [sp, #32]
  2b0856:	1c20      	adds	r0, r4, #0
  2b0858:	f7ce ec02 	blx	27f060 <_stack+0x1ff060>
  2b085c:	4b2a      	ldr	r3, [pc, #168]	(2b0908 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x250>)
  2b085e:	0400      	lsls	r0, r0, #16
  2b0860:	0bc0      	lsrs	r0, r0, #15
  2b0862:	9006      	str	r0, [sp, #24]
  2b0864:	4640      	mov	r0, r8
  2b0866:	58c6      	ldr	r6, [r0, r3]
  2b0868:	2500      	movs	r5, #0
  2b086a:	1c3b      	adds	r3, r7, #0
  2b086c:	ac17      	add	r4, sp, #92
  2b086e:	4647      	mov	r7, r8
  2b0870:	6832      	ldr	r2, [r6, #0]
  2b0872:	9906      	ldr	r1, [sp, #24]
  2b0874:	4825      	ldr	r0, [pc, #148]	(2b090c <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x254>)
  2b0876:	58d2      	ldr	r2, [r2, r3]
  2b0878:	5952      	ldr	r2, [r2, r5]
  2b087a:	3504      	adds	r5, #4
  2b087c:	5a52      	ldrh	r2, [r2, r1]
  2b087e:	0b51      	lsrs	r1, r2, #13
  2b0880:	4002      	ands	r2, r0
  2b0882:	0050      	lsls	r0, r2, #1
  2b0884:	4684      	mov	ip, r0
  2b0886:	9807      	ldr	r0, [sp, #28]
  2b0888:	4462      	add	r2, ip
  2b088a:	6020      	str	r0, [r4, #0]
  2b088c:	9809      	ldr	r0, [sp, #36]
  2b088e:	6060      	str	r0, [r4, #4]
  2b0890:	9808      	ldr	r0, [sp, #32]
  2b0892:	60a0      	str	r0, [r4, #8]
  2b0894:	4650      	mov	r0, sl
  2b0896:	58c3      	ldr	r3, [r0, r3]
  2b0898:	980b      	ldr	r0, [sp, #44]
  2b089a:	5a18      	ldrh	r0, [r3, r0]
  2b089c:	9000      	str	r0, [sp, #0]
  2b089e:	980c      	ldr	r0, [sp, #48]
  2b08a0:	5a18      	ldrh	r0, [r3, r0]
  2b08a2:	9001      	str	r0, [sp, #4]
  2b08a4:	980d      	ldr	r0, [sp, #52]
  2b08a6:	5a1b      	ldrh	r3, [r3, r0]
  2b08a8:	980e      	ldr	r0, [sp, #56]
  2b08aa:	9302      	str	r3, [sp, #8]
  2b08ac:	1c23      	adds	r3, r4, #0
  2b08ae:	f7ff fd05 	bl	2b02bc <_ZN16PhysicAttributes18AddCollisionForTriEttN6glitch4core8vector3dIfEEttt>
  2b08b2:	2d0c      	cmp	r5, #12
  2b08b4:	d008      	beq.n	2b08c8 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x210>
  2b08b6:	990f      	ldr	r1, [sp, #60]
  2b08b8:	9810      	ldr	r0, [sp, #64]
  2b08ba:	587b      	ldr	r3, [r7, r1]
  2b08bc:	583a      	ldr	r2, [r7, r0]
  2b08be:	681b      	ldr	r3, [r3, #0]
  2b08c0:	6812      	ldr	r2, [r2, #0]
  2b08c2:	009b      	lsls	r3, r3, #2
  2b08c4:	4692      	mov	sl, r2
  2b08c6:	e7d3      	b.n	2b0870 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x1b8>
  2b08c8:	46b8      	mov	r8, r7
  2b08ca:	990a      	ldr	r1, [sp, #40]
  2b08cc:	9b14      	ldr	r3, [sp, #80]
  2b08ce:	2202      	movs	r2, #2
  2b08d0:	3101      	adds	r1, #1
  2b08d2:	910a      	str	r1, [sp, #40]
  2b08d4:	4493      	add	fp, r2
  2b08d6:	428b      	cmp	r3, r1
  2b08d8:	dd00      	ble.n	2b08dc <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x224>
  2b08da:	e712      	b.n	2b0702 <_ZN16PhysicAttributes25AddDynamicCollisionShapesEt+0x4a>
  2b08dc:	b01b      	add	sp, #108
  2b08de:	bc3c      	pop	{r2, r3, r4, r5}
  2b08e0:	4690      	mov	r8, r2
  2b08e2:	4699      	mov	r9, r3
  2b08e4:	46a2      	mov	sl, r4
  2b08e6:	46ab      	mov	fp, r5
  2b08e8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2b08ea:	46c0      	nop			(mov r8, r8)
  2b08ec:	003c34b8 	.word	0x003c34b8
  2b08f0:	00001388 	.word	0x00001388
  2b08f4:	000009ec 	.word	0x000009ec
  2b08f8:	000034bc 	.word	0x000034bc
  2b08fc:	000024c4 	.word	0x000024c4
  2b0900:	0000250c 	.word	0x0000250c
  2b0904:	0000ffff 	.word	0x0000ffff
  2b0908:	00003640 	.word	0x00003640
  2b090c:	00001fff 	.word	0x00001fff
