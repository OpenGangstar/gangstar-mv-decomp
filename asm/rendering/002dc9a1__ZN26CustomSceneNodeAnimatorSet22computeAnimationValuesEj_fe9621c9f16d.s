/* _ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj
 * CustomSceneNodeAnimatorSet::computeAnimationValues(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49526
 * Address: 0x002dc9a1  Size: 0x150
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49526
 * Status: analysis listing
 */

002dc9a0 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj>:
  2dc9a0:	b5f0      	push	{r4, r5, r6, r7, lr}
  2dc9a2:	465f      	mov	r7, fp
  2dc9a4:	4656      	mov	r6, sl
  2dc9a6:	464d      	mov	r5, r9
  2dc9a8:	4644      	mov	r4, r8
  2dc9aa:	b4f0      	push	{r4, r5, r6, r7}
  2dc9ac:	4f4e      	ldr	r7, [pc, #312]	(2dcae8 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x148>)
  2dc9ae:	6e03      	ldr	r3, [r0, #96]
  2dc9b0:	b091      	sub	sp, #68
  2dc9b2:	447f      	add	r7, pc
  2dc9b4:	1c05      	adds	r5, r0, #0
  2dc9b6:	1c0c      	adds	r4, r1, #0
  2dc9b8:	2b00      	cmp	r3, #0
  2dc9ba:	dc00      	bgt.n	2dc9be <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x1e>
  2dc9bc:	e08a      	b.n	2dcad4 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x134>
  2dc9be:	f1bf fe8d 	bl	49c6dc <_ZN6glitch7collada18ISceneNodeAnimator10updateTimeEj>
  2dc9c2:	682b      	ldr	r3, [r5, #0]
  2dc9c4:	1c28      	adds	r0, r5, #0
  2dc9c6:	6c5b      	ldr	r3, [r3, #68]
  2dc9c8:	4798      	blx	r3
  2dc9ca:	2800      	cmp	r0, #0
  2dc9cc:	d100      	bne.n	2dc9d0 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x30>
  2dc9ce:	e084      	b.n	2dcada <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x13a>
  2dc9d0:	6840      	ldr	r0, [r0, #4]
  2dc9d2:	9006      	str	r0, [sp, #24]
  2dc9d4:	68eb      	ldr	r3, [r5, #12]
  2dc9d6:	6a68      	ldr	r0, [r5, #36]
  2dc9d8:	3b01      	subs	r3, #1
  2dc9da:	1c19      	adds	r1, r3, #0
  2dc9dc:	1e4b      	subs	r3, r1, #1
  2dc9de:	4199      	sbcs	r1, r3
  2dc9e0:	9107      	str	r1, [sp, #28]
  2dc9e2:	6d29      	ldr	r1, [r5, #80]
  2dc9e4:	f1bc f8c2 	bl	498b6c <_ZN6glitch7collada13CAnimationSet11getDatabaseEi>
  2dc9e8:	6803      	ldr	r3, [r0, #0]
  2dc9ea:	6a5b      	ldr	r3, [r3, #36]
  2dc9ec:	6a1b      	ldr	r3, [r3, #32]
  2dc9ee:	695b      	ldr	r3, [r3, #20]
  2dc9f0:	1c1a      	adds	r2, r3, #0
  2dc9f2:	1e53      	subs	r3, r2, #1
  2dc9f4:	419a      	sbcs	r2, r3
  2dc9f6:	466b      	mov	r3, sp
  2dc9f8:	3324      	adds	r3, #36
  2dc9fa:	735a      	strb	r2, [r3, #13]
  2dc9fc:	9204      	str	r2, [sp, #16]
  2dc9fe:	9305      	str	r3, [sp, #20]
  2dca00:	6dea      	ldr	r2, [r5, #92]
  2dca02:	4b3a      	ldr	r3, [pc, #232]	(2dcaec <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x14c>)
  2dca04:	0051      	lsls	r1, r2, #1
  2dca06:	469a      	mov	sl, r3
  2dca08:	58fb      	ldr	r3, [r7, r3]
  2dca0a:	188a      	adds	r2, r1, r2
  2dca0c:	0092      	lsls	r2, r2, #2
  2dca0e:	1899      	adds	r1, r3, r2
  2dca10:	6849      	ldr	r1, [r1, #4]
  2dca12:	58d3      	ldr	r3, [r2, r3]
  2dca14:	1acb      	subs	r3, r1, r3
  2dca16:	109b      	asrs	r3, r3, #2
  2dca18:	2b00      	cmp	r3, #0
  2dca1a:	d03b      	beq.n	2dca94 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0xf4>
  2dca1c:	2158      	movs	r1, #88
  2dca1e:	466a      	mov	r2, sp
  2dca20:	1949      	adds	r1, r1, r5
  2dca22:	3234      	adds	r2, #52
  2dca24:	468b      	mov	fp, r1
  2dca26:	2600      	movs	r6, #0
  2dca28:	2400      	movs	r4, #0
  2dca2a:	9203      	str	r2, [sp, #12]
  2dca2c:	46b8      	mov	r8, r7
  2dca2e:	4658      	mov	r0, fp
  2dca30:	1c21      	adds	r1, r4, #0
  2dca32:	f7ff fabf 	bl	2dbfb4 <_ZNK29CustomSceneNodeAnimatorFilter10isFilteredEi>
  2dca36:	2800      	cmp	r0, #0
  2dca38:	d11c      	bne.n	2dca74 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0xd4>
  2dca3a:	6aab      	ldr	r3, [r5, #40]
  2dca3c:	00b6      	lsls	r6, r6, #2
  2dca3e:	46b1      	mov	r9, r6
  2dca40:	599f      	ldr	r7, [r3, r6]
  2dca42:	2f00      	cmp	r7, #0
  2dca44:	d016      	beq.n	2dca74 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0xd4>
  2dca46:	6ce9      	ldr	r1, [r5, #76]
  2dca48:	6a68      	ldr	r0, [r5, #36]
  2dca4a:	1861      	adds	r1, r4, r1
  2dca4c:	f1bc f892 	bl	498b74 <_ZNK6glitch7collada13CAnimationSet10getBindingEi>
  2dca50:	6843      	ldr	r3, [r0, #4]
  2dca52:	1c06      	adds	r6, r0, #0
  2dca54:	9302      	str	r3, [sp, #8]
  2dca56:	2b00      	cmp	r3, #0
  2dca58:	d009      	beq.n	2dca6e <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0xce>
  2dca5a:	682b      	ldr	r3, [r5, #0]
  2dca5c:	1c21      	adds	r1, r4, #0
  2dca5e:	1c28      	adds	r0, r5, #0
  2dca60:	6f5b      	ldr	r3, [r3, #116]
  2dca62:	4798      	blx	r3
  2dca64:	9902      	ldr	r1, [sp, #8]
  2dca66:	1c02      	adds	r2, r0, #0
  2dca68:	1c38      	adds	r0, r7, #0
  2dca6a:	f7a2 e920 	blx	27ecac <_stack+0x1fecac>
  2dca6e:	6833      	ldr	r3, [r6, #0]
  2dca70:	2b02      	cmp	r3, #2
  2dca72:	d016      	beq.n	2dcaa2 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x102>
  2dca74:	6dea      	ldr	r2, [r5, #92]
  2dca76:	4641      	mov	r1, r8
  2dca78:	4451      	add	r1, sl
  2dca7a:	680b      	ldr	r3, [r1, #0]
  2dca7c:	0051      	lsls	r1, r2, #1
  2dca7e:	188a      	adds	r2, r1, r2
  2dca80:	0092      	lsls	r2, r2, #2
  2dca82:	1899      	adds	r1, r3, r2
  2dca84:	6849      	ldr	r1, [r1, #4]
  2dca86:	58d3      	ldr	r3, [r2, r3]
  2dca88:	3401      	adds	r4, #1
  2dca8a:	1c26      	adds	r6, r4, #0
  2dca8c:	1ac9      	subs	r1, r1, r3
  2dca8e:	1089      	asrs	r1, r1, #2
  2dca90:	42a1      	cmp	r1, r4
  2dca92:	d8cc      	bhi.n	2dca2e <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x8e>
  2dca94:	b011      	add	sp, #68
  2dca96:	bc3c      	pop	{r2, r3, r4, r5}
  2dca98:	4690      	mov	r8, r2
  2dca9a:	4699      	mov	r9, r3
  2dca9c:	46a2      	mov	sl, r4
  2dca9e:	46ab      	mov	fp, r5
  2dcaa0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2dcaa2:	9906      	ldr	r1, [sp, #24]
  2dcaa4:	1c28      	adds	r0, r5, #0
  2dcaa6:	68b6      	ldr	r6, [r6, #8]
  2dcaa8:	f1bc fa28 	bl	498efc <_ZN6glitch7collada21CSceneNodeAnimatorSet16getAnimationDataEi>
  2dcaac:	9903      	ldr	r1, [sp, #12]
  2dcaae:	9a05      	ldr	r2, [sp, #20]
  2dcab0:	9b04      	ldr	r3, [sp, #16]
  2dcab2:	600e      	str	r6, [r1, #0]
  2dcab4:	6048      	str	r0, [r1, #4]
  2dcab6:	608a      	str	r2, [r1, #8]
  2dcab8:	2b00      	cmp	r3, #0
  2dcaba:	d109      	bne.n	2dcad0 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x130>
  2dcabc:	6c2b      	ldr	r3, [r5, #64]
  2dcabe:	444b      	add	r3, r9
  2dcac0:	9907      	ldr	r1, [sp, #28]
  2dcac2:	9803      	ldr	r0, [sp, #12]
  2dcac4:	1c3a      	adds	r2, r7, #0
  2dcac6:	9100      	str	r1, [sp, #0]
  2dcac8:	9906      	ldr	r1, [sp, #24]
  2dcaca:	f1c0 fddf 	bl	49d68c <_ZNK6glitch7collada18SAnimationAccessor8getValueEiPvRib>
  2dcace:	e7d1      	b.n	2dca74 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0xd4>
  2dcad0:	6c2b      	ldr	r3, [r5, #64]
  2dcad2:	e7f5      	b.n	2dcac0 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x120>
  2dcad4:	f1bc fada 	bl	49908c <_ZN6glitch7collada21CSceneNodeAnimatorSet22computeAnimationValuesEj>
  2dcad8:	e7dc      	b.n	2dca94 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0xf4>
  2dcada:	1c20      	adds	r0, r4, #0
  2dcadc:	6969      	ldr	r1, [r5, #20]
  2dcade:	f7a2 ea36 	blx	27ef4c <_stack+0x1fef4c>
  2dcae2:	9106      	str	r1, [sp, #24]
  2dcae4:	e776      	b.n	2dc9d4 <_ZN26CustomSceneNodeAnimatorSet22computeAnimationValuesEj+0x34>
  2dcae6:	46c0      	nop			(mov r8, r8)
  2dcae8:	003971d2 	.word	0x003971d2
  2dcaec:	00001ca4 	.word	0x00001ca4
