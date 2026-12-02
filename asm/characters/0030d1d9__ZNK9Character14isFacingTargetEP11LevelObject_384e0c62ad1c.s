/* _ZNK9Character14isFacingTargetEP11LevelObject
 * Character::isFacingTarget(LevelObject*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52004
 * Address: 0x0030d1d9  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52004
 * Status: analysis listing
 */

0030d1d8 <_ZNK9Character14isFacingTargetEP11LevelObject>:
  30d1d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  30d1da:	4647      	mov	r7, r8
  30d1dc:	b480      	push	{r7}
  30d1de:	1c06      	adds	r6, r0, #0
  30d1e0:	b08c      	sub	sp, #48
  30d1e2:	1c08      	adds	r0, r1, #0
  30d1e4:	1c0c      	adds	r4, r1, #0
  30d1e6:	f790 fac5 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  30d1ea:	2800      	cmp	r0, #0
  30d1ec:	d14c      	bne.n	30d288 <_ZNK9Character14isFacingTargetEP11LevelObject+0xb0>
  30d1ee:	4b28      	ldr	r3, [pc, #160]	(30d290 <_ZNK9Character14isFacingTargetEP11LevelObject+0xb8>)
  30d1f0:	4698      	mov	r8, r3
  30d1f2:	6823      	ldr	r3, [r4, #0]
  30d1f4:	ad06      	add	r5, sp, #24
  30d1f6:	1c28      	adds	r0, r5, #0
  30d1f8:	1c21      	adds	r1, r4, #0
  30d1fa:	6ddb      	ldr	r3, [r3, #92]
  30d1fc:	4798      	blx	r3
  30d1fe:	6833      	ldr	r3, [r6, #0]
  30d200:	ac03      	add	r4, sp, #12
  30d202:	1c20      	adds	r0, r4, #0
  30d204:	6ddb      	ldr	r3, [r3, #92]
  30d206:	1c31      	adds	r1, r6, #0
  30d208:	4798      	blx	r3
  30d20a:	6861      	ldr	r1, [r4, #4]
  30d20c:	6868      	ldr	r0, [r5, #4]
  30d20e:	f771 eb4a 	blx	27e8a4 <_stack+0x1fe8a4>
  30d212:	9903      	ldr	r1, [sp, #12]
  30d214:	1c05      	adds	r5, r0, #0
  30d216:	9806      	ldr	r0, [sp, #24]
  30d218:	f771 eb44 	blx	27e8a4 <_stack+0x1fe8a4>
  30d21c:	ac09      	add	r4, sp, #36
  30d21e:	2700      	movs	r7, #0
  30d220:	9009      	str	r0, [sp, #36]
  30d222:	6065      	str	r5, [r4, #4]
  30d224:	60a7      	str	r7, [r4, #8]
  30d226:	1c20      	adds	r0, r4, #0
  30d228:	f782 fe26 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30d22c:	6833      	ldr	r3, [r6, #0]
  30d22e:	1c31      	adds	r1, r6, #0
  30d230:	466d      	mov	r5, sp
  30d232:	6e9b      	ldr	r3, [r3, #104]
  30d234:	4668      	mov	r0, sp
  30d236:	4798      	blx	r3
  30d238:	60af      	str	r7, [r5, #8]
  30d23a:	4668      	mov	r0, sp
  30d23c:	f782 fe1c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  30d240:	9909      	ldr	r1, [sp, #36]
  30d242:	9800      	ldr	r0, [sp, #0]
  30d244:	f771 efa2 	blx	27f18c <_stack+0x1ff18c>
  30d248:	6861      	ldr	r1, [r4, #4]
  30d24a:	1c07      	adds	r7, r0, #0
  30d24c:	6868      	ldr	r0, [r5, #4]
  30d24e:	f771 ef9e 	blx	27f18c <_stack+0x1ff18c>
  30d252:	1c01      	adds	r1, r0, #0
  30d254:	1c38      	adds	r0, r7, #0
  30d256:	f771 eec2 	blx	27efdc <_stack+0x1fefdc>
  30d25a:	68a1      	ldr	r1, [r4, #8]
  30d25c:	1c07      	adds	r7, r0, #0
  30d25e:	68a8      	ldr	r0, [r5, #8]
  30d260:	f771 ef94 	blx	27f18c <_stack+0x1ff18c>
  30d264:	1c01      	adds	r1, r0, #0
  30d266:	1c38      	adds	r0, r7, #0
  30d268:	f771 eeb8 	blx	27efdc <_stack+0x1fefdc>
  30d26c:	1c01      	adds	r1, r0, #0
  30d26e:	4640      	mov	r0, r8
  30d270:	2600      	movs	r6, #0
  30d272:	f771 ecb6 	blx	27ebe0 <_stack+0x1febe0>
  30d276:	2800      	cmp	r0, #0
  30d278:	d000      	beq.n	30d27c <_ZNK9Character14isFacingTargetEP11LevelObject+0xa4>
  30d27a:	2601      	movs	r6, #1
  30d27c:	0636      	lsls	r6, r6, #24
  30d27e:	b00c      	add	sp, #48
  30d280:	0e30      	lsrs	r0, r6, #24
  30d282:	bc04      	pop	{r2}
  30d284:	4690      	mov	r8, r2
  30d286:	bdf0      	pop	{r4, r5, r6, r7, pc}
  30d288:	4b02      	ldr	r3, [pc, #8]	(30d294 <_ZNK9Character14isFacingTargetEP11LevelObject+0xbc>)
  30d28a:	4698      	mov	r8, r3
  30d28c:	e7b1      	b.n	30d1f2 <_ZNK9Character14isFacingTargetEP11LevelObject+0x1a>
  30d28e:	46c0      	nop			(mov r8, r8)
  30d290:	3f7d70a4 	.word	0x3f7d70a4
  30d294:	3f733333 	.word	0x3f733333
