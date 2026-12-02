/* _ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE
 * CustomSceneNodeAnimatorSet::CustomSceneNodeAnimatorSet(glitch::collada::CAnimationSet*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69510
 * Address: 0x00335995  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSet; source-marker subsystem differs:characters
 * Source file candidate: SceneAnimationSet.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69510
 * Status: analysis listing
 */

00335994 <_ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE>:
  335994:	b530      	push	{r4, r5, lr}
  335996:	2301      	movs	r3, #1
  335998:	4d16      	ldr	r5, [pc, #88]	(3359f4 <_ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE+0x60>)
  33599a:	66c3      	str	r3, [r0, #108]
  33599c:	4b16      	ldr	r3, [pc, #88]	(3359f8 <_ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE+0x64>)
  33599e:	447d      	add	r5, pc
  3359a0:	b083      	sub	sp, #12
  3359a2:	58eb      	ldr	r3, [r5, r3]
  3359a4:	1c04      	adds	r4, r0, #0
  3359a6:	3308      	adds	r3, #8
  3359a8:	6683      	str	r3, [r0, #104]
  3359aa:	9101      	str	r1, [sp, #4]
  3359ac:	2900      	cmp	r1, #0
  3359ae:	d002      	beq.n	3359b6 <_ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE+0x22>
  3359b0:	684b      	ldr	r3, [r1, #4]
  3359b2:	3301      	adds	r3, #1
  3359b4:	604b      	str	r3, [r1, #4]
  3359b6:	4911      	ldr	r1, [pc, #68]	(3359fc <_ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE+0x68>)
  3359b8:	1c20      	adds	r0, r4, #0
  3359ba:	aa01      	add	r2, sp, #4
  3359bc:	5869      	ldr	r1, [r5, r1]
  3359be:	3104      	adds	r1, #4
  3359c0:	f164 fafa 	bl	499fb8 <_ZN6glitch7collada21CSceneNodeAnimatorSetC2ERKN5boost13intrusive_ptrINS0_13CAnimationSetEEE>
  3359c4:	9801      	ldr	r0, [sp, #4]
  3359c6:	2800      	cmp	r0, #0
  3359c8:	d001      	beq.n	3359ce <_ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE+0x3a>
  3359ca:	f74c fb8f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  3359ce:	2300      	movs	r3, #0
  3359d0:	2264      	movs	r2, #100
  3359d2:	54a3      	strb	r3, [r4, r2]
  3359d4:	65e3      	str	r3, [r4, #92]
  3359d6:	6623      	str	r3, [r4, #96]
  3359d8:	4b09      	ldr	r3, [pc, #36]	(335a00 <_ZN26CustomSceneNodeAnimatorSetC1EPN6glitch7collada13CAnimationSetE+0x6c>)
  3359da:	b003      	add	sp, #12
  3359dc:	1c20      	adds	r0, r4, #0
  3359de:	58eb      	ldr	r3, [r5, r3]
  3359e0:	1c1a      	adds	r2, r3, #0
  3359e2:	320c      	adds	r2, #12
  3359e4:	6022      	str	r2, [r4, #0]
  3359e6:	32c4      	adds	r2, #196
  3359e8:	66a2      	str	r2, [r4, #104]
  3359ea:	33b8      	adds	r3, #184
  3359ec:	3a2c      	subs	r2, #44
  3359ee:	6062      	str	r2, [r4, #4]
  3359f0:	65a3      	str	r3, [r4, #88]
  3359f2:	bd30      	pop	{r4, r5, pc}
  3359f4:	0033e1e6 	.word	0x0033e1e6
  3359f8:	00001f2c 	.word	0x00001f2c
  3359fc:	00002990 	.word	0x00002990
  335a00:	00002814 	.word	0x00002814
