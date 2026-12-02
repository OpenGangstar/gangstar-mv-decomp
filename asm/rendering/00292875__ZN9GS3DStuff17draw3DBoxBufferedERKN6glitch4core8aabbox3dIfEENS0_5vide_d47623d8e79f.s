/* _ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE
 * GS3DStuff::draw3DBoxBuffered(glitch::core::aabbox3d<float> const&, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61496
 * Address: 0x00292875  Size: 0xb4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61496
 * Status: analysis listing
 */

00292874 <_ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE>:
  292874:	b5f0      	push	{r4, r5, r6, r7, lr}
  292876:	4647      	mov	r7, r8
  292878:	b480      	push	{r7}
  29287a:	b09a      	sub	sp, #104
  29287c:	ae02      	add	r6, sp, #8
  29287e:	9101      	str	r1, [sp, #4]
  292880:	1c33      	adds	r3, r6, #0
  292882:	a91a      	add	r1, sp, #104
  292884:	2200      	movs	r2, #0
  292886:	601a      	str	r2, [r3, #0]
  292888:	605a      	str	r2, [r3, #4]
  29288a:	609a      	str	r2, [r3, #8]
  29288c:	330c      	adds	r3, #12
  29288e:	428b      	cmp	r3, r1
  292890:	d1f9      	bne.n	292886 <_ZN9GS3DStuff17draw3DBoxBufferedERKN6glitch4core8aabbox3dIfEENS0_5video6SColorE+0x12>
  292892:	ad05      	add	r5, sp, #20
  292894:	1c31      	adds	r1, r6, #0
  292896:	f7fc fa4f 	bl	28ed38 <_ZNK6glitch4core8aabbox3dIfE8getEdgesEPNS0_8vector3dIfEE>
  29289a:	ac08      	add	r4, sp, #32
  29289c:	1c30      	adds	r0, r6, #0
  29289e:	1c29      	adds	r1, r5, #0
  2928a0:	9a01      	ldr	r2, [sp, #4]
  2928a2:	f7ff ff5b 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2928a6:	1c30      	adds	r0, r6, #0
  2928a8:	1c21      	adds	r1, r4, #0
  2928aa:	9a01      	ldr	r2, [sp, #4]
  2928ac:	f7ff ff56 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2928b0:	ab0e      	add	r3, sp, #56
  2928b2:	1c19      	adds	r1, r3, #0
  2928b4:	1c30      	adds	r0, r6, #0
  2928b6:	9a01      	ldr	r2, [sp, #4]
  2928b8:	ae0b      	add	r6, sp, #44
  2928ba:	4698      	mov	r8, r3
  2928bc:	af11      	add	r7, sp, #68
  2928be:	f7ff ff4d 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2928c2:	1c31      	adds	r1, r6, #0
  2928c4:	1c28      	adds	r0, r5, #0
  2928c6:	9a01      	ldr	r2, [sp, #4]
  2928c8:	f7ff ff48 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2928cc:	1c39      	adds	r1, r7, #0
  2928ce:	1c28      	adds	r0, r5, #0
  2928d0:	9a01      	ldr	r2, [sp, #4]
  2928d2:	f7ff ff43 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2928d6:	ad14      	add	r5, sp, #80
  2928d8:	1c31      	adds	r1, r6, #0
  2928da:	1c20      	adds	r0, r4, #0
  2928dc:	9a01      	ldr	r2, [sp, #4]
  2928de:	f7ff ff3d 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2928e2:	1c29      	adds	r1, r5, #0
  2928e4:	1c20      	adds	r0, r4, #0
  2928e6:	9a01      	ldr	r2, [sp, #4]
  2928e8:	ac17      	add	r4, sp, #92
  2928ea:	f7ff ff37 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2928ee:	1c30      	adds	r0, r6, #0
  2928f0:	1c21      	adds	r1, r4, #0
  2928f2:	9a01      	ldr	r2, [sp, #4]
  2928f4:	f7ff ff32 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  2928f8:	4640      	mov	r0, r8
  2928fa:	1c39      	adds	r1, r7, #0
  2928fc:	9a01      	ldr	r2, [sp, #4]
  2928fe:	f7ff ff2d 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292902:	4640      	mov	r0, r8
  292904:	1c29      	adds	r1, r5, #0
  292906:	9a01      	ldr	r2, [sp, #4]
  292908:	f7ff ff28 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  29290c:	1c38      	adds	r0, r7, #0
  29290e:	1c21      	adds	r1, r4, #0
  292910:	9a01      	ldr	r2, [sp, #4]
  292912:	f7ff ff23 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292916:	1c28      	adds	r0, r5, #0
  292918:	9a01      	ldr	r2, [sp, #4]
  29291a:	1c21      	adds	r1, r4, #0
  29291c:	f7ff ff1e 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292920:	b01a      	add	sp, #104
  292922:	bc04      	pop	{r2}
  292924:	4690      	mov	r8, r2
  292926:	bdf0      	pop	{r4, r5, r6, r7, pc}
