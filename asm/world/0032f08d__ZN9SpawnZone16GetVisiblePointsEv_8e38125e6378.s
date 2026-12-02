/* _ZN9SpawnZone16GetVisiblePointsEv
 * SpawnZone::GetVisiblePoints()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65576
 * Address: 0x0032f08d  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnZone
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65576
 * Status: analysis listing
 */

0032f08c <_ZN9SpawnZone16GetVisiblePointsEv>:
  32f08c:	b5f0      	push	{r4, r5, r6, r7, lr}
  32f08e:	465f      	mov	r7, fp
  32f090:	4656      	mov	r6, sl
  32f092:	464d      	mov	r5, r9
  32f094:	4644      	mov	r4, r8
  32f096:	b4f0      	push	{r4, r5, r6, r7}
  32f098:	4b57      	ldr	r3, [pc, #348]	(32f1f8 <_ZN9SpawnZone16GetVisiblePointsEv+0x16c>)
  32f09a:	4958      	ldr	r1, [pc, #352]	(32f1fc <_ZN9SpawnZone16GetVisiblePointsEv+0x170>)
  32f09c:	6c82      	ldr	r2, [r0, #72]
  32f09e:	447b      	add	r3, pc
  32f0a0:	585b      	ldr	r3, [r3, r1]
  32f0a2:	0111      	lsls	r1, r2, #4
  32f0a4:	3108      	adds	r1, #8
  32f0a6:	1c06      	adds	r6, r0, #0
  32f0a8:	58c8      	ldr	r0, [r1, r3]
  32f0aa:	1859      	adds	r1, r3, r1
  32f0ac:	6849      	ldr	r1, [r1, #4]
  32f0ae:	0112      	lsls	r2, r2, #4
  32f0b0:	b089      	sub	sp, #36
  32f0b2:	4689      	mov	r9, r1
  32f0b4:	1899      	adds	r1, r3, r2
  32f0b6:	6849      	ldr	r1, [r1, #4]
  32f0b8:	4682      	mov	sl, r0
  32f0ba:	6cf0      	ldr	r0, [r6, #76]
  32f0bc:	9103      	str	r1, [sp, #12]
  32f0be:	58d2      	ldr	r2, [r2, r3]
  32f0c0:	6d33      	ldr	r3, [r6, #80]
  32f0c2:	9202      	str	r2, [sp, #8]
  32f0c4:	4298      	cmp	r0, r3
  32f0c6:	d000      	beq.n	32f0ca <_ZN9SpawnZone16GetVisiblePointsEv+0x3e>
  32f0c8:	6530      	str	r0, [r6, #80]
  32f0ca:	2280      	movs	r2, #128
  32f0cc:	6ff3      	ldr	r3, [r6, #124]
  32f0ce:	58b2      	ldr	r2, [r6, r2]
  32f0d0:	1ad2      	subs	r2, r2, r3
  32f0d2:	1092      	asrs	r2, r2, #2
  32f0d4:	2a00      	cmp	r2, #0
  32f0d6:	d079      	beq.n	32f1cc <_ZN9SpawnZone16GetVisiblePointsEv+0x140>
  32f0d8:	1c31      	adds	r1, r6, #0
  32f0da:	466a      	mov	r2, sp
  32f0dc:	314c      	adds	r1, #76
  32f0de:	321c      	adds	r2, #28
  32f0e0:	2080      	movs	r0, #128
  32f0e2:	9104      	str	r1, [sp, #16]
  32f0e4:	2500      	movs	r5, #0
  32f0e6:	9205      	str	r2, [sp, #20]
  32f0e8:	4683      	mov	fp, r0
  32f0ea:	00aa      	lsls	r2, r5, #2
  32f0ec:	58d4      	ldr	r4, [r2, r3]
  32f0ee:	4652      	mov	r2, sl
  32f0f0:	6811      	ldr	r1, [r2, #0]
  32f0f2:	68a0      	ldr	r0, [r4, #8]
  32f0f4:	f74f ebd6 	blx	27e8a4 <_stack+0x1fe8a4>
  32f0f8:	4653      	mov	r3, sl
  32f0fa:	6859      	ldr	r1, [r3, #4]
  32f0fc:	1c07      	adds	r7, r0, #0
  32f0fe:	68e0      	ldr	r0, [r4, #12]
  32f100:	f74f ebd0 	blx	27e8a4 <_stack+0x1fe8a4>
  32f104:	1c39      	adds	r1, r7, #0
  32f106:	4680      	mov	r8, r0
  32f108:	1c38      	adds	r0, r7, #0
  32f10a:	f750 e840 	blx	27f18c <_stack+0x1ff18c>
  32f10e:	4641      	mov	r1, r8
  32f110:	1c07      	adds	r7, r0, #0
  32f112:	4640      	mov	r0, r8
  32f114:	f750 e83a 	blx	27f18c <_stack+0x1ff18c>
  32f118:	1c01      	adds	r1, r0, #0
  32f11a:	1c38      	adds	r0, r7, #0
  32f11c:	f74f ef5e 	blx	27efdc <_stack+0x1fefdc>
  32f120:	2100      	movs	r1, #0
  32f122:	f74f ef5c 	blx	27efdc <_stack+0x1fefdc>
  32f126:	f74f edda 	blx	27ecdc <_stack+0x1fecdc>
  32f12a:	f74f eb02 	blx	27e730 <_stack+0x1fe730>
  32f12e:	9000      	str	r0, [sp, #0]
  32f130:	9101      	str	r1, [sp, #4]
  32f132:	464a      	mov	r2, r9
  32f134:	6811      	ldr	r1, [r2, #0]
  32f136:	68a0      	ldr	r0, [r4, #8]
  32f138:	f74f ebb4 	blx	27e8a4 <_stack+0x1fe8a4>
  32f13c:	464b      	mov	r3, r9
  32f13e:	6859      	ldr	r1, [r3, #4]
  32f140:	1c07      	adds	r7, r0, #0
  32f142:	68e0      	ldr	r0, [r4, #12]
  32f144:	f74f ebae 	blx	27e8a4 <_stack+0x1fe8a4>
  32f148:	1c39      	adds	r1, r7, #0
  32f14a:	4680      	mov	r8, r0
  32f14c:	1c38      	adds	r0, r7, #0
  32f14e:	f750 e81e 	blx	27f18c <_stack+0x1ff18c>
  32f152:	4641      	mov	r1, r8
  32f154:	1c07      	adds	r7, r0, #0
  32f156:	4640      	mov	r0, r8
  32f158:	f750 e818 	blx	27f18c <_stack+0x1ff18c>
  32f15c:	1c01      	adds	r1, r0, #0
  32f15e:	1c38      	adds	r0, r7, #0
  32f160:	f74f ef3c 	blx	27efdc <_stack+0x1fefdc>
  32f164:	2100      	movs	r1, #0
  32f166:	f74f ef3a 	blx	27efdc <_stack+0x1fefdc>
  32f16a:	f74f edb8 	blx	27ecdc <_stack+0x1fecdc>
  32f16e:	f74f eae0 	blx	27e730 <_stack+0x1fe730>
  32f172:	f74f ed18 	blx	27eba4 <_stack+0x1feba4>
  32f176:	1c01      	adds	r1, r0, #0
  32f178:	9803      	ldr	r0, [sp, #12]
  32f17a:	2700      	movs	r7, #0
  32f17c:	f74f ee26 	blx	27edcc <_stack+0x1fedcc>
  32f180:	2800      	cmp	r0, #0
  32f182:	d000      	beq.n	32f186 <_ZN9SpawnZone16GetVisiblePointsEv+0xfa>
  32f184:	2701      	movs	r7, #1
  32f186:	9800      	ldr	r0, [sp, #0]
  32f188:	9901      	ldr	r1, [sp, #4]
  32f18a:	f74f ed0c 	blx	27eba4 <_stack+0x1feba4>
  32f18e:	063f      	lsls	r7, r7, #24
  32f190:	1c01      	adds	r1, r0, #0
  32f192:	9802      	ldr	r0, [sp, #8]
  32f194:	0e3f      	lsrs	r7, r7, #24
  32f196:	f74f ebf2 	blx	27e97c <_stack+0x1fe97c>
  32f19a:	2800      	cmp	r0, #0
  32f19c:	d120      	bne.n	32f1e0 <_ZN9SpawnZone16GetVisiblePointsEv+0x154>
  32f19e:	2300      	movs	r3, #0
  32f1a0:	2f00      	cmp	r7, #0
  32f1a2:	d10a      	bne.n	32f1ba <_ZN9SpawnZone16GetVisiblePointsEv+0x12e>
  32f1a4:	2b00      	cmp	r3, #0
  32f1a6:	d108      	bne.n	32f1ba <_ZN9SpawnZone16GetVisiblePointsEv+0x12e>
  32f1a8:	6d31      	ldr	r1, [r6, #80]
  32f1aa:	6d73      	ldr	r3, [r6, #84]
  32f1ac:	9407      	str	r4, [sp, #28]
  32f1ae:	4299      	cmp	r1, r3
  32f1b0:	d01c      	beq.n	32f1ec <_ZN9SpawnZone16GetVisiblePointsEv+0x160>
  32f1b2:	600c      	str	r4, [r1, #0]
  32f1b4:	6d33      	ldr	r3, [r6, #80]
  32f1b6:	3304      	adds	r3, #4
  32f1b8:	6533      	str	r3, [r6, #80]
  32f1ba:	4659      	mov	r1, fp
  32f1bc:	6ff3      	ldr	r3, [r6, #124]
  32f1be:	5872      	ldr	r2, [r6, r1]
  32f1c0:	3501      	adds	r5, #1
  32f1c2:	1ad2      	subs	r2, r2, r3
  32f1c4:	1092      	asrs	r2, r2, #2
  32f1c6:	4295      	cmp	r5, r2
  32f1c8:	d38f      	bcc.n	32f0ea <_ZN9SpawnZone16GetVisiblePointsEv+0x5e>
  32f1ca:	6cf0      	ldr	r0, [r6, #76]
  32f1cc:	6d31      	ldr	r1, [r6, #80]
  32f1ce:	f7fd fa35 	bl	32c63c <_ZSt14random_shuffleIPPK14SpawnPointInfoEvT_S4_>
  32f1d2:	b009      	add	sp, #36
  32f1d4:	bc3c      	pop	{r2, r3, r4, r5}
  32f1d6:	4690      	mov	r8, r2
  32f1d8:	4699      	mov	r9, r3
  32f1da:	46a2      	mov	sl, r4
  32f1dc:	46ab      	mov	fp, r5
  32f1de:	bdf0      	pop	{r4, r5, r6, r7, pc}
  32f1e0:	f7fc fea8 	bl	32bf34 <_Z14IsForceRespawnv>
  32f1e4:	2301      	movs	r3, #1
  32f1e6:	2800      	cmp	r0, #0
  32f1e8:	d0da      	beq.n	32f1a0 <_ZN9SpawnZone16GetVisiblePointsEv+0x114>
  32f1ea:	e7d8      	b.n	32f19e <_ZN9SpawnZone16GetVisiblePointsEv+0x112>
  32f1ec:	9804      	ldr	r0, [sp, #16]
  32f1ee:	9a05      	ldr	r2, [sp, #20]
  32f1f0:	f7ff fd66 	bl	32ecc0 <_ZNSt6vectorIPK14SpawnPointInfo13GameAllocatorIS2_EE18_M_insert_overflowEPS2_RKS2_RKSt11__true_typejb.clone.7>
  32f1f4:	e7e1      	b.n	32f1ba <_ZN9SpawnZone16GetVisiblePointsEv+0x12e>
  32f1f6:	46c0      	nop			(mov r8, r8)
  32f1f8:	00344ae6 	.word	0x00344ae6
  32f1fc:	000035a8 	.word	0x000035a8
