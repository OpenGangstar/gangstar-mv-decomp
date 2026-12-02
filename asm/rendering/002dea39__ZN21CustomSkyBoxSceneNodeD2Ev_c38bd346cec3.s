/* _ZN21CustomSkyBoxSceneNodeD2Ev
 * CustomSkyBoxSceneNode::~CustomSkyBoxSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60323
 * Address: 0x002dea39  Size: 0x12c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSkyBoxSceneNode
 * Source file candidate: CustomSkyBoxSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60323
 * Status: analysis listing
 */

002dea38 <_ZN21CustomSkyBoxSceneNodeD2Ev>:
  2dea38:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dea3a:	4657      	mov	r7, sl
  2dea3c:	464e      	mov	r6, r9
  2dea3e:	4645      	mov	r5, r8
  2dea40:	b4e0      	push	{r5, r6, r7}
  2dea42:	680b      	ldr	r3, [r1, #0]
  2dea44:	4682      	mov	sl, r0
  2dea46:	4656      	mov	r6, sl
  2dea48:	6003      	str	r3, [r0, #0]
  2dea4a:	3b1c      	subs	r3, #28
  2dea4c:	681b      	ldr	r3, [r3, #0]
  2dea4e:	690a      	ldr	r2, [r1, #16]
  2dea50:	3635      	adds	r6, #53
  2dea52:	2500      	movs	r5, #0
  2dea54:	50c2      	str	r2, [r0, r3]
  2dea56:	6803      	ldr	r3, [r0, #0]
  2dea58:	694a      	ldr	r2, [r1, #20]
  2dea5a:	2780      	movs	r7, #128
  2dea5c:	3b0c      	subs	r3, #12
  2dea5e:	681b      	ldr	r3, [r3, #0]
  2dea60:	4689      	mov	r9, r1
  2dea62:	36ff      	adds	r6, #255
  2dea64:	50c2      	str	r2, [r0, r3]
  2dea66:	46a8      	mov	r8, r5
  2dea68:	007f      	lsls	r7, r7, #1
  2dea6a:	e009      	b.n	2dea80 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x48>
  2dea6c:	f2c7 fc6a 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2dea70:	1c20      	adds	r0, r4, #0
  2dea72:	f7a2 fcd7 	bl	281424 <_ZdlPv>
  2dea76:	4641      	mov	r1, r8
  2dea78:	3501      	adds	r5, #1
  2dea7a:	c602      	stmia	r6!, {r1}
  2dea7c:	42bd      	cmp	r5, r7
  2dea7e:	d00e      	beq.n	2dea9e <_ZN21CustomSkyBoxSceneNodeD2Ev+0x66>
  2dea80:	6834      	ldr	r4, [r6, #0]
  2dea82:	2c00      	cmp	r4, #0
  2dea84:	d0f7      	beq.n	2dea76 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x3e>
  2dea86:	6820      	ldr	r0, [r4, #0]
  2dea88:	2800      	cmp	r0, #0
  2dea8a:	d0f1      	beq.n	2dea70 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x38>
  2dea8c:	68a1      	ldr	r1, [r4, #8]
  2dea8e:	1a09      	subs	r1, r1, r0
  2dea90:	1089      	asrs	r1, r1, #2
  2dea92:	0089      	lsls	r1, r1, #2
  2dea94:	2980      	cmp	r1, #128
  2dea96:	d9e9      	bls.n	2dea6c <_ZN21CustomSkyBoxSceneNodeD2Ev+0x34>
  2dea98:	f7a2 fcc4 	bl	281424 <_ZdlPv>
  2dea9c:	e7e8      	b.n	2dea70 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x38>
  2dea9e:	2496      	movs	r4, #150
  2deaa0:	0064      	lsls	r4, r4, #1
  2deaa2:	4652      	mov	r2, sl
  2deaa4:	5913      	ldr	r3, [r2, r4]
  2deaa6:	2b00      	cmp	r3, #0
  2deaa8:	d00e      	beq.n	2deac8 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x90>
  2deaaa:	1d18      	adds	r0, r3, #4
  2deaac:	685b      	ldr	r3, [r3, #4]
  2deaae:	6e9b      	ldr	r3, [r3, #104]
  2deab0:	4798      	blx	r3
  2deab2:	4651      	mov	r1, sl
  2deab4:	590b      	ldr	r3, [r1, r4]
  2deab6:	681a      	ldr	r2, [r3, #0]
  2deab8:	3a10      	subs	r2, #16
  2deaba:	6810      	ldr	r0, [r2, #0]
  2deabc:	1818      	adds	r0, r3, r0
  2deabe:	f7a3 fb15 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2deac2:	4643      	mov	r3, r8
  2deac4:	4652      	mov	r2, sl
  2deac6:	5113      	str	r3, [r2, r4]
  2deac8:	2498      	movs	r4, #152
  2deaca:	0064      	lsls	r4, r4, #1
  2deacc:	4651      	mov	r1, sl
  2deace:	590b      	ldr	r3, [r1, r4]
  2dead0:	2b00      	cmp	r3, #0
  2dead2:	d00e      	beq.n	2deaf2 <_ZN21CustomSkyBoxSceneNodeD2Ev+0xba>
  2dead4:	1d18      	adds	r0, r3, #4
  2dead6:	685b      	ldr	r3, [r3, #4]
  2dead8:	6e9b      	ldr	r3, [r3, #104]
  2deada:	4798      	blx	r3
  2deadc:	4652      	mov	r2, sl
  2deade:	5913      	ldr	r3, [r2, r4]
  2deae0:	681a      	ldr	r2, [r3, #0]
  2deae2:	3a10      	subs	r2, #16
  2deae4:	6810      	ldr	r0, [r2, #0]
  2deae6:	1818      	adds	r0, r3, r0
  2deae8:	f7a3 fb00 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2deaec:	2300      	movs	r3, #0
  2deaee:	4651      	mov	r1, sl
  2deaf0:	510b      	str	r3, [r1, r4]
  2deaf2:	23b1      	movs	r3, #177
  2deaf4:	00db      	lsls	r3, r3, #3
  2deaf6:	4652      	mov	r2, sl
  2deaf8:	58d1      	ldr	r1, [r2, r3]
  2deafa:	4a16      	ldr	r2, [pc, #88]	(2deb54 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x11c>)
  2deafc:	1c13      	adds	r3, r2, #0
  2deafe:	4453      	add	r3, sl
  2deb00:	4299      	cmp	r1, r3
  2deb02:	d009      	beq.n	2deb18 <_ZN21CustomSkyBoxSceneNodeD2Ev+0xe0>
  2deb04:	4b14      	ldr	r3, [pc, #80]	(2deb58 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x120>)
  2deb06:	4652      	mov	r2, sl
  2deb08:	58d0      	ldr	r0, [r2, r3]
  2deb0a:	2800      	cmp	r0, #0
  2deb0c:	d004      	beq.n	2deb18 <_ZN21CustomSkyBoxSceneNodeD2Ev+0xe0>
  2deb0e:	1a09      	subs	r1, r1, r0
  2deb10:	2980      	cmp	r1, #128
  2deb12:	d81c      	bhi.n	2deb4e <_ZN21CustomSkyBoxSceneNodeD2Ev+0x116>
  2deb14:	f2c7 fc16 	bl	5a6344 <_ZNSt12__node_alloc13_M_deallocateEPvj>
  2deb18:	4b10      	ldr	r3, [pc, #64]	(2deb5c <_ZN21CustomSkyBoxSceneNodeD2Ev+0x124>)
  2deb1a:	1c18      	adds	r0, r3, #0
  2deb1c:	4450      	add	r0, sl
  2deb1e:	f7a5 f851 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2deb22:	21ab      	movs	r1, #171
  2deb24:	00c9      	lsls	r1, r1, #3
  2deb26:	1c08      	adds	r0, r1, #0
  2deb28:	4450      	add	r0, sl
  2deb2a:	f7a5 f84b 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2deb2e:	4a0c      	ldr	r2, [pc, #48]	(2deb60 <_ZN21CustomSkyBoxSceneNodeD2Ev+0x128>)
  2deb30:	1c10      	adds	r0, r2, #0
  2deb32:	4450      	add	r0, sl
  2deb34:	f7fe fff2 	bl	2ddb1c <_ZNSt6vectorIN6glitch4core8vector2dIfEESaIS3_EED1Ev>
  2deb38:	4649      	mov	r1, r9
  2deb3a:	4650      	mov	r0, sl
  2deb3c:	3104      	adds	r1, #4
  2deb3e:	f10b ff7b 	bl	3eaa38 <_ZN6glitch5scene10ISceneNodeD2Ev>
  2deb42:	4650      	mov	r0, sl
  2deb44:	bc1c      	pop	{r2, r3, r4}
  2deb46:	4690      	mov	r8, r2
  2deb48:	4699      	mov	r9, r3
  2deb4a:	46a2      	mov	sl, r4
  2deb4c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2deb4e:	f7a2 fc69 	bl	281424 <_ZdlPv>
  2deb52:	e7e1      	b.n	2deb18 <_ZN21CustomSkyBoxSceneNodeD2Ev+0xe0>
  2deb54:	00000584 	.word	0x00000584
  2deb58:	00000574 	.word	0x00000574
  2deb5c:	0000055c 	.word	0x0000055c
  2deb60:	00000534 	.word	0x00000534
