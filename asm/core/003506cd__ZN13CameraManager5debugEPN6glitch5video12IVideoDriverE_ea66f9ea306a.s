/* _ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE
 * CameraManager::debug(glitch::video::IVideoDriver*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54883
 * Address: 0x003506cd  Size: 0x140
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CameraManager
 * Source file candidate: CameraManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54883
 * Status: analysis listing
 */

003506cc <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE>:
  3506cc:	b5f0      	push	{r4, r5, r6, r7, lr}
  3506ce:	4657      	mov	r7, sl
  3506d0:	464e      	mov	r6, r9
  3506d2:	4645      	mov	r5, r8
  3506d4:	b4e0      	push	{r5, r6, r7}
  3506d6:	4b49      	ldr	r3, [pc, #292]	(3507fc <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x130>)
  3506d8:	4a49      	ldr	r2, [pc, #292]	(350800 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x134>)
  3506da:	1c05      	adds	r5, r0, #0
  3506dc:	447b      	add	r3, pc
  3506de:	589c      	ldr	r4, [r3, r2]
  3506e0:	b092      	sub	sp, #72
  3506e2:	2100      	movs	r1, #0
  3506e4:	6823      	ldr	r3, [r4, #0]
  3506e6:	26a0      	movs	r6, #160
  3506e8:	6958      	ldr	r0, [r3, #20]
  3506ea:	6803      	ldr	r3, [r0, #0]
  3506ec:	6c9b      	ldr	r3, [r3, #72]
  3506ee:	4798      	blx	r3
  3506f0:	6823      	ldr	r3, [r4, #0]
  3506f2:	ac0d      	add	r4, sp, #52
  3506f4:	1c20      	adds	r0, r4, #0
  3506f6:	1d19      	adds	r1, r3, #4
  3506f8:	685b      	ldr	r3, [r3, #4]
  3506fa:	6ddb      	ldr	r3, [r3, #92]
  3506fc:	4798      	blx	r3
  3506fe:	6828      	ldr	r0, [r5, #0]
  350700:	6803      	ldr	r3, [r0, #0]
  350702:	599b      	ldr	r3, [r3, r6]
  350704:	4798      	blx	r3
  350706:	6828      	ldr	r0, [r5, #0]
  350708:	2384      	movs	r3, #132
  35070a:	005b      	lsls	r3, r3, #1
  35070c:	6802      	ldr	r2, [r0, #0]
  35070e:	58d3      	ldr	r3, [r2, r3]
  350710:	4798      	blx	r3
  350712:	1c07      	adds	r7, r0, #0
  350714:	6828      	ldr	r0, [r5, #0]
  350716:	ad0a      	add	r5, sp, #40
  350718:	6803      	ldr	r3, [r0, #0]
  35071a:	599b      	ldr	r3, [r3, r6]
  35071c:	4798      	blx	r3
  35071e:	1c06      	adds	r6, r0, #0
  350720:	6871      	ldr	r1, [r6, #4]
  350722:	6878      	ldr	r0, [r7, #4]
  350724:	f72e e8be 	blx	27e8a4 <_stack+0x1fe8a4>
  350728:	6831      	ldr	r1, [r6, #0]
  35072a:	4680      	mov	r8, r0
  35072c:	6838      	ldr	r0, [r7, #0]
  35072e:	f72e e8ba 	blx	27e8a4 <_stack+0x1fe8a4>
  350732:	4643      	mov	r3, r8
  350734:	606b      	str	r3, [r5, #4]
  350736:	2300      	movs	r3, #0
  350738:	900a      	str	r0, [sp, #40]
  35073a:	60ab      	str	r3, [r5, #8]
  35073c:	1c28      	adds	r0, r5, #0
  35073e:	4698      	mov	r8, r3
  350740:	f73f fb9a 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  350744:	9b0d      	ldr	r3, [sp, #52]
  350746:	68a0      	ldr	r0, [r4, #8]
  350748:	492e      	ldr	r1, [pc, #184]	(350804 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x138>)
  35074a:	469a      	mov	sl, r3
  35074c:	f72e ec46 	blx	27efdc <_stack+0x1fefdc>
  350750:	6866      	ldr	r6, [r4, #4]
  350752:	ac07      	add	r4, sp, #28
  350754:	4653      	mov	r3, sl
  350756:	1c07      	adds	r7, r0, #0
  350758:	6066      	str	r6, [r4, #4]
  35075a:	60a0      	str	r0, [r4, #8]
  35075c:	492a      	ldr	r1, [pc, #168]	(350808 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x13c>)
  35075e:	6868      	ldr	r0, [r5, #4]
  350760:	9307      	str	r3, [sp, #28]
  350762:	f72e ed14 	blx	27f18c <_stack+0x1ff18c>
  350766:	1c01      	adds	r1, r0, #0
  350768:	1c30      	adds	r0, r6, #0
  35076a:	f72e ec38 	blx	27efdc <_stack+0x1fefdc>
  35076e:	4926      	ldr	r1, [pc, #152]	(350808 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x13c>)
  350770:	1c06      	adds	r6, r0, #0
  350772:	68a8      	ldr	r0, [r5, #8]
  350774:	f72e ed0a 	blx	27f18c <_stack+0x1ff18c>
  350778:	1c01      	adds	r1, r0, #0
  35077a:	1c38      	adds	r0, r7, #0
  35077c:	f72e ec2e 	blx	27efdc <_stack+0x1fefdc>
  350780:	4921      	ldr	r1, [pc, #132]	(350808 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x13c>)
  350782:	1c05      	adds	r5, r0, #0
  350784:	980a      	ldr	r0, [sp, #40]
  350786:	f72e ed02 	blx	27f18c <_stack+0x1ff18c>
  35078a:	1c01      	adds	r1, r0, #0
  35078c:	4650      	mov	r0, sl
  35078e:	f72e ec26 	blx	27efdc <_stack+0x1fefdc>
  350792:	af04      	add	r7, sp, #16
  350794:	60bd      	str	r5, [r7, #8]
  350796:	2501      	movs	r5, #1
  350798:	ab11      	add	r3, sp, #68
  35079a:	426d      	negs	r5, r5
  35079c:	607e      	str	r6, [r7, #4]
  35079e:	2600      	movs	r6, #0
  3507a0:	701e      	strb	r6, [r3, #0]
  3507a2:	705d      	strb	r5, [r3, #1]
  3507a4:	709e      	strb	r6, [r3, #2]
  3507a6:	70dd      	strb	r5, [r3, #3]
  3507a8:	9a11      	ldr	r2, [sp, #68]
  3507aa:	9004      	str	r0, [sp, #16]
  3507ac:	1c39      	adds	r1, r7, #0
  3507ae:	1c20      	adds	r0, r4, #0
  3507b0:	f741 ffd4 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3507b4:	6860      	ldr	r0, [r4, #4]
  3507b6:	4641      	mov	r1, r8
  3507b8:	f72e ec10 	blx	27efdc <_stack+0x1fefdc>
  3507bc:	4912      	ldr	r1, [pc, #72]	(350808 <_ZN13CameraManager5debugEPN6glitch5video12IVideoDriverE+0x13c>)
  3507be:	4682      	mov	sl, r0
  3507c0:	68a0      	ldr	r0, [r4, #8]
  3507c2:	f72e ec0c 	blx	27efdc <_stack+0x1fefdc>
  3507c6:	4641      	mov	r1, r8
  3507c8:	4681      	mov	r9, r0
  3507ca:	9807      	ldr	r0, [sp, #28]
  3507cc:	f72e ec06 	blx	27efdc <_stack+0x1fefdc>
  3507d0:	af01      	add	r7, sp, #4
  3507d2:	4653      	mov	r3, sl
  3507d4:	607b      	str	r3, [r7, #4]
  3507d6:	464b      	mov	r3, r9
  3507d8:	60bb      	str	r3, [r7, #8]
  3507da:	ab10      	add	r3, sp, #64
  3507dc:	701d      	strb	r5, [r3, #0]
  3507de:	705e      	strb	r6, [r3, #1]
  3507e0:	709e      	strb	r6, [r3, #2]
  3507e2:	70dd      	strb	r5, [r3, #3]
  3507e4:	9001      	str	r0, [sp, #4]
  3507e6:	1c39      	adds	r1, r7, #0
  3507e8:	9a10      	ldr	r2, [sp, #64]
  3507ea:	1c20      	adds	r0, r4, #0
  3507ec:	f741 ffb6 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  3507f0:	b012      	add	sp, #72
  3507f2:	bc1c      	pop	{r2, r3, r4}
  3507f4:	4690      	mov	r8, r2
  3507f6:	4699      	mov	r9, r3
  3507f8:	46a2      	mov	sl, r4
  3507fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3507fc:	003234a8 	.word	0x003234a8
  350800:	00002844 	.word	0x00002844
  350804:	43480000 	.word	0x43480000
  350808:	42c80000 	.word	0x42c80000
