/* _ZN13VehicleCamera6updateEf
 * VehicleCamera::update(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66192
 * Address: 0x00354221  Size: 0x3ec
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleCamera
 * Source file candidate: VehicleCamera.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66192
 * Status: analysis listing
 */

00354220 <_ZN13VehicleCamera6updateEf>:
  354220:	b5f0      	push	{r4, r5, r6, r7, lr}
  354222:	465f      	mov	r7, fp
  354224:	4656      	mov	r6, sl
  354226:	464d      	mov	r5, r9
  354228:	4644      	mov	r4, r8
  35422a:	b4f0      	push	{r4, r5, r6, r7}
  35422c:	b0b7      	sub	sp, #220
  35422e:	9103      	str	r1, [sp, #12]
  354230:	6845      	ldr	r5, [r0, #4]
  354232:	1c04      	adds	r4, r0, #0
  354234:	2d00      	cmp	r5, #0
  354236:	d100      	bne.n	35423a <_ZN13VehicleCamera6updateEf+0x1a>
  354238:	e167      	b.n	35450a <_ZN13VehicleCamera6updateEf+0x2ea>
  35423a:	692b      	ldr	r3, [r5, #16]
  35423c:	2b00      	cmp	r3, #0
  35423e:	d100      	bne.n	354242 <_ZN13VehicleCamera6updateEf+0x22>
  354240:	e163      	b.n	35450a <_ZN13VehicleCamera6updateEf+0x2ea>
  354242:	6900      	ldr	r0, [r0, #16]
  354244:	6ce1      	ldr	r1, [r4, #76]
  354246:	f72a eb2e 	blx	27e8a4 <_stack+0x1fe8a4>
  35424a:	9005      	str	r0, [sp, #20]
  35424c:	682b      	ldr	r3, [r5, #0]
  35424e:	ae33      	add	r6, sp, #204
  354250:	1c29      	adds	r1, r5, #0
  354252:	1c30      	adds	r0, r6, #0
  354254:	6ddb      	ldr	r3, [r3, #92]
  354256:	4798      	blx	r3
  354258:	68b3      	ldr	r3, [r6, #8]
  35425a:	6860      	ldr	r0, [r4, #4]
  35425c:	ae30      	add	r6, sp, #192
  35425e:	6123      	str	r3, [r4, #16]
  354260:	f7f8 ff02 	bl	34d068 <_ZN7Vehicle11getVelDirecEv>
  354264:	9004      	str	r0, [sp, #16]
  354266:	6860      	ldr	r0, [r4, #4]
  354268:	238c      	movs	r3, #140
  35426a:	ad2d      	add	r5, sp, #180
  35426c:	6802      	ldr	r2, [r0, #0]
  35426e:	58d3      	ldr	r3, [r2, r3]
  354270:	4798      	blx	r3
  354272:	6b21      	ldr	r1, [r4, #48]
  354274:	4681      	mov	r9, r0
  354276:	f72a eb16 	blx	27e8a4 <_stack+0x1fe8a4>
  35427a:	6823      	ldr	r3, [r4, #0]
  35427c:	1c21      	adds	r1, r4, #0
  35427e:	4682      	mov	sl, r0
  354280:	695b      	ldr	r3, [r3, #20]
  354282:	1c30      	adds	r0, r6, #0
  354284:	4798      	blx	r3
  354286:	6861      	ldr	r1, [r4, #4]
  354288:	1c28      	adds	r0, r5, #0
  35428a:	680b      	ldr	r3, [r1, #0]
  35428c:	6e5b      	ldr	r3, [r3, #100]
  35428e:	4798      	blx	r3
  354290:	992d      	ldr	r1, [sp, #180]
  354292:	9830      	ldr	r0, [sp, #192]
  354294:	f72a ef7a 	blx	27f18c <_stack+0x1ff18c>
  354298:	6869      	ldr	r1, [r5, #4]
  35429a:	1c07      	adds	r7, r0, #0
  35429c:	6870      	ldr	r0, [r6, #4]
  35429e:	f72a ef76 	blx	27f18c <_stack+0x1ff18c>
  3542a2:	1c01      	adds	r1, r0, #0
  3542a4:	1c38      	adds	r0, r7, #0
  3542a6:	f72a ee9a 	blx	27efdc <_stack+0x1fefdc>
  3542aa:	68a9      	ldr	r1, [r5, #8]
  3542ac:	1c07      	adds	r7, r0, #0
  3542ae:	68b0      	ldr	r0, [r6, #8]
  3542b0:	f72a ef6c 	blx	27f18c <_stack+0x1ff18c>
  3542b4:	1c01      	adds	r1, r0, #0
  3542b6:	1c38      	adds	r0, r7, #0
  3542b8:	f72a ee90 	blx	27efdc <_stack+0x1fefdc>
  3542bc:	6823      	ldr	r3, [r4, #0]
  3542be:	ae2a      	add	r6, sp, #168
  3542c0:	4680      	mov	r8, r0
  3542c2:	695b      	ldr	r3, [r3, #20]
  3542c4:	1c30      	adds	r0, r6, #0
  3542c6:	1c21      	adds	r1, r4, #0
  3542c8:	4798      	blx	r3
  3542ca:	6861      	ldr	r1, [r4, #4]
  3542cc:	ad27      	add	r5, sp, #156
  3542ce:	1c28      	adds	r0, r5, #0
  3542d0:	680b      	ldr	r3, [r1, #0]
  3542d2:	6e9b      	ldr	r3, [r3, #104]
  3542d4:	4798      	blx	r3
  3542d6:	9927      	ldr	r1, [sp, #156]
  3542d8:	982a      	ldr	r0, [sp, #168]
  3542da:	f72a ef58 	blx	27f18c <_stack+0x1ff18c>
  3542de:	6869      	ldr	r1, [r5, #4]
  3542e0:	1c07      	adds	r7, r0, #0
  3542e2:	6870      	ldr	r0, [r6, #4]
  3542e4:	f72a ef52 	blx	27f18c <_stack+0x1ff18c>
  3542e8:	1c01      	adds	r1, r0, #0
  3542ea:	1c38      	adds	r0, r7, #0
  3542ec:	f72a ee76 	blx	27efdc <_stack+0x1fefdc>
  3542f0:	68a9      	ldr	r1, [r5, #8]
  3542f2:	1c07      	adds	r7, r0, #0
  3542f4:	68b0      	ldr	r0, [r6, #8]
  3542f6:	f72a ef4a 	blx	27f18c <_stack+0x1ff18c>
  3542fa:	1c01      	adds	r1, r0, #0
  3542fc:	1c38      	adds	r0, r7, #0
  3542fe:	f72a ee6e 	blx	27efdc <_stack+0x1fefdc>
  354302:	6861      	ldr	r1, [r4, #4]
  354304:	ad21      	add	r5, sp, #132
  354306:	4683      	mov	fp, r0
  354308:	680b      	ldr	r3, [r1, #0]
  35430a:	1c28      	adds	r0, r5, #0
  35430c:	6ddb      	ldr	r3, [r3, #92]
  35430e:	4798      	blx	r3
  354310:	6869      	ldr	r1, [r5, #4]
  354312:	68e0      	ldr	r0, [r4, #12]
  354314:	f72a eac6 	blx	27e8a4 <_stack+0x1fe8a4>
  354318:	68a9      	ldr	r1, [r5, #8]
  35431a:	1c06      	adds	r6, r0, #0
  35431c:	6920      	ldr	r0, [r4, #16]
  35431e:	f72a eac2 	blx	27e8a4 <_stack+0x1fe8a4>
  354322:	9921      	ldr	r1, [sp, #132]
  354324:	1c07      	adds	r7, r0, #0
  354326:	68a0      	ldr	r0, [r4, #8]
  354328:	f72a eabc 	blx	27e8a4 <_stack+0x1fe8a4>
  35432c:	ad1e      	add	r5, sp, #120
  35432e:	606e      	str	r6, [r5, #4]
  354330:	60af      	str	r7, [r5, #8]
  354332:	901e      	str	r0, [sp, #120]
  354334:	1c28      	adds	r0, r5, #0
  354336:	f73b fd9f 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  35433a:	6803      	ldr	r3, [r0, #0]
  35433c:	ad24      	add	r5, sp, #144
  35433e:	9324      	str	r3, [sp, #144]
  354340:	6843      	ldr	r3, [r0, #4]
  354342:	606b      	str	r3, [r5, #4]
  354344:	6883      	ldr	r3, [r0, #8]
  354346:	4640      	mov	r0, r8
  354348:	60ab      	str	r3, [r5, #8]
  35434a:	f72a ecc8 	blx	27ecdc <_stack+0x1fecdc>
  35434e:	4ba9      	ldr	r3, [pc, #676]	(3545f4 <_ZN13VehicleCamera6updateEf+0x3d4>)
  354350:	4aa7      	ldr	r2, [pc, #668]	(3545f0 <_ZN13VehicleCamera6updateEf+0x3d0>)
  354352:	1c06      	adds	r6, r0, #0
  354354:	1c0f      	adds	r7, r1, #0
  354356:	f72a ec56 	blx	27ec04 <_stack+0x1fec04>
  35435a:	2800      	cmp	r0, #0
  35435c:	d01d      	beq.n	35439a <_ZN13VehicleCamera6updateEf+0x17a>
  35435e:	4640      	mov	r0, r8
  354360:	49a7      	ldr	r1, [pc, #668]	(354600 <_ZN13VehicleCamera6updateEf+0x3e0>)
  354362:	f72a ea6a 	blx	27e838 <_stack+0x1fe838>
  354366:	2800      	cmp	r0, #0
  354368:	d017      	beq.n	35439a <_ZN13VehicleCamera6updateEf+0x17a>
  35436a:	6866      	ldr	r6, [r4, #4]
  35436c:	23ed      	movs	r3, #237
  35436e:	009b      	lsls	r3, r3, #2
  354370:	58f0      	ldr	r0, [r6, r3]
  354372:	f72a ed0e 	blx	27ed90 <_stack+0x1fed90>
  354376:	49a3      	ldr	r1, [pc, #652]	(354604 <_ZN13VehicleCamera6updateEf+0x3e4>)
  354378:	1c07      	adds	r7, r0, #0
  35437a:	4650      	mov	r0, sl
  35437c:	f72a ee9a 	blx	27f0b4 <_stack+0x1ff0b4>
  354380:	1c01      	adds	r1, r0, #0
  354382:	1c38      	adds	r0, r7, #0
  354384:	f72a ef02 	blx	27f18c <_stack+0x1ff18c>
  354388:	9903      	ldr	r1, [sp, #12]
  35438a:	f72a ef00 	blx	27f18c <_stack+0x1ff18c>
  35438e:	1c01      	adds	r1, r0, #0
  354390:	6ae0      	ldr	r0, [r4, #44]
  354392:	f72a ee24 	blx	27efdc <_stack+0x1fefdc>
  354396:	62e0      	str	r0, [r4, #44]
  354398:	e009      	b.n	3543ae <_ZN13VehicleCamera6updateEf+0x18e>
  35439a:	1c30      	adds	r0, r6, #0
  35439c:	1c39      	adds	r1, r7, #0
  35439e:	4a96      	ldr	r2, [pc, #600]	(3545f8 <_ZN13VehicleCamera6updateEf+0x3d8>)
  3543a0:	4b96      	ldr	r3, [pc, #600]	(3545fc <_ZN13VehicleCamera6updateEf+0x3dc>)
  3543a2:	f72a e87c 	blx	27e49c <_stack+0x1fe49c>
  3543a6:	2800      	cmp	r0, #0
  3543a8:	d000      	beq.n	3543ac <_ZN13VehicleCamera6updateEf+0x18c>
  3543aa:	e0b7      	b.n	35451c <_ZN13VehicleCamera6updateEf+0x2fc>
  3543ac:	6866      	ldr	r6, [r4, #4]
  3543ae:	464b      	mov	r3, r9
  3543b0:	6323      	str	r3, [r4, #48]
  3543b2:	6ae3      	ldr	r3, [r4, #44]
  3543b4:	469a      	mov	sl, r3
  3543b6:	23ec      	movs	r3, #236
  3543b8:	009b      	lsls	r3, r3, #2
  3543ba:	58f0      	ldr	r0, [r6, r3]
  3543bc:	f72a ece8 	blx	27ed90 <_stack+0x1fed90>
  3543c0:	1c07      	adds	r7, r0, #0
  3543c2:	1c39      	adds	r1, r7, #0
  3543c4:	4650      	mov	r0, sl
  3543c6:	f72a ec0c 	blx	27ebe0 <_stack+0x1febe0>
  3543ca:	2800      	cmp	r0, #0
  3543cc:	d000      	beq.n	3543d0 <_ZN13VehicleCamera6updateEf+0x1b0>
  3543ce:	e0a3      	b.n	354518 <_ZN13VehicleCamera6updateEf+0x2f8>
  3543d0:	4657      	mov	r7, sl
  3543d2:	23ed      	movs	r3, #237
  3543d4:	009b      	lsls	r3, r3, #2
  3543d6:	58f0      	ldr	r0, [r6, r3]
  3543d8:	f72a ecda 	blx	27ed90 <_stack+0x1fed90>
  3543dc:	1c39      	adds	r1, r7, #0
  3543de:	4682      	mov	sl, r0
  3543e0:	f72a ebfe 	blx	27ebe0 <_stack+0x1febe0>
  3543e4:	2800      	cmp	r0, #0
  3543e6:	d001      	beq.n	3543ec <_ZN13VehicleCamera6updateEf+0x1cc>
  3543e8:	4653      	mov	r3, sl
  3543ea:	62e3      	str	r3, [r4, #44]
  3543ec:	9b04      	ldr	r3, [sp, #16]
  3543ee:	2b03      	cmp	r3, #3
  3543f0:	d100      	bne.n	3543f4 <_ZN13VehicleCamera6updateEf+0x1d4>
  3543f2:	e0a5      	b.n	354540 <_ZN13VehicleCamera6updateEf+0x320>
  3543f4:	9b04      	ldr	r3, [sp, #16]
  3543f6:	2b01      	cmp	r3, #1
  3543f8:	d100      	bne.n	3543fc <_ZN13VehicleCamera6updateEf+0x1dc>
  3543fa:	e0d1      	b.n	3545a0 <_ZN13VehicleCamera6updateEf+0x380>
  3543fc:	ab15      	add	r3, sp, #84
  3543fe:	4698      	mov	r8, r3
  354400:	6833      	ldr	r3, [r6, #0]
  354402:	1c31      	adds	r1, r6, #0
  354404:	4640      	mov	r0, r8
  354406:	6e9b      	ldr	r3, [r3, #104]
  354408:	4798      	blx	r3
  35440a:	6866      	ldr	r6, [r4, #4]
  35440c:	23f0      	movs	r3, #240
  35440e:	009b      	lsls	r3, r3, #2
  354410:	58f0      	ldr	r0, [r6, r3]
  354412:	f72a ecbe 	blx	27ed90 <_stack+0x1fed90>
  354416:	4643      	mov	r3, r8
  354418:	6859      	ldr	r1, [r3, #4]
  35441a:	1c07      	adds	r7, r0, #0
  35441c:	f72a eeb6 	blx	27f18c <_stack+0x1ff18c>
  354420:	4643      	mov	r3, r8
  354422:	6899      	ldr	r1, [r3, #8]
  354424:	4682      	mov	sl, r0
  354426:	1c38      	adds	r0, r7, #0
  354428:	f72a eeb0 	blx	27f18c <_stack+0x1ff18c>
  35442c:	9915      	ldr	r1, [sp, #84]
  35442e:	4680      	mov	r8, r0
  354430:	1c38      	adds	r0, r7, #0
  354432:	f72a eeac 	blx	27f18c <_stack+0x1ff18c>
  354436:	4653      	mov	r3, sl
  354438:	63a3      	str	r3, [r4, #56]
  35443a:	4643      	mov	r3, r8
  35443c:	63e3      	str	r3, [r4, #60]
  35443e:	23ef      	movs	r3, #239
  354440:	009b      	lsls	r3, r3, #2
  354442:	6360      	str	r0, [r4, #52]
  354444:	58f0      	ldr	r0, [r6, r3]
  354446:	f72a eca4 	blx	27ed90 <_stack+0x1fed90>
  35444a:	63e0      	str	r0, [r4, #60]
  35444c:	6833      	ldr	r3, [r6, #0]
  35444e:	af12      	add	r7, sp, #72
  354450:	1c38      	adds	r0, r7, #0
  354452:	6ddb      	ldr	r3, [r3, #92]
  354454:	1c31      	adds	r1, r6, #0
  354456:	4798      	blx	r3
  354458:	6ba1      	ldr	r1, [r4, #56]
  35445a:	6878      	ldr	r0, [r7, #4]
  35445c:	f72a edbe 	blx	27efdc <_stack+0x1fefdc>
  354460:	6be1      	ldr	r1, [r4, #60]
  354462:	4680      	mov	r8, r0
  354464:	68b8      	ldr	r0, [r7, #8]
  354466:	f72a edba 	blx	27efdc <_stack+0x1fefdc>
  35446a:	6b61      	ldr	r1, [r4, #52]
  35446c:	1c07      	adds	r7, r0, #0
  35446e:	9812      	ldr	r0, [sp, #72]
  354470:	f72a edb4 	blx	27efdc <_stack+0x1fefdc>
  354474:	ae0f      	add	r6, sp, #60
  354476:	4643      	mov	r3, r8
  354478:	6073      	str	r3, [r6, #4]
  35447a:	60b7      	str	r7, [r6, #8]
  35447c:	1c31      	adds	r1, r6, #0
  35447e:	900f      	str	r0, [sp, #60]
  354480:	1c20      	adds	r0, r4, #0
  354482:	f7fb fd81 	bl	34ff88 <_ZN6Camera9setLookAtERKN6glitch4core8vector3dIfEE>
  354486:	6861      	ldr	r1, [r4, #4]
  354488:	ae0c      	add	r6, sp, #48
  35448a:	1c30      	adds	r0, r6, #0
  35448c:	680b      	ldr	r3, [r1, #0]
  35448e:	6ddb      	ldr	r3, [r3, #92]
  354490:	4798      	blx	r3
  354492:	68b3      	ldr	r3, [r6, #8]
  354494:	6ae6      	ldr	r6, [r4, #44]
  354496:	64e3      	str	r3, [r4, #76]
  354498:	6869      	ldr	r1, [r5, #4]
  35449a:	1c30      	adds	r0, r6, #0
  35449c:	f72a ee76 	blx	27f18c <_stack+0x1ff18c>
  3544a0:	68a9      	ldr	r1, [r5, #8]
  3544a2:	1c07      	adds	r7, r0, #0
  3544a4:	1c30      	adds	r0, r6, #0
  3544a6:	f72a ee72 	blx	27f18c <_stack+0x1ff18c>
  3544aa:	9924      	ldr	r1, [sp, #144]
  3544ac:	1c05      	adds	r5, r0, #0
  3544ae:	1c30      	adds	r0, r6, #0
  3544b0:	f72a ee6c 	blx	27f18c <_stack+0x1ff18c>
  3544b4:	6866      	ldr	r6, [r4, #4]
  3544b6:	23ee      	movs	r3, #238
  3544b8:	6467      	str	r7, [r4, #68]
  3544ba:	64a5      	str	r5, [r4, #72]
  3544bc:	009b      	lsls	r3, r3, #2
  3544be:	6420      	str	r0, [r4, #64]
  3544c0:	58f0      	ldr	r0, [r6, r3]
  3544c2:	f72a ec66 	blx	27ed90 <_stack+0x1fed90>
  3544c6:	64a0      	str	r0, [r4, #72]
  3544c8:	6833      	ldr	r3, [r6, #0]
  3544ca:	ad09      	add	r5, sp, #36
  3544cc:	1c28      	adds	r0, r5, #0
  3544ce:	6ddb      	ldr	r3, [r3, #92]
  3544d0:	1c31      	adds	r1, r6, #0
  3544d2:	4798      	blx	r3
  3544d4:	6c61      	ldr	r1, [r4, #68]
  3544d6:	6868      	ldr	r0, [r5, #4]
  3544d8:	f72a ed80 	blx	27efdc <_stack+0x1fefdc>
  3544dc:	6ca1      	ldr	r1, [r4, #72]
  3544de:	1c06      	adds	r6, r0, #0
  3544e0:	68a8      	ldr	r0, [r5, #8]
  3544e2:	f72a ed7c 	blx	27efdc <_stack+0x1fefdc>
  3544e6:	6c21      	ldr	r1, [r4, #64]
  3544e8:	1c07      	adds	r7, r0, #0
  3544ea:	9809      	ldr	r0, [sp, #36]
  3544ec:	f72a ed76 	blx	27efdc <_stack+0x1fefdc>
  3544f0:	ad06      	add	r5, sp, #24
  3544f2:	9006      	str	r0, [sp, #24]
  3544f4:	1c29      	adds	r1, r5, #0
  3544f6:	1c20      	adds	r0, r4, #0
  3544f8:	606e      	str	r6, [r5, #4]
  3544fa:	60af      	str	r7, [r5, #8]
  3544fc:	f7fb fd3c 	bl	34ff78 <_ZN6Camera11setPositionERKN6glitch4core8vector3dIfEE>
  354500:	6ce0      	ldr	r0, [r4, #76]
  354502:	9905      	ldr	r1, [sp, #20]
  354504:	f72a ed6a 	blx	27efdc <_stack+0x1fefdc>
  354508:	6120      	str	r0, [r4, #16]
  35450a:	b037      	add	sp, #220
  35450c:	bc3c      	pop	{r2, r3, r4, r5}
  35450e:	4690      	mov	r8, r2
  354510:	4699      	mov	r9, r3
  354512:	46a2      	mov	sl, r4
  354514:	46ab      	mov	fp, r5
  354516:	bdf0      	pop	{r4, r5, r6, r7, pc}
  354518:	62e7      	str	r7, [r4, #44]
  35451a:	e75a      	b.n	3543d2 <_ZN13VehicleCamera6updateEf+0x1b2>
  35451c:	21fe      	movs	r1, #254
  35451e:	4640      	mov	r0, r8
  354520:	0589      	lsls	r1, r1, #22
  354522:	f72a eb5e 	blx	27ebe0 <_stack+0x1febe0>
  354526:	2800      	cmp	r0, #0
  354528:	d100      	bne.n	35452c <_ZN13VehicleCamera6updateEf+0x30c>
  35452a:	e73f      	b.n	3543ac <_ZN13VehicleCamera6updateEf+0x18c>
  35452c:	6866      	ldr	r6, [r4, #4]
  35452e:	23ec      	movs	r3, #236
  354530:	009b      	lsls	r3, r3, #2
  354532:	58f0      	ldr	r0, [r6, r3]
  354534:	f72a ec2c 	blx	27ed90 <_stack+0x1fed90>
  354538:	4933      	ldr	r1, [pc, #204]	(354608 <_ZN13VehicleCamera6updateEf+0x3e8>)
  35453a:	1c07      	adds	r7, r0, #0
  35453c:	4650      	mov	r0, sl
  35453e:	e71d      	b.n	35437c <_ZN13VehicleCamera6updateEf+0x15c>
  354540:	21bf      	movs	r1, #191
  354542:	4640      	mov	r0, r8
  354544:	0609      	lsls	r1, r1, #24
  354546:	f72a eb4c 	blx	27ebe0 <_stack+0x1febe0>
  35454a:	2800      	cmp	r0, #0
  35454c:	d100      	bne.n	354550 <_ZN13VehicleCamera6updateEf+0x330>
  35454e:	e755      	b.n	3543fc <_ZN13VehicleCamera6updateEf+0x1dc>
  354550:	21ff      	movs	r1, #255
  354552:	0589      	lsls	r1, r1, #22
  354554:	4648      	mov	r0, r9
  354556:	f72a ee1a 	blx	27f18c <_stack+0x1ff18c>
  35455a:	9903      	ldr	r1, [sp, #12]
  35455c:	f72a ee16 	blx	27f18c <_stack+0x1ff18c>
  354560:	2100      	movs	r1, #0
  354562:	1c06      	adds	r6, r0, #0
  354564:	4658      	mov	r0, fp
  354566:	f72a e968 	blx	27e838 <_stack+0x1fe838>
  35456a:	2800      	cmp	r0, #0
  35456c:	d115      	bne.n	35459a <_ZN13VehicleCamera6updateEf+0x37a>
  35456e:	4924      	ldr	r1, [pc, #144]	(354600 <_ZN13VehicleCamera6updateEf+0x3e0>)
  354570:	1c30      	adds	r0, r6, #0
  354572:	f72a ee0c 	blx	27f18c <_stack+0x1ff18c>
  354576:	2380      	movs	r3, #128
  354578:	061b      	lsls	r3, r3, #24
  35457a:	18c0      	adds	r0, r0, r3
  35457c:	f72a ebae 	blx	27ecdc <_stack+0x1fecdc>
  354580:	1c02      	adds	r2, r0, #0
  354582:	2000      	movs	r0, #0
  354584:	1c0b      	adds	r3, r1, #0
  354586:	901b      	str	r0, [sp, #108]
  354588:	a91b      	add	r1, sp, #108
  35458a:	6048      	str	r0, [r1, #4]
  35458c:	6088      	str	r0, [r1, #8]
  35458e:	1c28      	adds	r0, r5, #0
  354590:	9100      	str	r1, [sp, #0]
  354592:	f7d1 fa21 	bl	3259d8 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_>
  354596:	6866      	ldr	r6, [r4, #4]
  354598:	e730      	b.n	3543fc <_ZN13VehicleCamera6updateEf+0x1dc>
  35459a:	21fe      	movs	r1, #254
  35459c:	0589      	lsls	r1, r1, #22
  35459e:	e7e7      	b.n	354570 <_ZN13VehicleCamera6updateEf+0x350>
  3545a0:	21fc      	movs	r1, #252
  3545a2:	4640      	mov	r0, r8
  3545a4:	0589      	lsls	r1, r1, #22
  3545a6:	f72a e948 	blx	27e838 <_stack+0x1fe838>
  3545aa:	2800      	cmp	r0, #0
  3545ac:	d100      	bne.n	3545b0 <_ZN13VehicleCamera6updateEf+0x390>
  3545ae:	e725      	b.n	3543fc <_ZN13VehicleCamera6updateEf+0x1dc>
  3545b0:	21ff      	movs	r1, #255
  3545b2:	0589      	lsls	r1, r1, #22
  3545b4:	4648      	mov	r0, r9
  3545b6:	f72a edea 	blx	27f18c <_stack+0x1ff18c>
  3545ba:	9903      	ldr	r1, [sp, #12]
  3545bc:	f72a ede6 	blx	27f18c <_stack+0x1ff18c>
  3545c0:	2100      	movs	r1, #0
  3545c2:	1c06      	adds	r6, r0, #0
  3545c4:	4658      	mov	r0, fp
  3545c6:	f72a e938 	blx	27e838 <_stack+0x1fe838>
  3545ca:	2800      	cmp	r0, #0
  3545cc:	d10b      	bne.n	3545e6 <_ZN13VehicleCamera6updateEf+0x3c6>
  3545ce:	490c      	ldr	r1, [pc, #48]	(354600 <_ZN13VehicleCamera6updateEf+0x3e0>)
  3545d0:	1c30      	adds	r0, r6, #0
  3545d2:	f72a eddc 	blx	27f18c <_stack+0x1ff18c>
  3545d6:	f72a eb82 	blx	27ecdc <_stack+0x1fecdc>
  3545da:	1c02      	adds	r2, r0, #0
  3545dc:	2000      	movs	r0, #0
  3545de:	1c0b      	adds	r3, r1, #0
  3545e0:	9018      	str	r0, [sp, #96]
  3545e2:	a918      	add	r1, sp, #96
  3545e4:	e7d1      	b.n	35458a <_ZN13VehicleCamera6updateEf+0x36a>
  3545e6:	21fe      	movs	r1, #254
  3545e8:	0589      	lsls	r1, r1, #22
  3545ea:	e7f1      	b.n	3545d0 <_ZN13VehicleCamera6updateEf+0x3b0>
  3545ec:	46c0      	nop			(mov r8, r8)
  3545ee:	46c0      	nop			(mov r8, r8)
  3545f0:	cccccccd 	.word	0xcccccccd
  3545f4:	bfeccccc 	.word	0xbfeccccc
  3545f8:	cccccccd 	.word	0xcccccccd
  3545fc:	3feccccc 	.word	0x3feccccc
  354600:	bf800000 	.word	0xbf800000
  354604:	447a0000 	.word	0x447a0000
  354608:	c47a0000 	.word	0xc47a0000
