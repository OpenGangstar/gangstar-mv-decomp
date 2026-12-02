/* _ZN16PhysicAttributes5CleanEv
 * PhysicAttributes::Clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64204
 * Address: 0x002a86c9  Size: 0x2b0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64204
 * Status: analysis listing
 */

002a86c8 <_ZN16PhysicAttributes5CleanEv>:
  2a86c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a86ca:	465f      	mov	r7, fp
  2a86cc:	4656      	mov	r6, sl
  2a86ce:	464d      	mov	r5, r9
  2a86d0:	4644      	mov	r4, r8
  2a86d2:	b4f0      	push	{r4, r5, r6, r7}
  2a86d4:	4d9c      	ldr	r5, [pc, #624]	(2a8948 <_ZN16PhysicAttributes5CleanEv+0x280>)
  2a86d6:	4a9d      	ldr	r2, [pc, #628]	(2a894c <_ZN16PhysicAttributes5CleanEv+0x284>)
  2a86d8:	b089      	sub	sp, #36
  2a86da:	447d      	add	r5, pc
  2a86dc:	58ab      	ldr	r3, [r5, r2]
  2a86de:	9207      	str	r2, [sp, #28]
  2a86e0:	681b      	ldr	r3, [r3, #0]
  2a86e2:	2b00      	cmp	r3, #0
  2a86e4:	dc00      	bgt.n	2a86e8 <_ZN16PhysicAttributes5CleanEv+0x20>
  2a86e6:	e121      	b.n	2a892c <_ZN16PhysicAttributes5CleanEv+0x264>
  2a86e8:	2300      	movs	r3, #0
  2a86ea:	9301      	str	r3, [sp, #4]
  2a86ec:	4b98      	ldr	r3, [pc, #608]	(2a8950 <_ZN16PhysicAttributes5CleanEv+0x288>)
  2a86ee:	4a99      	ldr	r2, [pc, #612]	(2a8954 <_ZN16PhysicAttributes5CleanEv+0x28c>)
  2a86f0:	1c2f      	adds	r7, r5, #0
  2a86f2:	9305      	str	r3, [sp, #20]
  2a86f4:	4b98      	ldr	r3, [pc, #608]	(2a8958 <_ZN16PhysicAttributes5CleanEv+0x290>)
  2a86f6:	9204      	str	r2, [sp, #16]
  2a86f8:	4a98      	ldr	r2, [pc, #608]	(2a895c <_ZN16PhysicAttributes5CleanEv+0x294>)
  2a86fa:	9303      	str	r3, [sp, #12]
  2a86fc:	4b98      	ldr	r3, [pc, #608]	(2a8960 <_ZN16PhysicAttributes5CleanEv+0x298>)
  2a86fe:	9200      	str	r2, [sp, #0]
  2a8700:	4a98      	ldr	r2, [pc, #608]	(2a8964 <_ZN16PhysicAttributes5CleanEv+0x29c>)
  2a8702:	9306      	str	r3, [sp, #24]
  2a8704:	9b04      	ldr	r3, [sp, #16]
  2a8706:	9202      	str	r2, [sp, #8]
  2a8708:	2200      	movs	r2, #0
  2a870a:	58eb      	ldr	r3, [r5, r3]
  2a870c:	4693      	mov	fp, r2
  2a870e:	469a      	mov	sl, r3
  2a8710:	9b01      	ldr	r3, [sp, #4]
  2a8712:	46b8      	mov	r8, r7
  2a8714:	2500      	movs	r5, #0
  2a8716:	009e      	lsls	r6, r3, #2
  2a8718:	1c37      	adds	r7, r6, #0
  2a871a:	4654      	mov	r4, sl
  2a871c:	6823      	ldr	r3, [r4, #0]
  2a871e:	59de      	ldr	r6, [r3, r7]
  2a8720:	1976      	adds	r6, r6, r5
  2a8722:	6830      	ldr	r0, [r6, #0]
  2a8724:	2800      	cmp	r0, #0
  2a8726:	d001      	beq.n	2a872c <_ZN16PhysicAttributes5CleanEv+0x64>
  2a8728:	f7d8 fe76 	bl	281418 <_ZdaPv>
  2a872c:	465a      	mov	r2, fp
  2a872e:	3504      	adds	r5, #4
  2a8730:	6032      	str	r2, [r6, #0]
  2a8732:	2d10      	cmp	r5, #16
  2a8734:	d1f2      	bne.n	2a871c <_ZN16PhysicAttributes5CleanEv+0x54>
  2a8736:	9a04      	ldr	r2, [sp, #16]
  2a8738:	1c3e      	adds	r6, r7, #0
  2a873a:	4647      	mov	r7, r8
  2a873c:	58bb      	ldr	r3, [r7, r2]
  2a873e:	46a2      	mov	sl, r4
  2a8740:	681c      	ldr	r4, [r3, #0]
  2a8742:	19a4      	adds	r4, r4, r6
  2a8744:	6820      	ldr	r0, [r4, #0]
  2a8746:	2800      	cmp	r0, #0
  2a8748:	d001      	beq.n	2a874e <_ZN16PhysicAttributes5CleanEv+0x86>
  2a874a:	f7d8 fe65 	bl	281418 <_ZdaPv>
  2a874e:	465b      	mov	r3, fp
  2a8750:	6023      	str	r3, [r4, #0]
  2a8752:	9a05      	ldr	r2, [sp, #20]
  2a8754:	58bb      	ldr	r3, [r7, r2]
  2a8756:	681c      	ldr	r4, [r3, #0]
  2a8758:	19a4      	adds	r4, r4, r6
  2a875a:	6820      	ldr	r0, [r4, #0]
  2a875c:	2800      	cmp	r0, #0
  2a875e:	d001      	beq.n	2a8764 <_ZN16PhysicAttributes5CleanEv+0x9c>
  2a8760:	f7d8 fe5a 	bl	281418 <_ZdaPv>
  2a8764:	465b      	mov	r3, fp
  2a8766:	6023      	str	r3, [r4, #0]
  2a8768:	9a01      	ldr	r2, [sp, #4]
  2a876a:	0052      	lsls	r2, r2, #1
  2a876c:	4691      	mov	r9, r2
  2a876e:	9a00      	ldr	r2, [sp, #0]
  2a8770:	58bb      	ldr	r3, [r7, r2]
  2a8772:	464a      	mov	r2, r9
  2a8774:	681b      	ldr	r3, [r3, #0]
  2a8776:	5a9b      	ldrh	r3, [r3, r2]
  2a8778:	2b02      	cmp	r3, #2
  2a877a:	d926      	bls.n	2a87ca <_ZN16PhysicAttributes5CleanEv+0x102>
  2a877c:	9b03      	ldr	r3, [sp, #12]
  2a877e:	2400      	movs	r4, #0
  2a8780:	58fd      	ldr	r5, [r7, r3]
  2a8782:	e00c      	b.n	2a879e <_ZN16PhysicAttributes5CleanEv+0xd6>
  2a8784:	9a00      	ldr	r2, [sp, #0]
  2a8786:	2103      	movs	r1, #3
  2a8788:	3401      	adds	r4, #1
  2a878a:	58bb      	ldr	r3, [r7, r2]
  2a878c:	464a      	mov	r2, r9
  2a878e:	681b      	ldr	r3, [r3, #0]
  2a8790:	5a98      	ldrh	r0, [r3, r2]
  2a8792:	f7d6 ec66 	blx	27f060 <_stack+0x1ff060>
  2a8796:	0400      	lsls	r0, r0, #16
  2a8798:	0c00      	lsrs	r0, r0, #16
  2a879a:	42a0      	cmp	r0, r4
  2a879c:	dd15      	ble.n	2a87ca <_ZN16PhysicAttributes5CleanEv+0x102>
  2a879e:	682b      	ldr	r3, [r5, #0]
  2a87a0:	0062      	lsls	r2, r4, #1
  2a87a2:	599b      	ldr	r3, [r3, r6]
  2a87a4:	5ad3      	ldrh	r3, [r2, r3]
  2a87a6:	2b00      	cmp	r3, #0
  2a87a8:	d0ec      	beq.n	2a8784 <_ZN16PhysicAttributes5CleanEv+0xbc>
  2a87aa:	9a02      	ldr	r2, [sp, #8]
  2a87ac:	58bb      	ldr	r3, [r7, r2]
  2a87ae:	681a      	ldr	r2, [r3, #0]
  2a87b0:	00a3      	lsls	r3, r4, #2
  2a87b2:	5992      	ldr	r2, [r2, r6]
  2a87b4:	18d2      	adds	r2, r2, r3
  2a87b6:	6810      	ldr	r0, [r2, #0]
  2a87b8:	4690      	mov	r8, r2
  2a87ba:	2800      	cmp	r0, #0
  2a87bc:	d001      	beq.n	2a87c2 <_ZN16PhysicAttributes5CleanEv+0xfa>
  2a87be:	f7d8 fe2b 	bl	281418 <_ZdaPv>
  2a87c2:	465b      	mov	r3, fp
  2a87c4:	4642      	mov	r2, r8
  2a87c6:	6013      	str	r3, [r2, #0]
  2a87c8:	e7dc      	b.n	2a8784 <_ZN16PhysicAttributes5CleanEv+0xbc>
  2a87ca:	9a02      	ldr	r2, [sp, #8]
  2a87cc:	58bb      	ldr	r3, [r7, r2]
  2a87ce:	681c      	ldr	r4, [r3, #0]
  2a87d0:	19a4      	adds	r4, r4, r6
  2a87d2:	6820      	ldr	r0, [r4, #0]
  2a87d4:	2800      	cmp	r0, #0
  2a87d6:	d001      	beq.n	2a87dc <_ZN16PhysicAttributes5CleanEv+0x114>
  2a87d8:	f7d8 fe1e 	bl	281418 <_ZdaPv>
  2a87dc:	465b      	mov	r3, fp
  2a87de:	6023      	str	r3, [r4, #0]
  2a87e0:	9a03      	ldr	r2, [sp, #12]
  2a87e2:	58bb      	ldr	r3, [r7, r2]
  2a87e4:	681c      	ldr	r4, [r3, #0]
  2a87e6:	19a4      	adds	r4, r4, r6
  2a87e8:	6820      	ldr	r0, [r4, #0]
  2a87ea:	2800      	cmp	r0, #0
  2a87ec:	d001      	beq.n	2a87f2 <_ZN16PhysicAttributes5CleanEv+0x12a>
  2a87ee:	f7d8 fe13 	bl	281418 <_ZdaPv>
  2a87f2:	465b      	mov	r3, fp
  2a87f4:	6023      	str	r3, [r4, #0]
  2a87f6:	9a06      	ldr	r2, [sp, #24]
  2a87f8:	58bb      	ldr	r3, [r7, r2]
  2a87fa:	681b      	ldr	r3, [r3, #0]
  2a87fc:	199e      	adds	r6, r3, r6
  2a87fe:	6830      	ldr	r0, [r6, #0]
  2a8800:	2800      	cmp	r0, #0
  2a8802:	d001      	beq.n	2a8808 <_ZN16PhysicAttributes5CleanEv+0x140>
  2a8804:	f7d8 fe08 	bl	281418 <_ZdaPv>
  2a8808:	465b      	mov	r3, fp
  2a880a:	6033      	str	r3, [r6, #0]
  2a880c:	9a01      	ldr	r2, [sp, #4]
  2a880e:	3201      	adds	r2, #1
  2a8810:	9201      	str	r2, [sp, #4]
  2a8812:	9a07      	ldr	r2, [sp, #28]
  2a8814:	58bb      	ldr	r3, [r7, r2]
  2a8816:	9a01      	ldr	r2, [sp, #4]
  2a8818:	681b      	ldr	r3, [r3, #0]
  2a881a:	4293      	cmp	r3, r2
  2a881c:	dd00      	ble.n	2a8820 <_ZN16PhysicAttributes5CleanEv+0x158>
  2a881e:	e777      	b.n	2a8710 <_ZN16PhysicAttributes5CleanEv+0x48>
  2a8820:	1c3d      	adds	r5, r7, #0
  2a8822:	9a04      	ldr	r2, [sp, #16]
  2a8824:	58ab      	ldr	r3, [r5, r2]
  2a8826:	6818      	ldr	r0, [r3, #0]
  2a8828:	2800      	cmp	r0, #0
  2a882a:	d001      	beq.n	2a8830 <_ZN16PhysicAttributes5CleanEv+0x168>
  2a882c:	f7d8 fdf4 	bl	281418 <_ZdaPv>
  2a8830:	9a04      	ldr	r2, [sp, #16]
  2a8832:	58ab      	ldr	r3, [r5, r2]
  2a8834:	2200      	movs	r2, #0
  2a8836:	601a      	str	r2, [r3, #0]
  2a8838:	9a05      	ldr	r2, [sp, #20]
  2a883a:	58ab      	ldr	r3, [r5, r2]
  2a883c:	6818      	ldr	r0, [r3, #0]
  2a883e:	2800      	cmp	r0, #0
  2a8840:	d001      	beq.n	2a8846 <_ZN16PhysicAttributes5CleanEv+0x17e>
  2a8842:	f7d8 fde9 	bl	281418 <_ZdaPv>
  2a8846:	9a05      	ldr	r2, [sp, #20]
  2a8848:	58ab      	ldr	r3, [r5, r2]
  2a884a:	2200      	movs	r2, #0
  2a884c:	601a      	str	r2, [r3, #0]
  2a884e:	9a00      	ldr	r2, [sp, #0]
  2a8850:	58ab      	ldr	r3, [r5, r2]
  2a8852:	6818      	ldr	r0, [r3, #0]
  2a8854:	2800      	cmp	r0, #0
  2a8856:	d001      	beq.n	2a885c <_ZN16PhysicAttributes5CleanEv+0x194>
  2a8858:	f7d8 fdde 	bl	281418 <_ZdaPv>
  2a885c:	9a00      	ldr	r2, [sp, #0]
  2a885e:	4c42      	ldr	r4, [pc, #264]	(2a8968 <_ZN16PhysicAttributes5CleanEv+0x2a0>)
  2a8860:	58ab      	ldr	r3, [r5, r2]
  2a8862:	2200      	movs	r2, #0
  2a8864:	601a      	str	r2, [r3, #0]
  2a8866:	592b      	ldr	r3, [r5, r4]
  2a8868:	6818      	ldr	r0, [r3, #0]
  2a886a:	2800      	cmp	r0, #0
  2a886c:	d001      	beq.n	2a8872 <_ZN16PhysicAttributes5CleanEv+0x1aa>
  2a886e:	f7d8 fdd3 	bl	281418 <_ZdaPv>
  2a8872:	592b      	ldr	r3, [r5, r4]
  2a8874:	4c3d      	ldr	r4, [pc, #244]	(2a896c <_ZN16PhysicAttributes5CleanEv+0x2a4>)
  2a8876:	2200      	movs	r2, #0
  2a8878:	601a      	str	r2, [r3, #0]
  2a887a:	592b      	ldr	r3, [r5, r4]
  2a887c:	6818      	ldr	r0, [r3, #0]
  2a887e:	2800      	cmp	r0, #0
  2a8880:	d001      	beq.n	2a8886 <_ZN16PhysicAttributes5CleanEv+0x1be>
  2a8882:	f7d8 fdc9 	bl	281418 <_ZdaPv>
  2a8886:	592b      	ldr	r3, [r5, r4]
  2a8888:	2200      	movs	r2, #0
  2a888a:	601a      	str	r2, [r3, #0]
  2a888c:	9a02      	ldr	r2, [sp, #8]
  2a888e:	58ab      	ldr	r3, [r5, r2]
  2a8890:	6818      	ldr	r0, [r3, #0]
  2a8892:	2800      	cmp	r0, #0
  2a8894:	d001      	beq.n	2a889a <_ZN16PhysicAttributes5CleanEv+0x1d2>
  2a8896:	f7d8 fdbf 	bl	281418 <_ZdaPv>
  2a889a:	9a02      	ldr	r2, [sp, #8]
  2a889c:	58ab      	ldr	r3, [r5, r2]
  2a889e:	2200      	movs	r2, #0
  2a88a0:	601a      	str	r2, [r3, #0]
  2a88a2:	9a03      	ldr	r2, [sp, #12]
  2a88a4:	58ab      	ldr	r3, [r5, r2]
  2a88a6:	6818      	ldr	r0, [r3, #0]
  2a88a8:	2800      	cmp	r0, #0
  2a88aa:	d001      	beq.n	2a88b0 <_ZN16PhysicAttributes5CleanEv+0x1e8>
  2a88ac:	f7d8 fdb4 	bl	281418 <_ZdaPv>
  2a88b0:	9a03      	ldr	r2, [sp, #12]
  2a88b2:	4c2f      	ldr	r4, [pc, #188]	(2a8970 <_ZN16PhysicAttributes5CleanEv+0x2a8>)
  2a88b4:	58ab      	ldr	r3, [r5, r2]
  2a88b6:	2200      	movs	r2, #0
  2a88b8:	601a      	str	r2, [r3, #0]
  2a88ba:	592b      	ldr	r3, [r5, r4]
  2a88bc:	6818      	ldr	r0, [r3, #0]
  2a88be:	2800      	cmp	r0, #0
  2a88c0:	d001      	beq.n	2a88c6 <_ZN16PhysicAttributes5CleanEv+0x1fe>
  2a88c2:	f7d8 fda9 	bl	281418 <_ZdaPv>
  2a88c6:	592b      	ldr	r3, [r5, r4]
  2a88c8:	2200      	movs	r2, #0
  2a88ca:	601a      	str	r2, [r3, #0]
  2a88cc:	9a06      	ldr	r2, [sp, #24]
  2a88ce:	58ab      	ldr	r3, [r5, r2]
  2a88d0:	6818      	ldr	r0, [r3, #0]
  2a88d2:	2800      	cmp	r0, #0
  2a88d4:	d001      	beq.n	2a88da <_ZN16PhysicAttributes5CleanEv+0x212>
  2a88d6:	f7d8 fd9f 	bl	281418 <_ZdaPv>
  2a88da:	9a06      	ldr	r2, [sp, #24]
  2a88dc:	4c25      	ldr	r4, [pc, #148]	(2a8974 <_ZN16PhysicAttributes5CleanEv+0x2ac>)
  2a88de:	58ab      	ldr	r3, [r5, r2]
  2a88e0:	2200      	movs	r2, #0
  2a88e2:	601a      	str	r2, [r3, #0]
  2a88e4:	592b      	ldr	r3, [r5, r4]
  2a88e6:	681e      	ldr	r6, [r3, #0]
  2a88e8:	2e00      	cmp	r6, #0
  2a88ea:	d018      	beq.n	2a891e <_ZN16PhysicAttributes5CleanEv+0x256>
  2a88ec:	6830      	ldr	r0, [r6, #0]
  2a88ee:	2800      	cmp	r0, #0
  2a88f0:	d001      	beq.n	2a88f6 <_ZN16PhysicAttributes5CleanEv+0x22e>
  2a88f2:	f7d8 fd91 	bl	281418 <_ZdaPv>
  2a88f6:	2300      	movs	r3, #0
  2a88f8:	6033      	str	r3, [r6, #0]
  2a88fa:	592b      	ldr	r3, [r5, r4]
  2a88fc:	681e      	ldr	r6, [r3, #0]
  2a88fe:	6870      	ldr	r0, [r6, #4]
  2a8900:	2800      	cmp	r0, #0
  2a8902:	d001      	beq.n	2a8908 <_ZN16PhysicAttributes5CleanEv+0x240>
  2a8904:	f7d8 fd88 	bl	281418 <_ZdaPv>
  2a8908:	2300      	movs	r3, #0
  2a890a:	6073      	str	r3, [r6, #4]
  2a890c:	592b      	ldr	r3, [r5, r4]
  2a890e:	6818      	ldr	r0, [r3, #0]
  2a8910:	2800      	cmp	r0, #0
  2a8912:	d001      	beq.n	2a8918 <_ZN16PhysicAttributes5CleanEv+0x250>
  2a8914:	f7d8 fd80 	bl	281418 <_ZdaPv>
  2a8918:	592b      	ldr	r3, [r5, r4]
  2a891a:	2200      	movs	r2, #0
  2a891c:	601a      	str	r2, [r3, #0]
  2a891e:	b009      	add	sp, #36
  2a8920:	bc3c      	pop	{r2, r3, r4, r5}
  2a8922:	4690      	mov	r8, r2
  2a8924:	4699      	mov	r9, r3
  2a8926:	46a2      	mov	sl, r4
  2a8928:	46ab      	mov	fp, r5
  2a892a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a892c:	4b09      	ldr	r3, [pc, #36]	(2a8954 <_ZN16PhysicAttributes5CleanEv+0x28c>)
  2a892e:	4a08      	ldr	r2, [pc, #32]	(2a8950 <_ZN16PhysicAttributes5CleanEv+0x288>)
  2a8930:	9304      	str	r3, [sp, #16]
  2a8932:	9205      	str	r2, [sp, #20]
  2a8934:	4b09      	ldr	r3, [pc, #36]	(2a895c <_ZN16PhysicAttributes5CleanEv+0x294>)
  2a8936:	4a08      	ldr	r2, [pc, #32]	(2a8958 <_ZN16PhysicAttributes5CleanEv+0x290>)
  2a8938:	9300      	str	r3, [sp, #0]
  2a893a:	9203      	str	r2, [sp, #12]
  2a893c:	4b09      	ldr	r3, [pc, #36]	(2a8964 <_ZN16PhysicAttributes5CleanEv+0x29c>)
  2a893e:	4a08      	ldr	r2, [pc, #32]	(2a8960 <_ZN16PhysicAttributes5CleanEv+0x298>)
  2a8940:	9302      	str	r3, [sp, #8]
  2a8942:	9206      	str	r2, [sp, #24]
  2a8944:	e76d      	b.n	2a8822 <_ZN16PhysicAttributes5CleanEv+0x15a>
  2a8946:	46c0      	nop			(mov r8, r8)
  2a8948:	003cb4aa 	.word	0x003cb4aa
  2a894c:	0000342c 	.word	0x0000342c
  2a8950:	00001f88 	.word	0x00001f88
  2a8954:	00003640 	.word	0x00003640
  2a8958:	000034dc 	.word	0x000034dc
  2a895c:	00001d8c 	.word	0x00001d8c
  2a8960:	000024c4 	.word	0x000024c4
  2a8964:	00002fe0 	.word	0x00002fe0
  2a8968:	00001388 	.word	0x00001388
  2a896c:	000009ec 	.word	0x000009ec
  2a8970:	0000250c 	.word	0x0000250c
  2a8974:	00001e34 	.word	0x00001e34
