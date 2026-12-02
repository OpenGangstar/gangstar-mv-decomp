/* _ZN30CustomSceneNodeAnimatorBlenderC1Ev
 * CustomSceneNodeAnimatorBlender::CustomSceneNodeAnimatorBlender()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62676
 * Address: 0x003339b1  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorBlender; source-marker subsystem differs:characters
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62676
 * Status: analysis listing
 */

003339b0 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev>:
  3339b0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3339b2:	2201      	movs	r2, #1
  3339b4:	2390      	movs	r3, #144
  3339b6:	4d26      	ldr	r5, [pc, #152]	(333a50 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev+0xa0>)
  3339b8:	50c2      	str	r2, [r0, r3]
  3339ba:	4b26      	ldr	r3, [pc, #152]	(333a54 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev+0xa4>)
  3339bc:	447d      	add	r5, pc
  3339be:	b09f      	sub	sp, #124
  3339c0:	58eb      	ldr	r3, [r5, r3]
  3339c2:	278c      	movs	r7, #140
  3339c4:	4e24      	ldr	r6, [pc, #144]	(333a58 <_ZN30CustomSceneNodeAnimatorBlenderC1Ev+0xa8>)
  3339c6:	3308      	adds	r3, #8
  3339c8:	1c04      	adds	r4, r0, #0
  3339ca:	51c3      	str	r3, [r0, r7]
  3339cc:	2100      	movs	r1, #0
  3339ce:	4668      	mov	r0, sp
  3339d0:	2270      	movs	r2, #112
  3339d2:	f74a efc2 	blx	27e958 <_stack+0x1fe958>
  3339d6:	4669      	mov	r1, sp
  3339d8:	2270      	movs	r2, #112
  3339da:	1c20      	adds	r0, r4, #0
  3339dc:	f74b e966 	blx	27ecac <_stack+0x1fecac>
  3339e0:	59ae      	ldr	r6, [r5, r6]
  3339e2:	1c20      	adds	r0, r4, #0
  3339e4:	1c31      	adds	r1, r6, #0
  3339e6:	3108      	adds	r1, #8
  3339e8:	f169 fb58 	bl	49d09c <_ZN6glitch7collada18ISceneNodeAnimatorC2Ev>
  3339ec:	6873      	ldr	r3, [r6, #4]
  3339ee:	6a32      	ldr	r2, [r6, #32]
  3339f0:	b01f      	add	sp, #124
  3339f2:	6023      	str	r3, [r4, #0]
  3339f4:	3b0c      	subs	r3, #12
  3339f6:	681b      	ldr	r3, [r3, #0]
  3339f8:	1c20      	adds	r0, r4, #0
  3339fa:	50e2      	str	r2, [r4, r3]
  3339fc:	2300      	movs	r3, #0
  3339fe:	227c      	movs	r2, #124
  333a00:	54a3      	strb	r3, [r4, r2]
  333a02:	4a16      	ldr	r2, [pc, #88]	(333a5c <_ZN30CustomSceneNodeAnimatorBlenderC1Ev+0xac>)
  333a04:	62a3      	str	r3, [r4, #40]
  333a06:	62e3      	str	r3, [r4, #44]
  333a08:	58aa      	ldr	r2, [r5, r2]
  333a0a:	6323      	str	r3, [r4, #48]
  333a0c:	6363      	str	r3, [r4, #52]
  333a0e:	1c11      	adds	r1, r2, #0
  333a10:	310c      	adds	r1, #12
  333a12:	6021      	str	r1, [r4, #0]
  333a14:	32b4      	adds	r2, #180
  333a16:	31c0      	adds	r1, #192
  333a18:	63a3      	str	r3, [r4, #56]
  333a1a:	63e3      	str	r3, [r4, #60]
  333a1c:	6423      	str	r3, [r4, #64]
  333a1e:	6463      	str	r3, [r4, #68]
  333a20:	64a3      	str	r3, [r4, #72]
  333a22:	64e3      	str	r3, [r4, #76]
  333a24:	6523      	str	r3, [r4, #80]
  333a26:	6563      	str	r3, [r4, #84]
  333a28:	65a3      	str	r3, [r4, #88]
  333a2a:	65e3      	str	r3, [r4, #92]
  333a2c:	6623      	str	r3, [r4, #96]
  333a2e:	6663      	str	r3, [r4, #100]
  333a30:	66a3      	str	r3, [r4, #104]
  333a32:	66e3      	str	r3, [r4, #108]
  333a34:	6763      	str	r3, [r4, #116]
  333a36:	67a3      	str	r3, [r4, #120]
  333a38:	51e1      	str	r1, [r4, r7]
  333a3a:	6722      	str	r2, [r4, #112]
  333a3c:	2280      	movs	r2, #128
  333a3e:	50a3      	str	r3, [r4, r2]
  333a40:	2284      	movs	r2, #132
  333a42:	50a3      	str	r3, [r4, r2]
  333a44:	392c      	subs	r1, #44
  333a46:	2288      	movs	r2, #136
  333a48:	6061      	str	r1, [r4, #4]
  333a4a:	50a3      	str	r3, [r4, r2]
  333a4c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  333a4e:	46c0      	nop			(mov r8, r8)
  333a50:	003401c8 	.word	0x003401c8
  333a54:	00001f2c 	.word	0x00001f2c
  333a58:	000032f4 	.word	0x000032f4
  333a5c:	00001410 	.word	0x00001410
