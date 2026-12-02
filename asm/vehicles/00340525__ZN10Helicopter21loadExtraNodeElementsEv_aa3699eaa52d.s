/* _ZN10Helicopter21loadExtraNodeElementsEv
 * Helicopter::loadExtraNodeElements()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68284
 * Address: 0x00340525  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68284
 * Status: analysis listing
 */

00340524 <_ZN10Helicopter21loadExtraNodeElementsEv>:
  340524:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  340526:	4d2f      	ldr	r5, [pc, #188]	(3405e4 <_ZN10Helicopter21loadExtraNodeElementsEv+0xc0>)
  340528:	1c04      	adds	r4, r0, #0
  34052a:	f741 ff6d 	bl	282408 <_ZN11Application11GetInstanceEv>
  34052e:	492e      	ldr	r1, [pc, #184]	(3405e8 <_ZN10Helicopter21loadExtraNodeElementsEv+0xc4>)
  340530:	447d      	add	r5, pc
  340532:	6920      	ldr	r0, [r4, #16]
  340534:	1869      	adds	r1, r5, r1
  340536:	f0aa f8dd 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34053a:	4b2c      	ldr	r3, [pc, #176]	(3405ec <_ZN10Helicopter21loadExtraNodeElementsEv+0xc8>)
  34053c:	492c      	ldr	r1, [pc, #176]	(3405f0 <_ZN10Helicopter21loadExtraNodeElementsEv+0xcc>)
  34053e:	2688      	movs	r6, #136
  340540:	50e0      	str	r0, [r4, r3]
  340542:	1869      	adds	r1, r5, r1
  340544:	6920      	ldr	r0, [r4, #16]
  340546:	f0aa f8d5 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34054a:	492a      	ldr	r1, [pc, #168]	(3405f4 <_ZN10Helicopter21loadExtraNodeElementsEv+0xd0>)
  34054c:	2385      	movs	r3, #133
  34054e:	00db      	lsls	r3, r3, #3
  340550:	50e0      	str	r0, [r4, r3]
  340552:	1869      	adds	r1, r5, r1
  340554:	6920      	ldr	r0, [r4, #16]
  340556:	f0aa f8cd 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34055a:	4b27      	ldr	r3, [pc, #156]	(3405f8 <_ZN10Helicopter21loadExtraNodeElementsEv+0xd4>)
  34055c:	4927      	ldr	r1, [pc, #156]	(3405fc <_ZN10Helicopter21loadExtraNodeElementsEv+0xd8>)
  34055e:	50e0      	str	r0, [r4, r3]
  340560:	1869      	adds	r1, r5, r1
  340562:	6920      	ldr	r0, [r4, #16]
  340564:	f0aa f8c6 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340568:	4925      	ldr	r1, [pc, #148]	(340600 <_ZN10Helicopter21loadExtraNodeElementsEv+0xdc>)
  34056a:	2386      	movs	r3, #134
  34056c:	00db      	lsls	r3, r3, #3
  34056e:	50e0      	str	r0, [r4, r3]
  340570:	1869      	adds	r1, r5, r1
  340572:	6920      	ldr	r0, [r4, #16]
  340574:	59a7      	ldr	r7, [r4, r6]
  340576:	f0aa f8bd 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34057a:	4922      	ldr	r1, [pc, #136]	(340604 <_ZN10Helicopter21loadExtraNodeElementsEv+0xe0>)
  34057c:	6038      	str	r0, [r7, #0]
  34057e:	6920      	ldr	r0, [r4, #16]
  340580:	1869      	adds	r1, r5, r1
  340582:	59a7      	ldr	r7, [r4, r6]
  340584:	f0aa f8b6 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340588:	491f      	ldr	r1, [pc, #124]	(340608 <_ZN10Helicopter21loadExtraNodeElementsEv+0xe4>)
  34058a:	64b8      	str	r0, [r7, #72]
  34058c:	6920      	ldr	r0, [r4, #16]
  34058e:	1869      	adds	r1, r5, r1
  340590:	59a7      	ldr	r7, [r4, r6]
  340592:	f0aa f8af 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  340596:	491d      	ldr	r1, [pc, #116]	(34060c <_ZN10Helicopter21loadExtraNodeElementsEv+0xe8>)
  340598:	3790      	adds	r7, #144
  34059a:	6038      	str	r0, [r7, #0]
  34059c:	1869      	adds	r1, r5, r1
  34059e:	6920      	ldr	r0, [r4, #16]
  3405a0:	59a6      	ldr	r6, [r4, r6]
  3405a2:	f0aa f8a7 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3405a6:	491a      	ldr	r1, [pc, #104]	(340610 <_ZN10Helicopter21loadExtraNodeElementsEv+0xec>)
  3405a8:	36d8      	adds	r6, #216
  3405aa:	6030      	str	r0, [r6, #0]
  3405ac:	1869      	adds	r1, r5, r1
  3405ae:	6920      	ldr	r0, [r4, #16]
  3405b0:	f0aa f8a0 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3405b4:	4917      	ldr	r1, [pc, #92]	(340614 <_ZN10Helicopter21loadExtraNodeElementsEv+0xf0>)
  3405b6:	23b2      	movs	r3, #178
  3405b8:	005b      	lsls	r3, r3, #1
  3405ba:	50e0      	str	r0, [r4, r3]
  3405bc:	1869      	adds	r1, r5, r1
  3405be:	6920      	ldr	r0, [r4, #16]
  3405c0:	f0aa f898 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3405c4:	4914      	ldr	r1, [pc, #80]	(340618 <_ZN10Helicopter21loadExtraNodeElementsEv+0xf4>)
  3405c6:	239e      	movs	r3, #158
  3405c8:	009b      	lsls	r3, r3, #2
  3405ca:	50e0      	str	r0, [r4, r3]
  3405cc:	1869      	adds	r1, r5, r1
  3405ce:	6920      	ldr	r0, [r4, #16]
  3405d0:	f0aa f890 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3405d4:	23b0      	movs	r3, #176
  3405d6:	005b      	lsls	r3, r3, #1
  3405d8:	50e0      	str	r0, [r4, r3]
  3405da:	2100      	movs	r1, #0
  3405dc:	1c20      	adds	r0, r4, #0
  3405de:	f005 fdf1 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  3405e2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3405e4:	00333654 	.word	0x00333654
  3405e8:	fff4e63c 	.word	0xfff4e63c
  3405ec:	00000424 	.word	0x00000424
  3405f0:	fff4e64c 	.word	0xfff4e64c
  3405f4:	fff4e65c 	.word	0xfff4e65c
  3405f8:	0000042c 	.word	0x0000042c
  3405fc:	fff4e670 	.word	0xfff4e670
  340600:	fff4e2cc 	.word	0xfff4e2cc
  340604:	fff4e2e4 	.word	0xfff4e2e4
  340608:	fff4e2fc 	.word	0xfff4e2fc
  34060c:	fff4e314 	.word	0xfff4e314
  340610:	fff4e32c 	.word	0xfff4e32c
  340614:	fff4dfd4 	.word	0xfff4dfd4
  340618:	fff4e33c 	.word	0xfff4e33c
