/* _ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb
 * Character::bindAnimation(CharacterAnimator::AnimationInfo&, glitch::scene::ISceneNode*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66469
 * Address: 0x00311135  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66469
 * Status: analysis listing
 */

00311134 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb>:
  311134:	b5f0      	push	{r4, r5, r6, r7, lr}
  311136:	465f      	mov	r7, fp
  311138:	4656      	mov	r6, sl
  31113a:	464d      	mov	r5, r9
  31113c:	4644      	mov	r4, r8
  31113e:	b4f0      	push	{r4, r5, r6, r7}
  311140:	4c46      	ldr	r4, [pc, #280]	(31125c <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x128>)
  311142:	b083      	sub	sp, #12
  311144:	1c0f      	adds	r7, r1, #0
  311146:	46a1      	mov	r9, r4
  311148:	44f9      	add	r9, pc
  31114a:	1c04      	adds	r4, r0, #0
  31114c:	1c16      	adds	r6, r2, #0
  31114e:	469b      	mov	fp, r3
  311150:	2a00      	cmp	r2, #0
  311152:	d053      	beq.n	3111fc <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0xc8>
  311154:	6832      	ldr	r2, [r6, #0]
  311156:	23c8      	movs	r3, #200
  311158:	1c30      	adds	r0, r6, #0
  31115a:	58d3      	ldr	r3, [r2, r3]
  31115c:	4798      	blx	r3
  31115e:	2800      	cmp	r0, #0
  311160:	d04e      	beq.n	311200 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0xcc>
  311162:	6943      	ldr	r3, [r0, #20]
  311164:	22f4      	movs	r2, #244
  311166:	1992      	adds	r2, r2, r6
  311168:	617b      	str	r3, [r7, #20]
  31116a:	6983      	ldr	r3, [r0, #24]
  31116c:	4690      	mov	r8, r2
  31116e:	61bb      	str	r3, [r7, #24]
  311170:	23f4      	movs	r3, #244
  311172:	58f4      	ldr	r4, [r6, r3]
  311174:	23c8      	movs	r3, #200
  311176:	469a      	mov	sl, r3
  311178:	e00d      	b.n	311196 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x62>
  31117a:	1c23      	adds	r3, r4, #0
  31117c:	1e5a      	subs	r2, r3, #1
  31117e:	4193      	sbcs	r3, r2
  311180:	425b      	negs	r3, r3
  311182:	1f25      	subs	r5, r4, #4
  311184:	401d      	ands	r5, r3
  311186:	682b      	ldr	r3, [r5, #0]
  311188:	4652      	mov	r2, sl
  31118a:	1c28      	adds	r0, r5, #0
  31118c:	589b      	ldr	r3, [r3, r2]
  31118e:	4798      	blx	r3
  311190:	2800      	cmp	r0, #0
  311192:	d128      	bne.n	3111e6 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0xb2>
  311194:	6824      	ldr	r4, [r4, #0]
  311196:	45a0      	cmp	r8, r4
  311198:	d1ef      	bne.n	31117a <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x46>
  31119a:	4931      	ldr	r1, [pc, #196]	(311260 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x12c>)
  31119c:	1c30      	adds	r0, r6, #0
  31119e:	4449      	add	r1, r9
  3111a0:	f0d9 faa8 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3111a4:	492f      	ldr	r1, [pc, #188]	(311264 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x130>)
  3111a6:	6038      	str	r0, [r7, #0]
  3111a8:	1c30      	adds	r0, r6, #0
  3111aa:	4449      	add	r1, r9
  3111ac:	f0d9 faa2 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3111b0:	492d      	ldr	r1, [pc, #180]	(311268 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x134>)
  3111b2:	60b8      	str	r0, [r7, #8]
  3111b4:	1c30      	adds	r0, r6, #0
  3111b6:	4449      	add	r1, r9
  3111b8:	f0d9 fa9c 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3111bc:	465a      	mov	r2, fp
  3111be:	60f8      	str	r0, [r7, #12]
  3111c0:	2a00      	cmp	r2, #0
  3111c2:	d009      	beq.n	3111d8 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0xa4>
  3111c4:	f771 f920 	bl	282408 <_ZN11Application11GetInstanceEv>
  3111c8:	4b28      	ldr	r3, [pc, #160]	(31126c <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x138>)
  3111ca:	68b9      	ldr	r1, [r7, #8]
  3111cc:	58c3      	ldr	r3, [r0, r3]
  3111ce:	69db      	ldr	r3, [r3, #28]
  3111d0:	6858      	ldr	r0, [r3, #4]
  3111d2:	6803      	ldr	r3, [r0, #0]
  3111d4:	6ddb      	ldr	r3, [r3, #92]
  3111d6:	4798      	blx	r3
  3111d8:	b003      	add	sp, #12
  3111da:	bc3c      	pop	{r2, r3, r4, r5}
  3111dc:	4690      	mov	r8, r2
  3111de:	4699      	mov	r9, r3
  3111e0:	46a2      	mov	sl, r4
  3111e2:	46ab      	mov	fp, r5
  3111e4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3111e6:	6832      	ldr	r2, [r6, #0]
  3111e8:	23b8      	movs	r3, #184
  3111ea:	1c30      	adds	r0, r6, #0
  3111ec:	58d3      	ldr	r3, [r2, r3]
  3111ee:	2100      	movs	r1, #0
  3111f0:	4798      	blx	r3
  3111f2:	1c28      	adds	r0, r5, #0
  3111f4:	f77f fab2 	bl	29075c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE>
  3111f8:	6078      	str	r0, [r7, #4]
  3111fa:	e7ce      	b.n	31119a <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x66>
  3111fc:	6906      	ldr	r6, [r0, #16]
  3111fe:	e7a9      	b.n	311154 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x20>
  311200:	1c20      	adds	r0, r4, #0
  311202:	f7fc fb35 	bl	30d870 <_ZN9Character22getAnimationDataBaseIDEv>
  311206:	4d1a      	ldr	r5, [pc, #104]	(311270 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x13c>)
  311208:	4a1a      	ldr	r2, [pc, #104]	(311274 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x140>)
  31120a:	2301      	movs	r3, #1
  31120c:	444d      	add	r5, r9
  31120e:	4680      	mov	r8, r0
  311210:	1c29      	adds	r1, r5, #0
  311212:	2038      	movs	r0, #56
  311214:	f770 f984 	bl	281520 <_Z11CustomAllocjPKcii>
  311218:	4641      	mov	r1, r8
  31121a:	1c04      	adds	r4, r0, #0
  31121c:	f024 fb16 	bl	33584c <_ZN17SceneAnimationSetC1Ei>
  311220:	22ee      	movs	r2, #238
  311222:	1c29      	adds	r1, r5, #0
  311224:	0112      	lsls	r2, r2, #4
  311226:	2301      	movs	r3, #1
  311228:	617c      	str	r4, [r7, #20]
  31122a:	2058      	movs	r0, #88
  31122c:	f770 f978 	bl	281520 <_Z11CustomAllocjPKcii>
  311230:	1c04      	adds	r4, r0, #0
  311232:	f021 fc9b 	bl	332b6c <_ZN20AnimatorTreeSelectorC1Ev>
  311236:	61bc      	str	r4, [r7, #24]
  311238:	697a      	ldr	r2, [r7, #20]
  31123a:	2301      	movs	r3, #1
  31123c:	1c20      	adds	r0, r4, #0
  31123e:	1c31      	adds	r1, r6, #0
  311240:	9300      	str	r3, [sp, #0]
  311242:	f023 f871 	bl	334328 <_ZN20AnimatorTreeSelector11createTreesEPN6glitch5scene10ISceneNodeEP17SceneAnimationSetbb>
  311246:	4b0c      	ldr	r3, [pc, #48]	(311278 <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x144>)
  311248:	464c      	mov	r4, r9
  31124a:	1c30      	adds	r0, r6, #0
  31124c:	58e3      	ldr	r3, [r4, r3]
  31124e:	681a      	ldr	r2, [r3, #0]
  311250:	3201      	adds	r2, #1
  311252:	601a      	str	r2, [r3, #0]
  311254:	f77f fa82 	bl	29075c <_ZN9GS3DStuff9FindAMeshEPN6glitch5scene10ISceneNodeE>
  311258:	6078      	str	r0, [r7, #4]
  31125a:	e79e      	b.n	31119a <_ZN9Character13bindAnimationERN17CharacterAnimator13AnimationInfoEPN6glitch5scene10ISceneNodeEb+0x66>
  31125c:	00362a3c 	.word	0x00362a3c
  311260:	fff498b8 	.word	0xfff498b8
  311264:	fff498c4 	.word	0xfff498c4
  311268:	fff498d0 	.word	0xfff498d0
  31126c:	000179bc 	.word	0x000179bc
  311270:	fff49878 	.word	0xfff49878
  311274:	00000edf 	.word	0x00000edf
  311278:	00001d54 	.word	0x00001d54
