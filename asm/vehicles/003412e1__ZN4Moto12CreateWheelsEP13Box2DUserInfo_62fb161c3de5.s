/* _ZN4Moto12CreateWheelsEP13Box2DUserInfo
 * Moto::CreateWheels(Box2DUserInfo*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49275
 * Address: 0x003412e1  Size: 0xbe
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49275
 * Status: analysis listing
 */

003412e0 <_ZN4Moto12CreateWheelsEP13Box2DUserInfo>:
  3412e0:	b5f0      	push	{r4, r5, r6, r7, lr}
  3412e2:	4657      	mov	r7, sl
  3412e4:	464e      	mov	r6, r9
  3412e6:	4645      	mov	r5, r8
  3412e8:	b4e0      	push	{r5, r6, r7}
  3412ea:	2588      	movs	r5, #136
  3412ec:	5946      	ldr	r6, [r0, r5]
  3412ee:	1c04      	adds	r4, r0, #0
  3412f0:	6830      	ldr	r0, [r6, #0]
  3412f2:	2800      	cmp	r0, #0
  3412f4:	d04e      	beq.n	341394 <_ZN4Moto12CreateWheelsEP13Box2DUserInfo+0xb4>
  3412f6:	6803      	ldr	r3, [r0, #0]
  3412f8:	22a0      	movs	r2, #160
  3412fa:	4690      	mov	r8, r2
  3412fc:	589b      	ldr	r3, [r3, r2]
  3412fe:	4798      	blx	r3
  341300:	6883      	ldr	r3, [r0, #8]
  341302:	6801      	ldr	r1, [r0, #0]
  341304:	6842      	ldr	r2, [r0, #4]
  341306:	6233      	str	r3, [r6, #32]
  341308:	61b1      	str	r1, [r6, #24]
  34130a:	61f2      	str	r2, [r6, #28]
  34130c:	5963      	ldr	r3, [r4, r5]
  34130e:	2700      	movs	r7, #0
  341310:	4642      	mov	r2, r8
  341312:	621f      	str	r7, [r3, #32]
  341314:	5963      	ldr	r3, [r4, r5]
  341316:	6c98      	ldr	r0, [r3, #72]
  341318:	1c1e      	adds	r6, r3, #0
  34131a:	3648      	adds	r6, #72
  34131c:	6803      	ldr	r3, [r0, #0]
  34131e:	589b      	ldr	r3, [r3, r2]
  341320:	4798      	blx	r3
  341322:	6842      	ldr	r2, [r0, #4]
  341324:	6801      	ldr	r1, [r0, #0]
  341326:	6883      	ldr	r3, [r0, #8]
  341328:	61f2      	str	r2, [r6, #28]
  34132a:	61b1      	str	r1, [r6, #24]
  34132c:	6233      	str	r3, [r6, #32]
  34132e:	5963      	ldr	r3, [r4, r5]
  341330:	669f      	str	r7, [r3, #104]
  341332:	2384      	movs	r3, #132
  341334:	58e0      	ldr	r0, [r4, r3]
  341336:	f73d ed2c 	blx	27ed90 <_stack+0x1fed90>
  34133a:	1c01      	adds	r1, r0, #0
  34133c:	20fe      	movs	r0, #254
  34133e:	0580      	lsls	r0, r0, #22
  341340:	f73d eeb8 	blx	27f0b4 <_stack+0x1ff0b4>
  341344:	5965      	ldr	r5, [r4, r5]
  341346:	1c07      	adds	r7, r0, #0
  341348:	1c2e      	adds	r6, r5, #0
  34134a:	3648      	adds	r6, #72
  34134c:	69f1      	ldr	r1, [r6, #28]
  34134e:	69e8      	ldr	r0, [r5, #28]
  341350:	f73d ee44 	blx	27efdc <_stack+0x1fefdc>
  341354:	1c39      	adds	r1, r7, #0
  341356:	f73d ef1a 	blx	27f18c <_stack+0x1ff18c>
  34135a:	6a31      	ldr	r1, [r6, #32]
  34135c:	4682      	mov	sl, r0
  34135e:	6a28      	ldr	r0, [r5, #32]
  341360:	f73d ee3c 	blx	27efdc <_stack+0x1fefdc>
  341364:	1c39      	adds	r1, r7, #0
  341366:	f73d ef12 	blx	27f18c <_stack+0x1ff18c>
  34136a:	238e      	movs	r3, #142
  34136c:	009a      	lsls	r2, r3, #2
  34136e:	69b1      	ldr	r1, [r6, #24]
  341370:	4681      	mov	r9, r0
  341372:	69a8      	ldr	r0, [r5, #24]
  341374:	4690      	mov	r8, r2
  341376:	f73d ee32 	blx	27efdc <_stack+0x1fefdc>
  34137a:	1c39      	adds	r1, r7, #0
  34137c:	f73d ef06 	blx	27f18c <_stack+0x1ff18c>
  341380:	4643      	mov	r3, r8
  341382:	50e0      	str	r0, [r4, r3]
  341384:	238f      	movs	r3, #143
  341386:	009b      	lsls	r3, r3, #2
  341388:	4652      	mov	r2, sl
  34138a:	50e2      	str	r2, [r4, r3]
  34138c:	2390      	movs	r3, #144
  34138e:	009b      	lsls	r3, r3, #2
  341390:	464a      	mov	r2, r9
  341392:	50e2      	str	r2, [r4, r3]
  341394:	bc1c      	pop	{r2, r3, r4}
  341396:	4690      	mov	r8, r2
  341398:	4699      	mov	r9, r3
  34139a:	46a2      	mov	sl, r4
  34139c:	bdf0      	pop	{r4, r5, r6, r7, pc}
