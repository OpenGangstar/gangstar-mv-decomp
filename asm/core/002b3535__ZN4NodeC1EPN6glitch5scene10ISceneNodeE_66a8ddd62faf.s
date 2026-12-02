/* _ZN4NodeC1EPN6glitch5scene10ISceneNodeE
 * Node::Node(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70706
 * Address: 0x002b3535  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Node; source-marker subsystem differs:world
 * Source file candidate: SceneNodeManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70706
 * Status: analysis listing
 */

002b3534 <_ZN4NodeC1EPN6glitch5scene10ISceneNodeE>:
  2b3534:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b3536:	1c04      	adds	r4, r0, #0
  2b3538:	2600      	movs	r6, #0
  2b353a:	2301      	movs	r3, #1
  2b353c:	6061      	str	r1, [r4, #4]
  2b353e:	6086      	str	r6, [r0, #8]
  2b3540:	7003      	strb	r3, [r0, #0]
  2b3542:	1c0d      	adds	r5, r1, #0
  2b3544:	f7ce ff60 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b3548:	4f0b      	ldr	r7, [pc, #44]	(2b3578 <_ZN4NodeC1EPN6glitch5scene10ISceneNodeE+0x44>)
  2b354a:	59c3      	ldr	r3, [r0, r7]
  2b354c:	6a18      	ldr	r0, [r3, #32]
  2b354e:	6803      	ldr	r3, [r0, #0]
  2b3550:	68db      	ldr	r3, [r3, #12]
  2b3552:	4798      	blx	r3
  2b3554:	6126      	str	r6, [r4, #16]
  2b3556:	60e0      	str	r0, [r4, #12]
  2b3558:	682b      	ldr	r3, [r5, #0]
  2b355a:	1c28      	adds	r0, r5, #0
  2b355c:	2100      	movs	r1, #0
  2b355e:	6c9b      	ldr	r3, [r3, #72]
  2b3560:	4798      	blx	r3
  2b3562:	f7ce ff51 	bl	282408 <_ZN11Application11GetInstanceEv>
  2b3566:	59c3      	ldr	r3, [r0, r7]
  2b3568:	1c29      	adds	r1, r5, #0
  2b356a:	69db      	ldr	r3, [r3, #28]
  2b356c:	6858      	ldr	r0, [r3, #4]
  2b356e:	6803      	ldr	r3, [r0, #0]
  2b3570:	6ddb      	ldr	r3, [r3, #92]
  2b3572:	4798      	blx	r3
  2b3574:	1c20      	adds	r0, r4, #0
  2b3576:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b3578:	000179bc 	.word	0x000179bc
