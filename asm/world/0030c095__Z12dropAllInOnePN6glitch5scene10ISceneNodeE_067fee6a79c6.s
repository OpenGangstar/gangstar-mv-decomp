/* _Z12dropAllInOnePN6glitch5scene10ISceneNodeE
 * dropAllInOne(glitch::scene::ISceneNode*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52577
 * Address: 0x0030c095  Size: 0x8e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:dropAllInOne; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52577
 * Status: analysis listing
 */

0030c094 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE>:
  30c094:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  30c096:	4657      	mov	r7, sl
  30c098:	4646      	mov	r6, r8
  30c09a:	b4c0      	push	{r6, r7}
  30c09c:	1c07      	adds	r7, r0, #0
  30c09e:	2000      	movs	r0, #0
  30c0a0:	2f00      	cmp	r7, #0
  30c0a2:	d025      	beq.n	30c0f0 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE+0x5c>
  30c0a4:	683a      	ldr	r2, [r7, #0]
  30c0a6:	23c8      	movs	r3, #200
  30c0a8:	1c38      	adds	r0, r7, #0
  30c0aa:	58d3      	ldr	r3, [r2, r3]
  30c0ac:	4798      	blx	r3
  30c0ae:	2800      	cmp	r0, #0
  30c0b0:	d017      	beq.n	30c0e2 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE+0x4e>
  30c0b2:	23f4      	movs	r3, #244
  30c0b4:	22f4      	movs	r2, #244
  30c0b6:	58fd      	ldr	r5, [r7, r3]
  30c0b8:	19d2      	adds	r2, r2, r7
  30c0ba:	23c8      	movs	r3, #200
  30c0bc:	4690      	mov	r8, r2
  30c0be:	469a      	mov	sl, r3
  30c0c0:	e00d      	b.n	30c0de <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE+0x4a>
  30c0c2:	1c2b      	adds	r3, r5, #0
  30c0c4:	1e5a      	subs	r2, r3, #1
  30c0c6:	4193      	sbcs	r3, r2
  30c0c8:	425b      	negs	r3, r3
  30c0ca:	1f2c      	subs	r4, r5, #4
  30c0cc:	401c      	ands	r4, r3
  30c0ce:	6823      	ldr	r3, [r4, #0]
  30c0d0:	4652      	mov	r2, sl
  30c0d2:	1c20      	adds	r0, r4, #0
  30c0d4:	589b      	ldr	r3, [r3, r2]
  30c0d6:	4798      	blx	r3
  30c0d8:	1e06      	subs	r6, r0, #0
  30c0da:	d10d      	bne.n	30c0f8 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE+0x64>
  30c0dc:	682d      	ldr	r5, [r5, #0]
  30c0de:	45a8      	cmp	r8, r5
  30c0e0:	d1ef      	bne.n	30c0c2 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE+0x2e>
  30c0e2:	683b      	ldr	r3, [r7, #0]
  30c0e4:	3b0c      	subs	r3, #12
  30c0e6:	6818      	ldr	r0, [r3, #0]
  30c0e8:	1838      	adds	r0, r7, r0
  30c0ea:	f775 ffff 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30c0ee:	2000      	movs	r0, #0
  30c0f0:	bc0c      	pop	{r2, r3}
  30c0f2:	4690      	mov	r8, r2
  30c0f4:	469a      	mov	sl, r3
  30c0f6:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  30c0f8:	6822      	ldr	r2, [r4, #0]
  30c0fa:	23c4      	movs	r3, #196
  30c0fc:	1c20      	adds	r0, r4, #0
  30c0fe:	58d3      	ldr	r3, [r2, r3]
  30c100:	2100      	movs	r1, #0
  30c102:	4798      	blx	r3
  30c104:	6823      	ldr	r3, [r4, #0]
  30c106:	1c20      	adds	r0, r4, #0
  30c108:	2100      	movs	r1, #0
  30c10a:	6c9b      	ldr	r3, [r3, #72]
  30c10c:	4798      	blx	r3
  30c10e:	683b      	ldr	r3, [r7, #0]
  30c110:	3b0c      	subs	r3, #12
  30c112:	6818      	ldr	r0, [r3, #0]
  30c114:	1838      	adds	r0, r7, r0
  30c116:	f775 ffe9 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  30c11a:	2300      	movs	r3, #0
  30c11c:	7033      	strb	r3, [r6, #0]
  30c11e:	2001      	movs	r0, #1
  30c120:	e7e6      	b.n	30c0f0 <_Z12dropAllInOnePN6glitch5scene10ISceneNodeE+0x5c>
