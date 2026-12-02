/* _ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE
 * CustomSceneNodeAnimatorSnapShot::PrepareForCapture(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53963
 * Address: 0x002dc5a5  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomSceneNodeAnimatorSnapShot
 * Source file candidate: CustomSceneNodeAnimator.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53963
 * Status: analysis listing
 */

002dc5a4 <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE>:
  2dc5a4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2dc5a6:	6803      	ldr	r3, [r0, #0]
  2dc5a8:	1c04      	adds	r4, r0, #0
  2dc5aa:	4d17      	ldr	r5, [pc, #92]	(2dc608 <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE+0x64>)
  2dc5ac:	6a9b      	ldr	r3, [r3, #40]
  2dc5ae:	1c0e      	adds	r6, r1, #0
  2dc5b0:	4f16      	ldr	r7, [pc, #88]	(2dc60c <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE+0x68>)
  2dc5b2:	4798      	blx	r3
  2dc5b4:	6823      	ldr	r3, [r4, #0]
  2dc5b6:	447d      	add	r5, pc
  2dc5b8:	19ef      	adds	r7, r5, r7
  2dc5ba:	6f9b      	ldr	r3, [r3, #120]
  2dc5bc:	1c20      	adds	r0, r4, #0
  2dc5be:	4798      	blx	r3
  2dc5c0:	1c39      	adds	r1, r7, #0
  2dc5c2:	4a13      	ldr	r2, [pc, #76]	(2dc610 <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE+0x6c>)
  2dc5c4:	2302      	movs	r3, #2
  2dc5c6:	f7a4 ffab 	bl	281520 <_Z11CustomAllocjPKcii>
  2dc5ca:	6823      	ldr	r3, [r4, #0]
  2dc5cc:	66a0      	str	r0, [r4, #104]
  2dc5ce:	1c20      	adds	r0, r4, #0
  2dc5d0:	6f1b      	ldr	r3, [r3, #112]
  2dc5d2:	4798      	blx	r3
  2dc5d4:	1c39      	adds	r1, r7, #0
  2dc5d6:	1c05      	adds	r5, r0, #0
  2dc5d8:	4a0e      	ldr	r2, [pc, #56]	(2dc614 <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE+0x70>)
  2dc5da:	0080      	lsls	r0, r0, #2
  2dc5dc:	2302      	movs	r3, #2
  2dc5de:	f7a4 ff9f 	bl	281520 <_Z11CustomAllocjPKcii>
  2dc5e2:	66e0      	str	r0, [r4, #108]
  2dc5e4:	2d00      	cmp	r5, #0
  2dc5e6:	dd09      	ble.n	2dc5fc <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE+0x58>
  2dc5e8:	2300      	movs	r3, #0
  2dc5ea:	e000      	b.n	2dc5ee <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE+0x4a>
  2dc5ec:	6ee0      	ldr	r0, [r4, #108]
  2dc5ee:	6aa1      	ldr	r1, [r4, #40]
  2dc5f0:	009a      	lsls	r2, r3, #2
  2dc5f2:	3301      	adds	r3, #1
  2dc5f4:	5889      	ldr	r1, [r1, r2]
  2dc5f6:	5081      	str	r1, [r0, r2]
  2dc5f8:	42ab      	cmp	r3, r5
  2dc5fa:	d1f7      	bne.n	2dc5ec <_ZN31CustomSceneNodeAnimatorSnapShot17PrepareForCaptureEPN6glitch5scene10ISceneNodeE+0x48>
  2dc5fc:	6823      	ldr	r3, [r4, #0]
  2dc5fe:	1c31      	adds	r1, r6, #0
  2dc600:	1c20      	adds	r0, r4, #0
  2dc602:	6adb      	ldr	r3, [r3, #44]
  2dc604:	4798      	blx	r3
  2dc606:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2dc608:	003975ce 	.word	0x003975ce
  2dc60c:	fff47830 	.word	0xfff47830
  2dc610:	0000013f 	.word	0x0000013f
  2dc614:	00000143 	.word	0x00000143
