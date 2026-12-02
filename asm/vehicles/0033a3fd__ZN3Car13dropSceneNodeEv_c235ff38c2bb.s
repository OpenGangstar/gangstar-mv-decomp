/* _ZN3Car13dropSceneNodeEv
 * Car::dropSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48467
 * Address: 0x0033a3fd  Size: 0x6c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Car
 * Source file candidate: Car.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48467
 * Status: analysis listing
 */

0033a3fc <_ZN3Car13dropSceneNodeEv>:
  33a3fc:	b5f0      	push	{r4, r5, r6, r7, lr}
  33a3fe:	4657      	mov	r7, sl
  33a400:	464e      	mov	r6, r9
  33a402:	4645      	mov	r5, r8
  33a404:	b4e0      	push	{r5, r6, r7}
  33a406:	1c04      	adds	r4, r0, #0
  33a408:	f011 fba8 	bl	34bb5c <_ZN7Vehicle13dropSceneNodeEv>
  33a40c:	f779 fa8c 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  33a410:	239f      	movs	r3, #159
  33a412:	009b      	lsls	r3, r3, #2
  33a414:	58e2      	ldr	r2, [r4, r3]
  33a416:	4681      	mov	r9, r0
  33a418:	2a00      	cmp	r2, #0
  33a41a:	d004      	beq.n	33a426 <_ZN3Car13dropSceneNodeEv+0x2a>
  33a41c:	2384      	movs	r3, #132
  33a41e:	00db      	lsls	r3, r3, #3
  33a420:	58e1      	ldr	r1, [r4, r3]
  33a422:	f779 f815 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  33a426:	2384      	movs	r3, #132
  33a428:	58e3      	ldr	r3, [r4, r3]
  33a42a:	2b00      	cmp	r3, #0
  33a42c:	dd14      	ble.n	33a458 <_ZN3Car13dropSceneNodeEv+0x5c>
  33a42e:	4f0d      	ldr	r7, [pc, #52]	(33a464 <_ZN3Car13dropSceneNodeEv+0x68>)
  33a430:	2288      	movs	r2, #136
  33a432:	2384      	movs	r3, #132
  33a434:	2600      	movs	r6, #0
  33a436:	2500      	movs	r5, #0
  33a438:	4690      	mov	r8, r2
  33a43a:	469a      	mov	sl, r3
  33a43c:	4642      	mov	r2, r8
  33a43e:	58a3      	ldr	r3, [r4, r2]
  33a440:	59e1      	ldr	r1, [r4, r7]
  33a442:	4648      	mov	r0, r9
  33a444:	199b      	adds	r3, r3, r6
  33a446:	685a      	ldr	r2, [r3, #4]
  33a448:	f779 f802 	bl	2b3450 <_ZN16SceneNodeManager4dropEiPN6glitch5scene10ISceneNodeE>
  33a44c:	4652      	mov	r2, sl
  33a44e:	58a3      	ldr	r3, [r4, r2]
  33a450:	3501      	adds	r5, #1
  33a452:	3648      	adds	r6, #72
  33a454:	42ab      	cmp	r3, r5
  33a456:	dcf1      	bgt.n	33a43c <_ZN3Car13dropSceneNodeEv+0x40>
  33a458:	bc1c      	pop	{r2, r3, r4}
  33a45a:	4690      	mov	r8, r2
  33a45c:	4699      	mov	r9, r3
  33a45e:	46a2      	mov	sl, r4
  33a460:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33a462:	46c0      	nop			(mov r8, r8)
  33a464:	0000041c 	.word	0x0000041c
