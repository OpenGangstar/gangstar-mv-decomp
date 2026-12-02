/* _ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf
 * Helicopter::respondToCollision(glitch::core::vector3d<float> const&, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50374
 * Address: 0x0033e1c9  Size: 0x180
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50374
 * Status: analysis listing
 */

0033e1c8 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf>:
  33e1c8:	b5f0      	push	{r4, r5, r6, r7, lr}
  33e1ca:	4657      	mov	r7, sl
  33e1cc:	464e      	mov	r6, r9
  33e1ce:	4645      	mov	r5, r8
  33e1d0:	b4e0      	push	{r5, r6, r7}
  33e1d2:	6803      	ldr	r3, [r0, #0]
  33e1d4:	b084      	sub	sp, #16
  33e1d6:	af01      	add	r7, sp, #4
  33e1d8:	1c04      	adds	r4, r0, #0
  33e1da:	6e9b      	ldr	r3, [r3, #104]
  33e1dc:	1c0d      	adds	r5, r1, #0
  33e1de:	1c38      	adds	r0, r7, #0
  33e1e0:	1c21      	adds	r1, r4, #0
  33e1e2:	4690      	mov	r8, r2
  33e1e4:	4798      	blx	r3
  33e1e6:	20fe      	movs	r0, #254
  33e1e8:	4641      	mov	r1, r8
  33e1ea:	0580      	lsls	r0, r0, #22
  33e1ec:	f740 ef62 	blx	27f0b4 <_stack+0x1ff0b4>
  33e1f0:	6829      	ldr	r1, [r5, #0]
  33e1f2:	1c06      	adds	r6, r0, #0
  33e1f4:	f740 efca 	blx	27f18c <_stack+0x1ff18c>
  33e1f8:	9901      	ldr	r1, [sp, #4]
  33e1fa:	f740 efc8 	blx	27f18c <_stack+0x1ff18c>
  33e1fe:	6869      	ldr	r1, [r5, #4]
  33e200:	4682      	mov	sl, r0
  33e202:	1c30      	adds	r0, r6, #0
  33e204:	f740 efc2 	blx	27f18c <_stack+0x1ff18c>
  33e208:	6879      	ldr	r1, [r7, #4]
  33e20a:	f740 efc0 	blx	27f18c <_stack+0x1ff18c>
  33e20e:	1c01      	adds	r1, r0, #0
  33e210:	4650      	mov	r0, sl
  33e212:	f740 eee4 	blx	27efdc <_stack+0x1fefdc>
  33e216:	68a9      	ldr	r1, [r5, #8]
  33e218:	4682      	mov	sl, r0
  33e21a:	1c30      	adds	r0, r6, #0
  33e21c:	f740 efb6 	blx	27f18c <_stack+0x1ff18c>
  33e220:	68b9      	ldr	r1, [r7, #8]
  33e222:	f740 efb4 	blx	27f18c <_stack+0x1ff18c>
  33e226:	1c01      	adds	r1, r0, #0
  33e228:	4650      	mov	r0, sl
  33e22a:	f740 eed8 	blx	27efdc <_stack+0x1fefdc>
  33e22e:	2788      	movs	r7, #136
  33e230:	59e6      	ldr	r6, [r4, r7]
  33e232:	4682      	mov	sl, r0
  33e234:	4641      	mov	r1, r8
  33e236:	6b33      	ldr	r3, [r6, #48]
  33e238:	4699      	mov	r9, r3
  33e23a:	2380      	movs	r3, #128
  33e23c:	061b      	lsls	r3, r3, #24
  33e23e:	1c18      	adds	r0, r3, #0
  33e240:	4450      	add	r0, sl
  33e242:	f740 efa4 	blx	27f18c <_stack+0x1ff18c>
  33e246:	493e      	ldr	r1, [pc, #248]	(33e340 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x178>)
  33e248:	f740 efa0 	blx	27f18c <_stack+0x1ff18c>
  33e24c:	2100      	movs	r1, #0
  33e24e:	1c05      	adds	r5, r0, #0
  33e250:	f740 ecc6 	blx	27ebe0 <_stack+0x1febe0>
  33e254:	2800      	cmp	r0, #0
  33e256:	d14c      	bne.n	33e2f2 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x12a>
  33e258:	1c28      	adds	r0, r5, #0
  33e25a:	493a      	ldr	r1, [pc, #232]	(33e344 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x17c>)
  33e25c:	f740 ecc0 	blx	27ebe0 <_stack+0x1febe0>
  33e260:	2800      	cmp	r0, #0
  33e262:	d15a      	bne.n	33e31a <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x152>
  33e264:	4648      	mov	r0, r9
  33e266:	4937      	ldr	r1, [pc, #220]	(33e344 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x17c>)
  33e268:	f740 eeb8 	blx	27efdc <_stack+0x1fefdc>
  33e26c:	6330      	str	r0, [r6, #48]
  33e26e:	59e6      	ldr	r6, [r4, r7]
  33e270:	4d34      	ldr	r5, [pc, #208]	(33e344 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x17c>)
  33e272:	3648      	adds	r6, #72
  33e274:	6b30      	ldr	r0, [r6, #48]
  33e276:	1c29      	adds	r1, r5, #0
  33e278:	f740 eeb0 	blx	27efdc <_stack+0x1fefdc>
  33e27c:	6330      	str	r0, [r6, #48]
  33e27e:	2688      	movs	r6, #136
  33e280:	59a7      	ldr	r7, [r4, r6]
  33e282:	4651      	mov	r1, sl
  33e284:	4640      	mov	r0, r8
  33e286:	3790      	adds	r7, #144
  33e288:	6b3b      	ldr	r3, [r7, #48]
  33e28a:	4699      	mov	r9, r3
  33e28c:	f740 ef7e 	blx	27f18c <_stack+0x1ff18c>
  33e290:	492b      	ldr	r1, [pc, #172]	(33e340 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x178>)
  33e292:	f740 ef7c 	blx	27f18c <_stack+0x1ff18c>
  33e296:	2100      	movs	r1, #0
  33e298:	1c05      	adds	r5, r0, #0
  33e29a:	f740 eca2 	blx	27ebe0 <_stack+0x1febe0>
  33e29e:	2800      	cmp	r0, #0
  33e2a0:	d131      	bne.n	33e306 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x13e>
  33e2a2:	1c28      	adds	r0, r5, #0
  33e2a4:	4927      	ldr	r1, [pc, #156]	(33e344 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x17c>)
  33e2a6:	f740 ec9c 	blx	27ebe0 <_stack+0x1febe0>
  33e2aa:	2800      	cmp	r0, #0
  33e2ac:	d13e      	bne.n	33e32c <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x164>
  33e2ae:	4648      	mov	r0, r9
  33e2b0:	4924      	ldr	r1, [pc, #144]	(33e344 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x17c>)
  33e2b2:	f740 ee94 	blx	27efdc <_stack+0x1fefdc>
  33e2b6:	6338      	str	r0, [r7, #48]
  33e2b8:	59a6      	ldr	r6, [r4, r6]
  33e2ba:	4d22      	ldr	r5, [pc, #136]	(33e344 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0x17c>)
  33e2bc:	36d8      	adds	r6, #216
  33e2be:	6b30      	ldr	r0, [r6, #48]
  33e2c0:	1c29      	adds	r1, r5, #0
  33e2c2:	f740 ee8c 	blx	27efdc <_stack+0x1fefdc>
  33e2c6:	2288      	movs	r2, #136
  33e2c8:	6330      	str	r0, [r6, #48]
  33e2ca:	58a0      	ldr	r0, [r4, r2]
  33e2cc:	2300      	movs	r3, #0
  33e2ce:	2134      	movs	r1, #52
  33e2d0:	5443      	strb	r3, [r0, r1]
  33e2d2:	58a0      	ldr	r0, [r4, r2]
  33e2d4:	217c      	movs	r1, #124
  33e2d6:	b004      	add	sp, #16
  33e2d8:	5443      	strb	r3, [r0, r1]
  33e2da:	58a1      	ldr	r1, [r4, r2]
  33e2dc:	31c4      	adds	r1, #196
  33e2de:	700b      	strb	r3, [r1, #0]
  33e2e0:	58a2      	ldr	r2, [r4, r2]
  33e2e2:	320d      	adds	r2, #13
  33e2e4:	32ff      	adds	r2, #255
  33e2e6:	7013      	strb	r3, [r2, #0]
  33e2e8:	bc1c      	pop	{r2, r3, r4}
  33e2ea:	4690      	mov	r8, r2
  33e2ec:	4699      	mov	r9, r3
  33e2ee:	46a2      	mov	sl, r4
  33e2f0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  33e2f2:	4648      	mov	r0, r9
  33e2f4:	2100      	movs	r1, #0
  33e2f6:	f740 ee72 	blx	27efdc <_stack+0x1fefdc>
  33e2fa:	6330      	str	r0, [r6, #48]
  33e2fc:	59e6      	ldr	r6, [r4, r7]
  33e2fe:	2500      	movs	r5, #0
  33e300:	3648      	adds	r6, #72
  33e302:	6b30      	ldr	r0, [r6, #48]
  33e304:	e7b7      	b.n	33e276 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xae>
  33e306:	4648      	mov	r0, r9
  33e308:	2100      	movs	r1, #0
  33e30a:	f740 ee68 	blx	27efdc <_stack+0x1fefdc>
  33e30e:	6338      	str	r0, [r7, #48]
  33e310:	59a6      	ldr	r6, [r4, r6]
  33e312:	2500      	movs	r5, #0
  33e314:	36d8      	adds	r6, #216
  33e316:	6b30      	ldr	r0, [r6, #48]
  33e318:	e7d2      	b.n	33e2c0 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xf8>
  33e31a:	4648      	mov	r0, r9
  33e31c:	1c29      	adds	r1, r5, #0
  33e31e:	f740 ee5e 	blx	27efdc <_stack+0x1fefdc>
  33e322:	6330      	str	r0, [r6, #48]
  33e324:	59e6      	ldr	r6, [r4, r7]
  33e326:	3648      	adds	r6, #72
  33e328:	6b30      	ldr	r0, [r6, #48]
  33e32a:	e7a4      	b.n	33e276 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xae>
  33e32c:	4648      	mov	r0, r9
  33e32e:	1c29      	adds	r1, r5, #0
  33e330:	f740 ee54 	blx	27efdc <_stack+0x1fefdc>
  33e334:	6338      	str	r0, [r7, #48]
  33e336:	59a6      	ldr	r6, [r4, r6]
  33e338:	36d8      	adds	r6, #216
  33e33a:	6b30      	ldr	r0, [r6, #48]
  33e33c:	e7c0      	b.n	33e2c0 <_ZN10Helicopter18respondToCollisionERKN6glitch4core8vector3dIfEEf+0xf8>
  33e33e:	46c0      	nop			(mov r8, r8)
  33e340:	41700000 	.word	0x41700000
  33e344:	442f0000 	.word	0x442f0000
