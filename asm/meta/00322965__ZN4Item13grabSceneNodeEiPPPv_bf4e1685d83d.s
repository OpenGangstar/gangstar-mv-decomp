/* _ZN4Item13grabSceneNodeEiPPPv
 * Item::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56051
 * Address: 0x00322965  Size: 0xf0
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56051
 * Status: analysis listing
 */

00322964 <_ZN4Item13grabSceneNodeEiPPPv>:
  322964:	b5f0      	push	{r4, r5, r6, r7, lr}
  322966:	465f      	mov	r7, fp
  322968:	4656      	mov	r6, sl
  32296a:	464d      	mov	r5, r9
  32296c:	4644      	mov	r4, r8
  32296e:	b4f0      	push	{r4, r5, r6, r7}
  322970:	b089      	sub	sp, #36
  322972:	2102      	movs	r1, #2
  322974:	2700      	movs	r7, #0
  322976:	aa07      	add	r2, sp, #28
  322978:	1c04      	adds	r4, r0, #0
  32297a:	9707      	str	r7, [sp, #28]
  32297c:	f00d f944 	bl	32fc08 <_ZN14Transformation13grabSceneNodeEiPPPv>
  322980:	9b07      	ldr	r3, [sp, #28]
  322982:	2662      	movs	r6, #98
  322984:	6925      	ldr	r5, [r4, #16]
  322986:	685a      	ldr	r2, [r3, #4]
  322988:	53a2      	strh	r2, [r4, r6]
  32298a:	681b      	ldr	r3, [r3, #0]
  32298c:	65e3      	str	r3, [r4, #92]
  32298e:	f790 ffcb 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  322992:	5fa1      	ldrsh	r1, [r4, r6]
  322994:	2300      	movs	r3, #0
  322996:	2200      	movs	r2, #0
  322998:	9700      	str	r7, [sp, #0]
  32299a:	f791 fae1 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  32299e:	64e0      	str	r0, [r4, #76]
  3229a0:	1c20      	adds	r0, r4, #0
  3229a2:	6de6      	ldr	r6, [r4, #92]
  3229a4:	f77f f97c 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  3229a8:	1e73      	subs	r3, r6, #1
  3229aa:	419e      	sbcs	r6, r3
  3229ac:	1c03      	adds	r3, r0, #0
  3229ae:	3b21      	subs	r3, #33
  3229b0:	425a      	negs	r2, r3
  3229b2:	4153      	adcs	r3, r2
  3229b4:	1c20      	adds	r0, r4, #0
  3229b6:	2101      	movs	r1, #1
  3229b8:	1c32      	adds	r2, r6, #0
  3229ba:	f7ff fb59 	bl	322070 <_ZN4Item7animateEbbb>
  3229be:	6de0      	ldr	r0, [r4, #92]
  3229c0:	2800      	cmp	r0, #0
  3229c2:	d03f      	beq.n	322a44 <_ZN4Item13grabSceneNodeEiPPPv+0xe0>
  3229c4:	6ce6      	ldr	r6, [r4, #76]
  3229c6:	2394      	movs	r3, #148
  3229c8:	6832      	ldr	r2, [r6, #0]
  3229ca:	58d7      	ldr	r7, [r2, r3]
  3229cc:	6802      	ldr	r2, [r0, #0]
  3229ce:	2390      	movs	r3, #144
  3229d0:	58d3      	ldr	r3, [r2, r3]
  3229d2:	4798      	blx	r3
  3229d4:	1c01      	adds	r1, r0, #0
  3229d6:	1c30      	adds	r0, r6, #0
  3229d8:	47b8      	blx	r7
  3229da:	6ce6      	ldr	r6, [r4, #76]
  3229dc:	23a4      	movs	r3, #164
  3229de:	1c28      	adds	r0, r5, #0
  3229e0:	6832      	ldr	r2, [r6, #0]
  3229e2:	58d3      	ldr	r3, [r2, r3]
  3229e4:	22a0      	movs	r2, #160
  3229e6:	4690      	mov	r8, r2
  3229e8:	9303      	str	r3, [sp, #12]
  3229ea:	682b      	ldr	r3, [r5, #0]
  3229ec:	589b      	ldr	r3, [r3, r2]
  3229ee:	4798      	blx	r3
  3229f0:	1c07      	adds	r7, r0, #0
  3229f2:	6de0      	ldr	r0, [r4, #92]
  3229f4:	4642      	mov	r2, r8
  3229f6:	6803      	ldr	r3, [r0, #0]
  3229f8:	589b      	ldr	r3, [r3, r2]
  3229fa:	4798      	blx	r3
  3229fc:	4680      	mov	r8, r0
  3229fe:	4643      	mov	r3, r8
  322a00:	6859      	ldr	r1, [r3, #4]
  322a02:	6878      	ldr	r0, [r7, #4]
  322a04:	f75c eaea 	blx	27efdc <_stack+0x1fefdc>
  322a08:	4642      	mov	r2, r8
  322a0a:	6891      	ldr	r1, [r2, #8]
  322a0c:	4681      	mov	r9, r0
  322a0e:	68b8      	ldr	r0, [r7, #8]
  322a10:	f75c eae4 	blx	27efdc <_stack+0x1fefdc>
  322a14:	4642      	mov	r2, r8
  322a16:	6811      	ldr	r1, [r2, #0]
  322a18:	ab04      	add	r3, sp, #16
  322a1a:	4683      	mov	fp, r0
  322a1c:	6838      	ldr	r0, [r7, #0]
  322a1e:	469a      	mov	sl, r3
  322a20:	f75c eadc 	blx	27efdc <_stack+0x1fefdc>
  322a24:	4653      	mov	r3, sl
  322a26:	464a      	mov	r2, r9
  322a28:	605a      	str	r2, [r3, #4]
  322a2a:	465a      	mov	r2, fp
  322a2c:	609a      	str	r2, [r3, #8]
  322a2e:	9004      	str	r0, [sp, #16]
  322a30:	4651      	mov	r1, sl
  322a32:	1c30      	adds	r0, r6, #0
  322a34:	9b03      	ldr	r3, [sp, #12]
  322a36:	4798      	blx	r3
  322a38:	6ce0      	ldr	r0, [r4, #76]
  322a3a:	23b8      	movs	r3, #184
  322a3c:	2100      	movs	r1, #0
  322a3e:	6802      	ldr	r2, [r0, #0]
  322a40:	58d3      	ldr	r3, [r2, r3]
  322a42:	4798      	blx	r3
  322a44:	b009      	add	sp, #36
  322a46:	1c28      	adds	r0, r5, #0
  322a48:	bc3c      	pop	{r2, r3, r4, r5}
  322a4a:	4690      	mov	r8, r2
  322a4c:	4699      	mov	r9, r3
  322a4e:	46a2      	mov	sl, r4
  322a50:	46ab      	mov	fp, r5
  322a52:	bdf0      	pop	{r4, r5, r6, r7, pc}
