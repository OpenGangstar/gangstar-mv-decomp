/* _ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE
 * GS3DStuff::FindAMesh(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55495
 * Address: 0x0029075d  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55495
 * Status: analysis listing
 */

0029075c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE>:
  29075c:	b5f0      	push	{r4, r5, r6, r7, lr}
  29075e:	4647      	mov	r7, r8
  290760:	b480      	push	{r7}
  290762:	6802      	ldr	r2, [r0, #0]
  290764:	23b8      	movs	r3, #184
  290766:	1c04      	adds	r4, r0, #0
  290768:	58d3      	ldr	r3, [r2, r3]
  29076a:	2100      	movs	r1, #0
  29076c:	4798      	blx	r3
  29076e:	6823      	ldr	r3, [r4, #0]
  290770:	26bc      	movs	r6, #188
  290772:	1c20      	adds	r0, r4, #0
  290774:	599b      	ldr	r3, [r3, r6]
  290776:	4798      	blx	r3
  290778:	4d2e      	ldr	r5, [pc, #184]	(290834 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xd8>)
  29077a:	4b2f      	ldr	r3, [pc, #188]	(290838 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xdc>)
  29077c:	447d      	add	r5, pc
  29077e:	4298      	cmp	r0, r3
  290780:	d024      	beq.n	2907cc <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x70>
  290782:	6823      	ldr	r3, [r4, #0]
  290784:	1c20      	adds	r0, r4, #0
  290786:	599b      	ldr	r3, [r3, r6]
  290788:	4798      	blx	r3
  29078a:	4b2c      	ldr	r3, [pc, #176]	(29083c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xe0>)
  29078c:	4298      	cmp	r0, r3
  29078e:	d01d      	beq.n	2907cc <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x70>
  290790:	23f4      	movs	r3, #244
  290792:	58e6      	ldr	r6, [r4, r3]
  290794:	4b2a      	ldr	r3, [pc, #168]	(290840 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xe4>)
  290796:	1c27      	adds	r7, r4, #0
  290798:	37f4      	adds	r7, #244
  29079a:	18ed      	adds	r5, r5, r3
  29079c:	46a8      	mov	r8, r5
  29079e:	42b7      	cmp	r7, r6
  2907a0:	d046      	beq.n	290830 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xd4>
  2907a2:	1c33      	adds	r3, r6, #0
  2907a4:	1e5a      	subs	r2, r3, #1
  2907a6:	4193      	sbcs	r3, r2
  2907a8:	1f30      	subs	r0, r6, #4
  2907aa:	425b      	negs	r3, r3
  2907ac:	4018      	ands	r0, r3
  2907ae:	f7ff ffd5 	bl	29075c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE>
  2907b2:	1e05      	subs	r5, r0, #0
  2907b4:	d03a      	beq.n	29082c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xd0>
  2907b6:	1c20      	adds	r0, r4, #0
  2907b8:	4641      	mov	r1, r8
  2907ba:	f159 ff9b 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  2907be:	4285      	cmp	r5, r0
  2907c0:	d034      	beq.n	29082c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xd0>
  2907c2:	1c2c      	adds	r4, r5, #0
  2907c4:	1c20      	adds	r0, r4, #0
  2907c6:	bc04      	pop	{r2}
  2907c8:	4690      	mov	r8, r2
  2907ca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2907cc:	6823      	ldr	r3, [r4, #0]
  2907ce:	1c20      	adds	r0, r4, #0
  2907d0:	6d5b      	ldr	r3, [r3, #84]
  2907d2:	4798      	blx	r3
  2907d4:	491b      	ldr	r1, [pc, #108]	(290844 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xe8>)
  2907d6:	1869      	adds	r1, r5, r1
  2907d8:	f7ee ec18 	blx	27f00c <_stack+0x1ff00c>
  2907dc:	2800      	cmp	r0, #0
  2907de:	d1d7      	bne.n	290790 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x34>
  2907e0:	6823      	ldr	r3, [r4, #0]
  2907e2:	1c20      	adds	r0, r4, #0
  2907e4:	6d5b      	ldr	r3, [r3, #84]
  2907e6:	4798      	blx	r3
  2907e8:	4917      	ldr	r1, [pc, #92]	(290848 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xec>)
  2907ea:	1869      	adds	r1, r5, r1
  2907ec:	f7ee ec0e 	blx	27f00c <_stack+0x1ff00c>
  2907f0:	2800      	cmp	r0, #0
  2907f2:	d1cd      	bne.n	290790 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x34>
  2907f4:	6823      	ldr	r3, [r4, #0]
  2907f6:	1c20      	adds	r0, r4, #0
  2907f8:	6d5b      	ldr	r3, [r3, #84]
  2907fa:	4798      	blx	r3
  2907fc:	4913      	ldr	r1, [pc, #76]	(29084c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xf0>)
  2907fe:	1869      	adds	r1, r5, r1
  290800:	f7ee ec04 	blx	27f00c <_stack+0x1ff00c>
  290804:	2800      	cmp	r0, #0
  290806:	d1c3      	bne.n	290790 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x34>
  290808:	6823      	ldr	r3, [r4, #0]
  29080a:	1c20      	adds	r0, r4, #0
  29080c:	6d5b      	ldr	r3, [r3, #84]
  29080e:	4798      	blx	r3
  290810:	490f      	ldr	r1, [pc, #60]	(290850 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xf4>)
  290812:	1869      	adds	r1, r5, r1
  290814:	f7ee ebfa 	blx	27f00c <_stack+0x1ff00c>
  290818:	2800      	cmp	r0, #0
  29081a:	d1b9      	bne.n	290790 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x34>
  29081c:	4908      	ldr	r1, [pc, #32]	(290840 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0xe4>)
  29081e:	1c20      	adds	r0, r4, #0
  290820:	1869      	adds	r1, r5, r1
  290822:	f159 ff67 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  290826:	2800      	cmp	r0, #0
  290828:	d1b2      	bne.n	290790 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x34>
  29082a:	e7cb      	b.n	2907c4 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x68>
  29082c:	6836      	ldr	r6, [r6, #0]
  29082e:	e7b6      	b.n	29079e <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x42>
  290830:	2400      	movs	r4, #0
  290832:	e7c7      	b.n	2907c4 <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE+0x68>
  290834:	003e3408 	.word	0x003e3408
  290838:	6d656164 	.word	0x6d656164
  29083c:	73656164 	.word	0x73656164
  290840:	fff4485c 	.word	0xfff4485c
  290844:	fff44844 	.word	0xfff44844
  290848:	fff4484c 	.word	0xfff4484c
  29084c:	fff5cd98 	.word	0xfff5cd98
  290850:	fff44854 	.word	0xfff44854
