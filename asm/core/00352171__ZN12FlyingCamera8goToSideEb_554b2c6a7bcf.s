/* _ZN12FlyingCamera8goToSideEb
 * FlyingCamera::goToSide(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69838
 * Address: 0x00352171  Size: 0x162
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:FlyingCamera
 * Source file candidate: FlyingCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69838
 * Status: analysis listing
 */

00352170 <_ZN12FlyingCamera8goToSideEb>:
  352170:	b5f0      	push	{r4, r5, r6, r7, lr}
  352172:	4657      	mov	r7, sl
  352174:	4646      	mov	r6, r8
  352176:	b4c0      	push	{r6, r7}
  352178:	6845      	ldr	r5, [r0, #4]
  35217a:	b097      	sub	sp, #92
  35217c:	1c04      	adds	r4, r0, #0
  35217e:	468a      	mov	sl, r1
  352180:	2d00      	cmp	r5, #0
  352182:	d100      	bne.n	352186 <_ZN12FlyingCamera8goToSideEb+0x16>
  352184:	e094      	b.n	3522b0 <_ZN12FlyingCamera8goToSideEb+0x140>
  352186:	682b      	ldr	r3, [r5, #0]
  352188:	ae13      	add	r6, sp, #76
  35218a:	1c30      	adds	r0, r6, #0
  35218c:	1c29      	adds	r1, r5, #0
  35218e:	6e9b      	ldr	r3, [r3, #104]
  352190:	4798      	blx	r3
  352192:	23f0      	movs	r3, #240
  352194:	009b      	lsls	r3, r3, #2
  352196:	58e8      	ldr	r0, [r5, r3]
  352198:	f72c edfa 	blx	27ed90 <_stack+0x1fed90>
  35219c:	6871      	ldr	r1, [r6, #4]
  35219e:	1c07      	adds	r7, r0, #0
  3521a0:	f72c eff4 	blx	27f18c <_stack+0x1ff18c>
  3521a4:	68b1      	ldr	r1, [r6, #8]
  3521a6:	4680      	mov	r8, r0
  3521a8:	1c38      	adds	r0, r7, #0
  3521aa:	f72c eff0 	blx	27f18c <_stack+0x1ff18c>
  3521ae:	9913      	ldr	r1, [sp, #76]
  3521b0:	1c06      	adds	r6, r0, #0
  3521b2:	1c38      	adds	r0, r7, #0
  3521b4:	f72c efea 	blx	27f18c <_stack+0x1ff18c>
  3521b8:	4642      	mov	r2, r8
  3521ba:	23ef      	movs	r3, #239
  3521bc:	6462      	str	r2, [r4, #68]
  3521be:	64a6      	str	r6, [r4, #72]
  3521c0:	009b      	lsls	r3, r3, #2
  3521c2:	6420      	str	r0, [r4, #64]
  3521c4:	58e8      	ldr	r0, [r5, r3]
  3521c6:	f72c ede4 	blx	27ed90 <_stack+0x1fed90>
  3521ca:	64a0      	str	r0, [r4, #72]
  3521cc:	682b      	ldr	r3, [r5, #0]
  3521ce:	ae10      	add	r6, sp, #64
  3521d0:	1c30      	adds	r0, r6, #0
  3521d2:	6ddb      	ldr	r3, [r3, #92]
  3521d4:	1c29      	adds	r1, r5, #0
  3521d6:	4798      	blx	r3
  3521d8:	6c61      	ldr	r1, [r4, #68]
  3521da:	6870      	ldr	r0, [r6, #4]
  3521dc:	f72c eefe 	blx	27efdc <_stack+0x1fefdc>
  3521e0:	6ca1      	ldr	r1, [r4, #72]
  3521e2:	4680      	mov	r8, r0
  3521e4:	68b0      	ldr	r0, [r6, #8]
  3521e6:	f72c eefa 	blx	27efdc <_stack+0x1fefdc>
  3521ea:	6c21      	ldr	r1, [r4, #64]
  3521ec:	1c07      	adds	r7, r0, #0
  3521ee:	9810      	ldr	r0, [sp, #64]
  3521f0:	f72c eef4 	blx	27efdc <_stack+0x1fefdc>
  3521f4:	ae0d      	add	r6, sp, #52
  3521f6:	4643      	mov	r3, r8
  3521f8:	900d      	str	r0, [sp, #52]
  3521fa:	6073      	str	r3, [r6, #4]
  3521fc:	60b7      	str	r7, [r6, #8]
  3521fe:	1c20      	adds	r0, r4, #0
  352200:	1c31      	adds	r1, r6, #0
  352202:	f7fd fec1 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  352206:	4652      	mov	r2, sl
  352208:	2a00      	cmp	r2, #0
  35220a:	d156      	bne.n	3522ba <_ZN12FlyingCamera8goToSideEb+0x14a>
  35220c:	682b      	ldr	r3, [r5, #0]
  35220e:	ae0a      	add	r6, sp, #40
  352210:	1c30      	adds	r0, r6, #0
  352212:	6e5b      	ldr	r3, [r3, #100]
  352214:	1c29      	adds	r1, r5, #0
  352216:	4798      	blx	r3
  352218:	9b0a      	ldr	r3, [sp, #40]
  35221a:	2280      	movs	r2, #128
  35221c:	0612      	lsls	r2, r2, #24
  35221e:	18d2      	adds	r2, r2, r3
  352220:	6873      	ldr	r3, [r6, #4]
  352222:	4690      	mov	r8, r2
  352224:	2280      	movs	r2, #128
  352226:	68b7      	ldr	r7, [r6, #8]
  352228:	0612      	lsls	r2, r2, #24
  35222a:	18d2      	adds	r2, r2, r3
  35222c:	2380      	movs	r3, #128
  35222e:	061b      	lsls	r3, r3, #24
  352230:	4692      	mov	sl, r2
  352232:	18fb      	adds	r3, r7, r3
  352234:	4642      	mov	r2, r8
  352236:	1c1f      	adds	r7, r3, #0
  352238:	9207      	str	r2, [sp, #28]
  35223a:	ab07      	add	r3, sp, #28
  35223c:	4652      	mov	r2, sl
  35223e:	605a      	str	r2, [r3, #4]
  352240:	609f      	str	r7, [r3, #8]
  352242:	23ed      	movs	r3, #237
  352244:	009b      	lsls	r3, r3, #2
  352246:	58e8      	ldr	r0, [r5, r3]
  352248:	f72c eda2 	blx	27ed90 <_stack+0x1fed90>
  35224c:	4641      	mov	r1, r8
  35224e:	1c06      	adds	r6, r0, #0
  352250:	f72c ef9c 	blx	27f18c <_stack+0x1ff18c>
  352254:	4651      	mov	r1, sl
  352256:	64e0      	str	r0, [r4, #76]
  352258:	1c30      	adds	r0, r6, #0
  35225a:	f72c ef98 	blx	27f18c <_stack+0x1ff18c>
  35225e:	1c39      	adds	r1, r7, #0
  352260:	6520      	str	r0, [r4, #80]
  352262:	1c30      	adds	r0, r6, #0
  352264:	f72c ef92 	blx	27f18c <_stack+0x1ff18c>
  352268:	23ee      	movs	r3, #238
  35226a:	009b      	lsls	r3, r3, #2
  35226c:	6560      	str	r0, [r4, #84]
  35226e:	58e8      	ldr	r0, [r5, r3]
  352270:	ae04      	add	r6, sp, #16
  352272:	4240      	negs	r0, r0
  352274:	f72c ed8c 	blx	27ed90 <_stack+0x1fed90>
  352278:	6560      	str	r0, [r4, #84]
  35227a:	682b      	ldr	r3, [r5, #0]
  35227c:	1c30      	adds	r0, r6, #0
  35227e:	1c29      	adds	r1, r5, #0
  352280:	6ddb      	ldr	r3, [r3, #92]
  352282:	4798      	blx	r3
  352284:	6d21      	ldr	r1, [r4, #80]
  352286:	6870      	ldr	r0, [r6, #4]
  352288:	f72c eb0c 	blx	27e8a4 <_stack+0x1fe8a4>
  35228c:	6d61      	ldr	r1, [r4, #84]
  35228e:	1c07      	adds	r7, r0, #0
  352290:	68b0      	ldr	r0, [r6, #8]
  352292:	f72c eb08 	blx	27e8a4 <_stack+0x1fe8a4>
  352296:	6ce1      	ldr	r1, [r4, #76]
  352298:	1c06      	adds	r6, r0, #0
  35229a:	9804      	ldr	r0, [sp, #16]
  35229c:	f72c eb02 	blx	27e8a4 <_stack+0x1fe8a4>
  3522a0:	ad01      	add	r5, sp, #4
  3522a2:	9001      	str	r0, [sp, #4]
  3522a4:	606f      	str	r7, [r5, #4]
  3522a6:	60ae      	str	r6, [r5, #8]
  3522a8:	1c20      	adds	r0, r4, #0
  3522aa:	1c29      	adds	r1, r5, #0
  3522ac:	f7fd fe64 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  3522b0:	b017      	add	sp, #92
  3522b2:	bc0c      	pop	{r2, r3}
  3522b4:	4690      	mov	r8, r2
  3522b6:	469a      	mov	sl, r3
  3522b8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3522ba:	682b      	ldr	r3, [r5, #0]
  3522bc:	ae07      	add	r6, sp, #28
  3522be:	1c30      	adds	r0, r6, #0
  3522c0:	6e5b      	ldr	r3, [r3, #100]
  3522c2:	1c29      	adds	r1, r5, #0
  3522c4:	4798      	blx	r3
  3522c6:	9b07      	ldr	r3, [sp, #28]
  3522c8:	6872      	ldr	r2, [r6, #4]
  3522ca:	68b7      	ldr	r7, [r6, #8]
  3522cc:	4698      	mov	r8, r3
  3522ce:	4692      	mov	sl, r2
  3522d0:	e7b7      	b.n	352242 <_ZN12FlyingCamera8goToSideEb+0xd2>
