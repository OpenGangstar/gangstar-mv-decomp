/* _ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv
 * Moto::setupSceneNode(int, glitch::scene::ISceneNode*, int, void**)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58009
 * Address: 0x003440c9  Size: 0xe0
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58009
 * Status: analysis listing
 */

003440c8 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>:
  3440c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3440ca:	4657      	mov	r7, sl
  3440cc:	4646      	mov	r6, r8
  3440ce:	b4c0      	push	{r6, r7}
  3440d0:	b083      	sub	sp, #12
  3440d2:	9e0a      	ldr	r6, [sp, #40]
  3440d4:	1c15      	adds	r5, r2, #0
  3440d6:	4c2c      	ldr	r4, [pc, #176]	(344188 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xc0>)
  3440d8:	9600      	str	r6, [sp, #0]
  3440da:	f009 f9ed 	bl	34d4b8 <_ZN7Vehicle14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv>
  3440de:	4f2b      	ldr	r7, [pc, #172]	(34418c <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xc4>)
  3440e0:	447c      	add	r4, pc
  3440e2:	4682      	mov	sl, r0
  3440e4:	19e7      	adds	r7, r4, r7
  3440e6:	f73e f98f 	bl	282408 <_ZN11Application11GetInstanceEv>
  3440ea:	1c39      	adds	r1, r7, #0
  3440ec:	1c28      	adds	r0, r5, #0
  3440ee:	f0a6 fb01 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  3440f2:	4b27      	ldr	r3, [pc, #156]	(344190 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xc8>)
  3440f4:	6470      	str	r0, [r6, #68]
  3440f6:	1c28      	adds	r0, r5, #0
  3440f8:	191b      	adds	r3, r3, r4
  3440fa:	1c19      	adds	r1, r3, #0
  3440fc:	4698      	mov	r8, r3
  3440fe:	f0a6 faf9 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  344102:	4924      	ldr	r1, [pc, #144]	(344194 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xcc>)
  344104:	64b0      	str	r0, [r6, #72]
  344106:	1c28      	adds	r0, r5, #0
  344108:	1861      	adds	r1, r4, r1
  34410a:	f0a6 faf3 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34410e:	1c39      	adds	r1, r7, #0
  344110:	62f0      	str	r0, [r6, #44]
  344112:	4f21      	ldr	r7, [pc, #132]	(344198 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xd0>)
  344114:	1c28      	adds	r0, r5, #0
  344116:	f0a6 faed 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34411a:	f7ff ffbd 	bl	344098 <_ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1>
  34411e:	4641      	mov	r1, r8
  344120:	1c28      	adds	r0, r5, #0
  344122:	f0a6 fae7 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  344126:	19e7      	adds	r7, r4, r7
  344128:	f7ff ffb6 	bl	344098 <_ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1>
  34412c:	1c28      	adds	r0, r5, #0
  34412e:	1c39      	adds	r1, r7, #0
  344130:	f0a6 fae0 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  344134:	2800      	cmp	r0, #0
  344136:	d008      	beq.n	34414a <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0x82>
  344138:	1c39      	adds	r1, r7, #0
  34413a:	1c28      	adds	r0, r5, #0
  34413c:	f0a6 fada 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  344140:	6802      	ldr	r2, [r0, #0]
  344142:	23d4      	movs	r3, #212
  344144:	2197      	movs	r1, #151
  344146:	58d3      	ldr	r3, [r2, r3]
  344148:	4798      	blx	r3
  34414a:	4f14      	ldr	r7, [pc, #80]	(34419c <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xd4>)
  34414c:	1c28      	adds	r0, r5, #0
  34414e:	19e7      	adds	r7, r4, r7
  344150:	1c39      	adds	r1, r7, #0
  344152:	f0a6 facf 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  344156:	1c39      	adds	r1, r7, #0
  344158:	64f0      	str	r0, [r6, #76]
  34415a:	1c28      	adds	r0, r5, #0
  34415c:	f0a6 faca 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  344160:	f7ff ff9a 	bl	344098 <_ZL16setupRenderLayerPN6glitch5scene10ISceneNodeEi.clone.1>
  344164:	f76f fbe0 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  344168:	4b0d      	ldr	r3, [pc, #52]	(3441a0 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xd8>)
  34416a:	490e      	ldr	r1, [pc, #56]	(3441a4 <_ZN4Moto14setupSceneNodeEiPN6glitch5scene10ISceneNodeEiPPv+0xdc>)
  34416c:	58e3      	ldr	r3, [r4, r3]
  34416e:	1861      	adds	r1, r4, r1
  344170:	681a      	ldr	r2, [r3, #0]
  344172:	2300      	movs	r3, #0
  344174:	f770 f870 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  344178:	b003      	add	sp, #12
  34417a:	6530      	str	r0, [r6, #80]
  34417c:	4650      	mov	r0, sl
  34417e:	bc0c      	pop	{r2, r3}
  344180:	4690      	mov	r8, r2
  344182:	469a      	mov	sl, r3
  344184:	bdf0      	pop	{r4, r5, r6, r7, pc}
  344186:	46c0      	nop			(mov r8, r8)
  344188:	0032faa4 	.word	0x0032faa4
  34418c:	fff4df98 	.word	0xfff4df98
  344190:	fff4dfac 	.word	0xfff4dfac
  344194:	fff4dfbc 	.word	0xfff4dfbc
  344198:	fff4e33c 	.word	0xfff4e33c
  34419c:	fff4dfd4 	.word	0xfff4dfd4
  3441a0:	00002910 	.word	0x00002910
  3441a4:	fff4e3dc 	.word	0xfff4e3dc
