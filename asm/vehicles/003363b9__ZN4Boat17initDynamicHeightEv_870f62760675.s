/* _ZN4Boat17initDynamicHeightEv
 * Boat::initDynamicHeight()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61617
 * Address: 0x003363b9  Size: 0x8e
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61617
 * Status: analysis listing
 */

003363b8 <_ZN4Boat17initDynamicHeightEv>:
  3363b8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3363ba:	4657      	mov	r7, sl
  3363bc:	464e      	mov	r6, r9
  3363be:	4645      	mov	r5, r8
  3363c0:	b4e0      	push	{r5, r6, r7}
  3363c2:	2384      	movs	r3, #132
  3363c4:	58c3      	ldr	r3, [r0, r3]
  3363c6:	b084      	sub	sp, #16
  3363c8:	1c05      	adds	r5, r0, #0
  3363ca:	2b00      	cmp	r3, #0
  3363cc:	dd38      	ble.n	336440 <_ZN4Boat17initDynamicHeightEv+0x88>
  3363ce:	2388      	movs	r3, #136
  3363d0:	58c6      	ldr	r6, [r0, r3]
  3363d2:	2300      	movs	r3, #0
  3363d4:	4698      	mov	r8, r3
  3363d6:	2288      	movs	r2, #136
  3363d8:	2384      	movs	r3, #132
  3363da:	2400      	movs	r4, #0
  3363dc:	2700      	movs	r7, #0
  3363de:	4691      	mov	r9, r2
  3363e0:	469a      	mov	sl, r3
  3363e2:	1936      	adds	r6, r6, r4
  3363e4:	1c31      	adds	r1, r6, #0
  3363e6:	310c      	adds	r1, #12
  3363e8:	69a8      	ldr	r0, [r5, #24]
  3363ea:	f76f fa6d 	bl	2a58c8 <_ZN16PhysicAttributes14GetWaterHeightERKN6glitch4core8vector3dIfEE>
  3363ee:	464a      	mov	r2, r9
  3363f0:	6170      	str	r0, [r6, #20]
  3363f2:	58ae      	ldr	r6, [r5, r2]
  3363f4:	4640      	mov	r0, r8
  3363f6:	3701      	adds	r7, #1
  3363f8:	1933      	adds	r3, r6, r4
  3363fa:	6959      	ldr	r1, [r3, #20]
  3363fc:	f748 edee 	blx	27efdc <_stack+0x1fefdc>
  336400:	4652      	mov	r2, sl
  336402:	58ab      	ldr	r3, [r5, r2]
  336404:	4680      	mov	r8, r0
  336406:	3448      	adds	r4, #72
  336408:	42bb      	cmp	r3, r7
  33640a:	dcea      	bgt.n	3363e2 <_ZN4Boat17initDynamicHeightEv+0x2a>
  33640c:	682b      	ldr	r3, [r5, #0]
  33640e:	ac01      	add	r4, sp, #4
  336410:	1c29      	adds	r1, r5, #0
  336412:	1c20      	adds	r0, r4, #0
  336414:	6ddb      	ldr	r3, [r3, #92]
  336416:	4798      	blx	r3
  336418:	2384      	movs	r3, #132
  33641a:	58e8      	ldr	r0, [r5, r3]
  33641c:	f748 ecb8 	blx	27ed90 <_stack+0x1fed90>
  336420:	1c01      	adds	r1, r0, #0
  336422:	4640      	mov	r0, r8
  336424:	f748 ee46 	blx	27f0b4 <_stack+0x1ff0b4>
  336428:	60a0      	str	r0, [r4, #8]
  33642a:	682b      	ldr	r3, [r5, #0]
  33642c:	1c28      	adds	r0, r5, #0
  33642e:	1c21      	adds	r1, r4, #0
  336430:	6edb      	ldr	r3, [r3, #108]
  336432:	4798      	blx	r3
  336434:	b004      	add	sp, #16
  336436:	bc1c      	pop	{r2, r3, r4}
  336438:	4690      	mov	r8, r2
  33643a:	4699      	mov	r9, r3
  33643c:	46a2      	mov	sl, r4
  33643e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  336440:	2200      	movs	r2, #0
  336442:	4690      	mov	r8, r2
  336444:	e7e2      	b.n	33640c <_ZN4Boat17initDynamicHeightEv+0x54>
