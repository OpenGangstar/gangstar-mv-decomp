/* _ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii
 * CCustomBatchGridSceneNode::SViewRectSub(CCustomBatchGridSceneNode::SViewRect const&, CCustomBatchGridSceneNode::SViewRect const&, CCustomBatchGridSceneNode::IViewCallback&, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54466
 * Address: 0x002cefe9  Size: 0x102
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54466
 * Status: analysis listing
 */

002cefe8 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii>:
  2cefe8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2cefea:	465f      	mov	r7, fp
  2cefec:	4656      	mov	r6, sl
  2cefee:	464d      	mov	r5, r9
  2ceff0:	4644      	mov	r4, r8
  2ceff2:	b4f0      	push	{r4, r5, r6, r7}
  2ceff4:	b087      	sub	sp, #28
  2ceff6:	1c15      	adds	r5, r2, #0
  2ceff8:	9a10      	ldr	r2, [sp, #64]
  2ceffa:	680f      	ldr	r7, [r1, #0]
  2ceffc:	1c1e      	adds	r6, r3, #0
  2ceffe:	4691      	mov	r9, r2
  2cf000:	688a      	ldr	r2, [r1, #8]
  2cf002:	9b11      	ldr	r3, [sp, #68]
  2cf004:	1c0c      	adds	r4, r1, #0
  2cf006:	1c10      	adds	r0, r2, #0
  2cf008:	1c39      	adds	r1, r7, #0
  2cf00a:	469a      	mov	sl, r3
  2cf00c:	4690      	mov	r8, r2
  2cf00e:	f7af ec4a 	blx	27e8a4 <_stack+0x1fe8a4>
  2cf012:	2100      	movs	r1, #0
  2cf014:	f7af eab4 	blx	27e580 <_stack+0x1fe580>
  2cf018:	2800      	cmp	r0, #0
  2cf01a:	d159      	bne.n	2cf0d0 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xe8>
  2cf01c:	68e3      	ldr	r3, [r4, #12]
  2cf01e:	6864      	ldr	r4, [r4, #4]
  2cf020:	469b      	mov	fp, r3
  2cf022:	1c20      	adds	r0, r4, #0
  2cf024:	f7af ecb6 	blx	27e994 <_stack+0x1fe994>
  2cf028:	1c04      	adds	r4, r0, #0
  2cf02a:	4658      	mov	r0, fp
  2cf02c:	f7af ecdc 	blx	27e9e8 <_stack+0x1fe9e8>
  2cf030:	f7af ecb0 	blx	27e994 <_stack+0x1fe994>
  2cf034:	9005      	str	r0, [sp, #20]
  2cf036:	1c38      	adds	r0, r7, #0
  2cf038:	f7af ecac 	blx	27e994 <_stack+0x1fe994>
  2cf03c:	9004      	str	r0, [sp, #16]
  2cf03e:	4640      	mov	r0, r8
  2cf040:	f7af ecd2 	blx	27e9e8 <_stack+0x1fe9e8>
  2cf044:	f7af eca6 	blx	27e994 <_stack+0x1fe994>
  2cf048:	1c07      	adds	r7, r0, #0
  2cf04a:	6868      	ldr	r0, [r5, #4]
  2cf04c:	f7af eca2 	blx	27e994 <_stack+0x1fe994>
  2cf050:	9003      	str	r0, [sp, #12]
  2cf052:	68e8      	ldr	r0, [r5, #12]
  2cf054:	f7af ecc8 	blx	27e9e8 <_stack+0x1fe9e8>
  2cf058:	f7af ec9c 	blx	27e994 <_stack+0x1fe994>
  2cf05c:	4683      	mov	fp, r0
  2cf05e:	6828      	ldr	r0, [r5, #0]
  2cf060:	f7af ec98 	blx	27e994 <_stack+0x1fe994>
  2cf064:	9002      	str	r0, [sp, #8]
  2cf066:	68a8      	ldr	r0, [r5, #8]
  2cf068:	f7af ecbe 	blx	27e9e8 <_stack+0x1fe9e8>
  2cf06c:	f7af ec92 	blx	27e994 <_stack+0x1fe994>
  2cf070:	9b05      	ldr	r3, [sp, #20]
  2cf072:	4680      	mov	r8, r0
  2cf074:	1c25      	adds	r5, r4, #0
  2cf076:	429c      	cmp	r4, r3
  2cf078:	da23      	bge.n	2cf0c2 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xda>
  2cf07a:	9c04      	ldr	r4, [sp, #16]
  2cf07c:	42bc      	cmp	r4, r7
  2cf07e:	db15      	blt.n	2cf0ac <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xc4>
  2cf080:	e01b      	b.n	2cf0ba <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xd2>
  2cf082:	9a02      	ldr	r2, [sp, #8]
  2cf084:	4294      	cmp	r4, r2
  2cf086:	db13      	blt.n	2cf0b0 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xc8>
  2cf088:	455d      	cmp	r5, fp
  2cf08a:	da11      	bge.n	2cf0b0 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xc8>
  2cf08c:	9b03      	ldr	r3, [sp, #12]
  2cf08e:	429d      	cmp	r5, r3
  2cf090:	db0e      	blt.n	2cf0b0 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xc8>
  2cf092:	6833      	ldr	r3, [r6, #0]
  2cf094:	4652      	mov	r2, sl
  2cf096:	9200      	str	r2, [sp, #0]
  2cf098:	68db      	ldr	r3, [r3, #12]
  2cf09a:	469c      	mov	ip, r3
  2cf09c:	1c21      	adds	r1, r4, #0
  2cf09e:	1c30      	adds	r0, r6, #0
  2cf0a0:	1c2a      	adds	r2, r5, #0
  2cf0a2:	464b      	mov	r3, r9
  2cf0a4:	3401      	adds	r4, #1
  2cf0a6:	47e0      	blx	ip
  2cf0a8:	42a7      	cmp	r7, r4
  2cf0aa:	dd06      	ble.n	2cf0ba <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xd2>
  2cf0ac:	4544      	cmp	r4, r8
  2cf0ae:	dbe8      	blt.n	2cf082 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0x9a>
  2cf0b0:	6833      	ldr	r3, [r6, #0]
  2cf0b2:	4652      	mov	r2, sl
  2cf0b4:	9200      	str	r2, [sp, #0]
  2cf0b6:	689b      	ldr	r3, [r3, #8]
  2cf0b8:	e7ef      	b.n	2cf09a <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xb2>
  2cf0ba:	9b05      	ldr	r3, [sp, #20]
  2cf0bc:	3501      	adds	r5, #1
  2cf0be:	42ab      	cmp	r3, r5
  2cf0c0:	dcdb      	bgt.n	2cf07a <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0x92>
  2cf0c2:	b007      	add	sp, #28
  2cf0c4:	bc3c      	pop	{r2, r3, r4, r5}
  2cf0c6:	4690      	mov	r8, r2
  2cf0c8:	4699      	mov	r9, r3
  2cf0ca:	46a2      	mov	sl, r4
  2cf0cc:	46ab      	mov	fp, r5
  2cf0ce:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2cf0d0:	68e2      	ldr	r2, [r4, #12]
  2cf0d2:	6864      	ldr	r4, [r4, #4]
  2cf0d4:	1c10      	adds	r0, r2, #0
  2cf0d6:	1c21      	adds	r1, r4, #0
  2cf0d8:	4693      	mov	fp, r2
  2cf0da:	f7af ebe4 	blx	27e8a4 <_stack+0x1fe8a4>
  2cf0de:	2100      	movs	r1, #0
  2cf0e0:	f7af ea4e 	blx	27e580 <_stack+0x1fe580>
  2cf0e4:	2800      	cmp	r0, #0
  2cf0e6:	d09c      	beq.n	2cf022 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0x3a>
  2cf0e8:	e7eb      	b.n	2cf0c2 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii+0xda>
