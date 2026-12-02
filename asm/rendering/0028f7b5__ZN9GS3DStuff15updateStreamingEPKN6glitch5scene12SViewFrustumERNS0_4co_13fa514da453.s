/* _ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE
 * GS3DStuff::updateStreaming(glitch::scene::SViewFrustum const*, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51024
 * Address: 0x0028f7b5  Size: 0xb8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51024
 * Status: analysis listing
 */

0028f7b4 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE>:
  28f7b4:	b5f0      	push	{r4, r5, r6, r7, lr}
  28f7b6:	4657      	mov	r7, sl
  28f7b8:	4646      	mov	r6, r8
  28f7ba:	b4c0      	push	{r6, r7}
  28f7bc:	4d26      	ldr	r5, [pc, #152]	(28f858 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0xa4>)
  28f7be:	4e27      	ldr	r6, [pc, #156]	(28f85c <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0xa8>)
  28f7c0:	b085      	sub	sp, #20
  28f7c2:	447d      	add	r5, pc
  28f7c4:	19ac      	adds	r4, r5, r6
  28f7c6:	6823      	ldr	r3, [r4, #0]
  28f7c8:	4680      	mov	r8, r0
  28f7ca:	468a      	mov	sl, r1
  28f7cc:	07da      	lsls	r2, r3, #31
  28f7ce:	d533      	bpl.n	28f838 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0x84>
  28f7d0:	19ac      	adds	r4, r5, r6
  28f7d2:	68a3      	ldr	r3, [r4, #8]
  28f7d4:	07da      	lsls	r2, r3, #31
  28f7d6:	d51e      	bpl.n	28f816 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0x62>
  28f7d8:	4b21      	ldr	r3, [pc, #132]	(28f860 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0xac>)
  28f7da:	58eb      	ldr	r3, [r5, r3]
  28f7dc:	19ad      	adds	r5, r5, r6
  28f7de:	686f      	ldr	r7, [r5, #4]
  28f7e0:	681c      	ldr	r4, [r3, #0]
  28f7e2:	68ee      	ldr	r6, [r5, #12]
  28f7e4:	f051 fffc 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  28f7e8:	f051 fe24 	bl	2e1434 <_ZN21CStreamTextureManager19getPoolableTexturesEv>
  28f7ec:	1c05      	adds	r5, r0, #0
  28f7ee:	f051 fff7 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  28f7f2:	f051 fe21 	bl	2e1438 <_ZN21CStreamTextureManager19getTexturesToStreamEv>
  28f7f6:	4b1b      	ldr	r3, [pc, #108]	(28f864 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0xb0>)
  28f7f8:	9003      	str	r0, [sp, #12]
  28f7fa:	4641      	mov	r1, r8
  28f7fc:	9301      	str	r3, [sp, #4]
  28f7fe:	4652      	mov	r2, sl
  28f800:	1c3b      	adds	r3, r7, #0
  28f802:	1c20      	adds	r0, r4, #0
  28f804:	9600      	str	r6, [sp, #0]
  28f806:	9502      	str	r5, [sp, #8]
  28f808:	f046 fb98 	bl	2d5f3c <_ZN25CCustomBatchGridSceneNode17updateTexturePoolEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEEfffRSt6vectorIP14CStreamTexture13GameAllocatorISB_EESF_>
  28f80c:	b005      	add	sp, #20
  28f80e:	bc0c      	pop	{r2, r3}
  28f810:	4690      	mov	r8, r2
  28f812:	469a      	mov	sl, r3
  28f814:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28f816:	1c27      	adds	r7, r4, #0
  28f818:	3708      	adds	r7, #8
  28f81a:	1c38      	adds	r0, r7, #0
  28f81c:	f7ef e9f8 	blx	27ec10 <_stack+0x1fec10>
  28f820:	2800      	cmp	r0, #0
  28f822:	d0d9      	beq.n	28f7d8 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0x24>
  28f824:	21fc      	movs	r1, #252
  28f826:	6860      	ldr	r0, [r4, #4]
  28f828:	0589      	lsls	r1, r1, #22
  28f82a:	f7ef ecb0 	blx	27f18c <_stack+0x1ff18c>
  28f82e:	60e0      	str	r0, [r4, #12]
  28f830:	1c38      	adds	r0, r7, #0
  28f832:	f7ef eb0e 	blx	27ee50 <_stack+0x1fee50>
  28f836:	e7cf      	b.n	28f7d8 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0x24>
  28f838:	1c20      	adds	r0, r4, #0
  28f83a:	f7ef e9ea 	blx	27ec10 <_stack+0x1fec10>
  28f83e:	2800      	cmp	r0, #0
  28f840:	d0c6      	beq.n	28f7d0 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0x1c>
  28f842:	4b09      	ldr	r3, [pc, #36]	(28f868 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0xb4>)
  28f844:	58eb      	ldr	r3, [r5, r3]
  28f846:	68d8      	ldr	r0, [r3, #12]
  28f848:	f7ef eaa2 	blx	27ed90 <_stack+0x1fed90>
  28f84c:	6060      	str	r0, [r4, #4]
  28f84e:	1c20      	adds	r0, r4, #0
  28f850:	f7ef eafe 	blx	27ee50 <_stack+0x1fee50>
  28f854:	e7bc      	b.n	28f7d0 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE+0x1c>
  28f856:	46c0      	nop			(mov r8, r8)
  28f858:	003e43c2 	.word	0x003e43c2
  28f85c:	0000d978 	.word	0x0000d978
  28f860:	000029ec 	.word	0x000029ec
  28f864:	459c4000 	.word	0x459c4000
  28f868:	00001354 	.word	0x00001354
