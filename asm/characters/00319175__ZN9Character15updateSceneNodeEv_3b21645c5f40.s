/* _ZN9Character15updateSceneNodeEv
 * Character::updateSceneNode()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62356
 * Address: 0x00319175  Size: 0x164
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62356
 * Status: analysis listing
 */

00319174 <_ZN9Character15updateSceneNodeEv>:
  319174:	b5f0      	push	{r4, r5, r6, r7, lr}
  319176:	4657      	mov	r7, sl
  319178:	464e      	mov	r6, r9
  31917a:	4645      	mov	r5, r8
  31917c:	b4e0      	push	{r5, r6, r7}
  31917e:	b09a      	sub	sp, #104
  319180:	1c04      	adds	r4, r0, #0
  319182:	f775 fae5 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319186:	2800      	cmp	r0, #0
  319188:	d11c      	bne.n	3191c4 <_ZN9Character15updateSceneNodeEv+0x50>
  31918a:	23aa      	movs	r3, #170
  31918c:	00db      	lsls	r3, r3, #3
  31918e:	58e5      	ldr	r5, [r4, r3]
  319190:	2d00      	cmp	r5, #0
  319192:	d017      	beq.n	3191c4 <_ZN9Character15updateSceneNodeEv+0x50>
  319194:	6868      	ldr	r0, [r5, #4]
  319196:	494b      	ldr	r1, [pc, #300]	(3192c4 <_ZN9Character15updateSceneNodeEv+0x150>)
  319198:	f765 eff8 	blx	27f18c <_stack+0x1ff18c>
  31919c:	4949      	ldr	r1, [pc, #292]	(3192c4 <_ZN9Character15updateSceneNodeEv+0x150>)
  31919e:	1c06      	adds	r6, r0, #0
  3191a0:	68a8      	ldr	r0, [r5, #8]
  3191a2:	f765 eff4 	blx	27f18c <_stack+0x1ff18c>
  3191a6:	6823      	ldr	r3, [r4, #0]
  3191a8:	ad17      	add	r5, sp, #92
  3191aa:	1c07      	adds	r7, r0, #0
  3191ac:	6ddb      	ldr	r3, [r3, #92]
  3191ae:	1c28      	adds	r0, r5, #0
  3191b0:	1c21      	adds	r1, r4, #0
  3191b2:	4798      	blx	r3
  3191b4:	68ab      	ldr	r3, [r5, #8]
  3191b6:	a914      	add	r1, sp, #80
  3191b8:	604f      	str	r7, [r1, #4]
  3191ba:	608b      	str	r3, [r1, #8]
  3191bc:	1c20      	adds	r0, r4, #0
  3191be:	9614      	str	r6, [sp, #80]
  3191c0:	f786 fb02 	bl	29f7c8 <_ZN11LevelObject11SetPositionERKN6glitch4core8vector3dIfEE>
  3191c4:	6925      	ldr	r5, [r4, #16]
  3191c6:	239c      	movs	r3, #156
  3191c8:	1c20      	adds	r0, r4, #0
  3191ca:	682a      	ldr	r2, [r5, #0]
  3191cc:	58d6      	ldr	r6, [r2, r3]
  3191ce:	6823      	ldr	r3, [r4, #0]
  3191d0:	6e1b      	ldr	r3, [r3, #96]
  3191d2:	4798      	blx	r3
  3191d4:	1c01      	adds	r1, r0, #0
  3191d6:	1c28      	adds	r0, r5, #0
  3191d8:	47b0      	blx	r6
  3191da:	ad11      	add	r5, sp, #68
  3191dc:	2300      	movs	r3, #0
  3191de:	606b      	str	r3, [r5, #4]
  3191e0:	60ab      	str	r3, [r5, #8]
  3191e2:	9311      	str	r3, [sp, #68]
  3191e4:	23ca      	movs	r3, #202
  3191e6:	009b      	lsls	r3, r3, #2
  3191e8:	58e3      	ldr	r3, [r4, r3]
  3191ea:	2b08      	cmp	r3, #8
  3191ec:	d05e      	beq.n	3192ac <_ZN9Character15updateSceneNodeEv+0x138>
  3191ee:	ae0b      	add	r6, sp, #44
  3191f0:	6921      	ldr	r1, [r4, #16]
  3191f2:	1c30      	adds	r0, r6, #0
  3191f4:	f0d0 f9d4 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3191f8:	9b0b      	ldr	r3, [sp, #44]
  3191fa:	9311      	str	r3, [sp, #68]
  3191fc:	6873      	ldr	r3, [r6, #4]
  3191fe:	606b      	str	r3, [r5, #4]
  319200:	4b31      	ldr	r3, [pc, #196]	(3192c8 <_ZN9Character15updateSceneNodeEv+0x154>)
  319202:	4932      	ldr	r1, [pc, #200]	(3192cc <_ZN9Character15updateSceneNodeEv+0x158>)
  319204:	58e0      	ldr	r0, [r4, r3]
  319206:	f765 eeea 	blx	27efdc <_stack+0x1fefdc>
  31920a:	23bc      	movs	r3, #188
  31920c:	60a8      	str	r0, [r5, #8]
  31920e:	009b      	lsls	r3, r3, #2
  319210:	58e0      	ldr	r0, [r4, r3]
  319212:	23a4      	movs	r3, #164
  319214:	1c29      	adds	r1, r5, #0
  319216:	6802      	ldr	r2, [r0, #0]
  319218:	58d3      	ldr	r3, [r2, r3]
  31921a:	4798      	blx	r3
  31921c:	69a3      	ldr	r3, [r4, #24]
  31921e:	6b1e      	ldr	r6, [r3, #48]
  319220:	4698      	mov	r8, r3
  319222:	2334      	movs	r3, #52
  319224:	5cf3      	ldrb	r3, [r6, r3]
  319226:	2b00      	cmp	r3, #0
  319228:	d030      	beq.n	31928c <_ZN9Character15updateSceneNodeEv+0x118>
  31922a:	23fe      	movs	r3, #254
  31922c:	059b      	lsls	r3, r3, #22
  31922e:	2500      	movs	r5, #0
  319230:	af01      	add	r7, sp, #4
  319232:	60fb      	str	r3, [r7, #12]
  319234:	9501      	str	r5, [sp, #4]
  319236:	607d      	str	r5, [r7, #4]
  319238:	60bd      	str	r5, [r7, #8]
  31923a:	1c29      	adds	r1, r5, #0
  31923c:	6ab0      	ldr	r0, [r6, #40]
  31923e:	469a      	mov	sl, r3
  319240:	f765 efa4 	blx	27f18c <_stack+0x1ff18c>
  319244:	1c29      	adds	r1, r5, #0
  319246:	4681      	mov	r9, r0
  319248:	6af0      	ldr	r0, [r6, #44]
  31924a:	f765 efa0 	blx	27f18c <_stack+0x1ff18c>
  31924e:	1c01      	adds	r1, r0, #0
  319250:	4648      	mov	r0, r9
  319252:	f765 eec4 	blx	27efdc <_stack+0x1fefdc>
  319256:	6b31      	ldr	r1, [r6, #48]
  319258:	f765 eec0 	blx	27efdc <_stack+0x1fefdc>
  31925c:	491c      	ldr	r1, [pc, #112]	(3192d0 <_ZN9Character15updateSceneNodeEv+0x15c>)
  31925e:	f765 edb6 	blx	27edcc <_stack+0x1fedcc>
  319262:	2800      	cmp	r0, #0
  319264:	d118      	bne.n	319298 <_ZN9Character15updateSceneNodeEv+0x124>
  319266:	4643      	mov	r3, r8
  319268:	6b19      	ldr	r1, [r3, #48]
  31926a:	aa05      	add	r2, sp, #20
  31926c:	4653      	mov	r3, sl
  31926e:	3128      	adds	r1, #40
  319270:	6055      	str	r5, [r2, #4]
  319272:	6093      	str	r3, [r2, #8]
  319274:	1c38      	adds	r0, r7, #0
  319276:	9505      	str	r5, [sp, #20]
  319278:	f78f fb7e 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  31927c:	23bc      	movs	r3, #188
  31927e:	009b      	lsls	r3, r3, #2
  319280:	58e0      	ldr	r0, [r4, r3]
  319282:	239c      	movs	r3, #156
  319284:	1c39      	adds	r1, r7, #0
  319286:	6802      	ldr	r2, [r0, #0]
  319288:	58d3      	ldr	r3, [r2, r3]
  31928a:	4798      	blx	r3
  31928c:	b01a      	add	sp, #104
  31928e:	bc1c      	pop	{r2, r3, r4}
  319290:	4690      	mov	r8, r2
  319292:	4699      	mov	r9, r3
  319294:	46a2      	mov	sl, r4
  319296:	bdf0      	pop	{r4, r5, r6, r7, pc}
  319298:	aa08      	add	r2, sp, #32
  31929a:	4653      	mov	r3, sl
  31929c:	6055      	str	r5, [r2, #4]
  31929e:	6093      	str	r3, [r2, #8]
  3192a0:	1c38      	adds	r0, r7, #0
  3192a2:	490c      	ldr	r1, [pc, #48]	(3192d4 <_ZN9Character15updateSceneNodeEv+0x160>)
  3192a4:	9508      	str	r5, [sp, #32]
  3192a6:	f78b feed 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  3192aa:	e7e7      	b.n	31927c <_ZN9Character15updateSceneNodeEv+0x108>
  3192ac:	23ba      	movs	r3, #186
  3192ae:	009b      	lsls	r3, r3, #2
  3192b0:	ae0e      	add	r6, sp, #56
  3192b2:	58e1      	ldr	r1, [r4, r3]
  3192b4:	1c30      	adds	r0, r6, #0
  3192b6:	f0d0 f973 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  3192ba:	9b0e      	ldr	r3, [sp, #56]
  3192bc:	9311      	str	r3, [sp, #68]
  3192be:	6873      	ldr	r3, [r6, #4]
  3192c0:	606b      	str	r3, [r5, #4]
  3192c2:	e79d      	b.n	319200 <_ZN9Character15updateSceneNodeEv+0x8c>
  3192c4:	42c80000 	.word	0x42c80000
  3192c8:	0000054c 	.word	0x0000054c
  3192cc:	40400000 	.word	0x40400000
  3192d0:	bf800000 	.word	0xbf800000
  3192d4:	40490fdb 	.word	0x40490fdb
