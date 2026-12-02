/* _ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b
 * Grenade::launch(glitch::core::vector3d<float>, glitch::core::vector3d<float>, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50892
 * Address: 0x002c4165  Size: 0x348
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50892
 * Status: analysis listing
 */

002c4164 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b>:
  2c4164:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c4166:	465f      	mov	r7, fp
  2c4168:	4656      	mov	r6, sl
  2c416a:	464d      	mov	r5, r9
  2c416c:	4644      	mov	r4, r8
  2c416e:	b4f0      	push	{r4, r5, r6, r7}
  2c4170:	b0c3      	sub	sp, #268
  2c4172:	9307      	str	r3, [sp, #28]
  2c4174:	680b      	ldr	r3, [r1, #0]
  2c4176:	4cc3      	ldr	r4, [pc, #780]	(2c4484 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x320>)
  2c4178:	1c0f      	adds	r7, r1, #0
  2c417a:	6643      	str	r3, [r0, #100]
  2c417c:	684b      	ldr	r3, [r1, #4]
  2c417e:	46a2      	mov	sl, r4
  2c4180:	1c04      	adds	r4, r0, #0
  2c4182:	6683      	str	r3, [r0, #104]
  2c4184:	688b      	ldr	r3, [r1, #8]
  2c4186:	4691      	mov	r9, r2
  2c4188:	2200      	movs	r2, #0
  2c418a:	66c3      	str	r3, [r0, #108]
  2c418c:	6b63      	ldr	r3, [r4, #52]
  2c418e:	6980      	ldr	r0, [r0, #24]
  2c4190:	2500      	movs	r5, #0
  2c4192:	6999      	ldr	r1, [r3, #24]
  2c4194:	2300      	movs	r3, #0
  2c4196:	f7e9 f993 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  2c419a:	4648      	mov	r0, r9
  2c419c:	6842      	ldr	r2, [r0, #4]
  2c419e:	2380      	movs	r3, #128
  2c41a0:	6801      	ldr	r1, [r0, #0]
  2c41a2:	50e2      	str	r2, [r4, r3]
  2c41a4:	6883      	ldr	r3, [r0, #8]
  2c41a6:	2084      	movs	r0, #132
  2c41a8:	6762      	str	r2, [r4, #116]
  2c41aa:	5023      	str	r3, [r4, r0]
  2c41ac:	6920      	ldr	r0, [r4, #16]
  2c41ae:	67a3      	str	r3, [r4, #120]
  2c41b0:	2201      	movs	r2, #1
  2c41b2:	2361      	movs	r3, #97
  2c41b4:	67e1      	str	r1, [r4, #124]
  2c41b6:	6721      	str	r1, [r4, #112]
  2c41b8:	54e2      	strb	r2, [r4, r3]
  2c41ba:	6525      	str	r5, [r4, #80]
  2c41bc:	6565      	str	r5, [r4, #84]
  2c41be:	6803      	ldr	r3, [r0, #0]
  2c41c0:	ae08      	add	r6, sp, #32
  2c41c2:	44fa      	add	sl, pc
  2c41c4:	6b9b      	ldr	r3, [r3, #56]
  2c41c6:	4798      	blx	r3
  2c41c8:	2340      	movs	r3, #64
  2c41ca:	54f5      	strb	r5, [r6, r3]
  2c41cc:	2241      	movs	r2, #65
  2c41ce:	1c01      	adds	r1, r0, #0
  2c41d0:	1c30      	adds	r0, r6, #0
  2c41d2:	f7ba ed6c 	blx	27ecac <_stack+0x1fecac>
  2c41d6:	f7be f917 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c41da:	4bab      	ldr	r3, [pc, #684]	(2c4488 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x324>)
  2c41dc:	6921      	ldr	r1, [r4, #16]
  2c41de:	58c3      	ldr	r3, [r0, r3]
  2c41e0:	69db      	ldr	r3, [r3, #28]
  2c41e2:	6858      	ldr	r0, [r3, #4]
  2c41e4:	6803      	ldr	r3, [r0, #0]
  2c41e6:	6ddb      	ldr	r3, [r3, #92]
  2c41e8:	4798      	blx	r3
  2c41ea:	6920      	ldr	r0, [r4, #16]
  2c41ec:	1c31      	adds	r1, r6, #0
  2c41ee:	6803      	ldr	r3, [r0, #0]
  2c41f0:	6c5b      	ldr	r3, [r3, #68]
  2c41f2:	4798      	blx	r3
  2c41f4:	6839      	ldr	r1, [r7, #0]
  2c41f6:	68ba      	ldr	r2, [r7, #8]
  2c41f8:	687d      	ldr	r5, [r7, #4]
  2c41fa:	1c08      	adds	r0, r1, #0
  2c41fc:	4690      	mov	r8, r2
  2c41fe:	f7ba efc6 	blx	27f18c <_stack+0x1ff18c>
  2c4202:	1c29      	adds	r1, r5, #0
  2c4204:	1c06      	adds	r6, r0, #0
  2c4206:	1c28      	adds	r0, r5, #0
  2c4208:	f7ba efc0 	blx	27f18c <_stack+0x1ff18c>
  2c420c:	1c01      	adds	r1, r0, #0
  2c420e:	1c30      	adds	r0, r6, #0
  2c4210:	f7ba eee4 	blx	27efdc <_stack+0x1fefdc>
  2c4214:	4641      	mov	r1, r8
  2c4216:	1c05      	adds	r5, r0, #0
  2c4218:	4640      	mov	r0, r8
  2c421a:	f7ba efb8 	blx	27f18c <_stack+0x1ff18c>
  2c421e:	1c01      	adds	r1, r0, #0
  2c4220:	1c28      	adds	r0, r5, #0
  2c4222:	2500      	movs	r5, #0
  2c4224:	f7ba eeda 	blx	27efdc <_stack+0x1fefdc>
  2c4228:	1c29      	adds	r1, r5, #0
  2c422a:	f7ba e9aa 	blx	27e580 <_stack+0x1fe580>
  2c422e:	2800      	cmp	r0, #0
  2c4230:	d000      	beq.n	2c4234 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0xd0>
  2c4232:	e10d      	b.n	2c4450 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x2ec>
  2c4234:	23fe      	movs	r3, #254
  2c4236:	ae2f      	add	r6, sp, #188
  2c4238:	059b      	lsls	r3, r3, #22
  2c423a:	aa3c      	add	r2, sp, #240
  2c423c:	60f3      	str	r3, [r6, #12]
  2c423e:	6075      	str	r5, [r6, #4]
  2c4240:	60b5      	str	r5, [r6, #8]
  2c4242:	952f      	str	r5, [sp, #188]
  2c4244:	1c39      	adds	r1, r7, #0
  2c4246:	6055      	str	r5, [r2, #4]
  2c4248:	6095      	str	r5, [r2, #8]
  2c424a:	1c30      	adds	r0, r6, #0
  2c424c:	933c      	str	r3, [sp, #240]
  2c424e:	f7e4 fb93 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  2c4252:	6920      	ldr	r0, [r4, #16]
  2c4254:	239c      	movs	r3, #156
  2c4256:	1c31      	adds	r1, r6, #0
  2c4258:	6802      	ldr	r2, [r0, #0]
  2c425a:	58d3      	ldr	r3, [r2, r3]
  2c425c:	4798      	blx	r3
  2c425e:	6920      	ldr	r0, [r4, #16]
  2c4260:	23b8      	movs	r3, #184
  2c4262:	2100      	movs	r1, #0
  2c4264:	6802      	ldr	r2, [r0, #0]
  2c4266:	ae24      	add	r6, sp, #144
  2c4268:	2500      	movs	r5, #0
  2c426a:	58d3      	ldr	r3, [r2, r3]
  2c426c:	4798      	blx	r3
  2c426e:	6920      	ldr	r0, [r4, #16]
  2c4270:	2101      	movs	r1, #1
  2c4272:	6803      	ldr	r3, [r0, #0]
  2c4274:	6c9b      	ldr	r3, [r3, #72]
  2c4276:	4798      	blx	r3
  2c4278:	6075      	str	r5, [r6, #4]
  2c427a:	60b5      	str	r5, [r6, #8]
  2c427c:	60f5      	str	r5, [r6, #12]
  2c427e:	9524      	str	r5, [sp, #144]
  2c4280:	2329      	movs	r3, #41
  2c4282:	2500      	movs	r5, #0
  2c4284:	54f5      	strb	r5, [r6, r3]
  2c4286:	232a      	movs	r3, #42
  2c4288:	2201      	movs	r2, #1
  2c428a:	54f5      	strb	r5, [r6, r3]
  2c428c:	2128      	movs	r1, #40
  2c428e:	232b      	movs	r3, #43
  2c4290:	5472      	strb	r2, [r6, r1]
  2c4292:	6135      	str	r5, [r6, #16]
  2c4294:	6175      	str	r5, [r6, #20]
  2c4296:	61b5      	str	r5, [r6, #24]
  2c4298:	61f5      	str	r5, [r6, #28]
  2c429a:	6235      	str	r5, [r6, #32]
  2c429c:	6275      	str	r5, [r6, #36]
  2c429e:	54f5      	strb	r5, [r6, r3]
  2c42a0:	6823      	ldr	r3, [r4, #0]
  2c42a2:	a839      	add	r0, sp, #228
  2c42a4:	1c21      	adds	r1, r4, #0
  2c42a6:	6ddb      	ldr	r3, [r3, #92]
  2c42a8:	4798      	blx	r3
  2c42aa:	9839      	ldr	r0, [sp, #228]
  2c42ac:	4977      	ldr	r1, [pc, #476]	(2c448c <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x328>)
  2c42ae:	f7ba ef02 	blx	27f0b4 <_stack+0x1ff0b4>
  2c42b2:	9006      	str	r0, [sp, #24]
  2c42b4:	6823      	ldr	r3, [r4, #0]
  2c42b6:	a936      	add	r1, sp, #216
  2c42b8:	468b      	mov	fp, r1
  2c42ba:	6ddb      	ldr	r3, [r3, #92]
  2c42bc:	1c08      	adds	r0, r1, #0
  2c42be:	1c21      	adds	r1, r4, #0
  2c42c0:	4798      	blx	r3
  2c42c2:	465a      	mov	r2, fp
  2c42c4:	6850      	ldr	r0, [r2, #4]
  2c42c6:	4971      	ldr	r1, [pc, #452]	(2c448c <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x328>)
  2c42c8:	f7ba eef4 	blx	27f0b4 <_stack+0x1ff0b4>
  2c42cc:	9b06      	ldr	r3, [sp, #24]
  2c42ce:	4652      	mov	r2, sl
  2c42d0:	61b0      	str	r0, [r6, #24]
  2c42d2:	6173      	str	r3, [r6, #20]
  2c42d4:	4b6e      	ldr	r3, [pc, #440]	(2c4490 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x32c>)
  2c42d6:	2101      	movs	r1, #1
  2c42d8:	2028      	movs	r0, #40
  2c42da:	58d3      	ldr	r3, [r2, r3]
  2c42dc:	5431      	strb	r1, [r6, r0]
  2c42de:	1c31      	adds	r1, r6, #0
  2c42e0:	6818      	ldr	r0, [r3, #0]
  2c42e2:	f2a8 fca3 	bl	56cc2c <_ZN7b2World10CreateBodyEPK9b2BodyDef>
  2c42e6:	4b6b      	ldr	r3, [pc, #428]	(2c4494 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x330>)
  2c42e8:	9006      	str	r0, [sp, #24]
  2c42ea:	62e0      	str	r0, [r4, #44]
  2c42ec:	2001      	movs	r0, #1
  2c42ee:	4241      	negs	r1, r0
  2c42f0:	4650      	mov	r0, sl
  2c42f2:	58c3      	ldr	r3, [r0, r3]
  2c42f4:	ae19      	add	r6, sp, #100
  2c42f6:	83b1      	strh	r1, [r6, #28]
  2c42f8:	3308      	adds	r3, #8
  2c42fa:	9319      	str	r3, [sp, #100]
  2c42fc:	60b5      	str	r5, [r6, #8]
  2c42fe:	83f5      	strh	r5, [r6, #30]
  2c4300:	7635      	strb	r5, [r6, #24]
  2c4302:	6075      	str	r5, [r6, #4]
  2c4304:	6235      	str	r5, [r6, #32]
  2c4306:	6275      	str	r5, [r6, #36]
  2c4308:	6c60      	ldr	r0, [r4, #68]
  2c430a:	468b      	mov	fp, r1
  2c430c:	f7ba ed40 	blx	27ed90 <_stack+0x1fed90>
  2c4310:	495e      	ldr	r1, [pc, #376]	(2c448c <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x328>)
  2c4312:	f7ba eed0 	blx	27f0b4 <_stack+0x1ff0b4>
  2c4316:	23fe      	movs	r3, #254
  2c4318:	059b      	lsls	r3, r3, #22
  2c431a:	6173      	str	r3, [r6, #20]
  2c431c:	4b5e      	ldr	r3, [pc, #376]	(2c4498 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x334>)
  2c431e:	62b0      	str	r0, [r6, #40]
  2c4320:	1c31      	adds	r1, r6, #0
  2c4322:	60f3      	str	r3, [r6, #12]
  2c4324:	4b5d      	ldr	r3, [pc, #372]	(2c449c <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x338>)
  2c4326:	9806      	ldr	r0, [sp, #24]
  2c4328:	6133      	str	r3, [r6, #16]
  2c432a:	2302      	movs	r3, #2
  2c432c:	8373      	strh	r3, [r6, #26]
  2c432e:	69a3      	ldr	r3, [r4, #24]
  2c4330:	681b      	ldr	r3, [r3, #0]
  2c4332:	3301      	adds	r3, #1
  2c4334:	83f3      	strh	r3, [r6, #30]
  2c4336:	f2a3 fb77 	bl	567a28 <_ZN6b2Body11CreateShapeEP10b2ShapeDef>
  2c433a:	6ae2      	ldr	r2, [r4, #44]
  2c433c:	4958      	ldr	r1, [pc, #352]	(2c44a0 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x33c>)
  2c433e:	2300      	movs	r3, #0
  2c4340:	9206      	str	r2, [sp, #24]
  2c4342:	4451      	add	r1, sl
  2c4344:	22ce      	movs	r2, #206
  2c4346:	2024      	movs	r0, #36
  2c4348:	f7bd f8ea 	bl	281520 <_Z11CustomAllocjPKcii>
  2c434c:	1c06      	adds	r6, r0, #0
  2c434e:	4658      	mov	r0, fp
  2c4350:	1c2a      	adds	r2, r5, #0
  2c4352:	9003      	str	r0, [sp, #12]
  2c4354:	1c21      	adds	r1, r4, #0
  2c4356:	1c30      	adds	r0, r6, #0
  2c4358:	1c2b      	adds	r3, r5, #0
  2c435a:	9500      	str	r5, [sp, #0]
  2c435c:	9501      	str	r5, [sp, #4]
  2c435e:	9502      	str	r5, [sp, #8]
  2c4360:	9504      	str	r5, [sp, #16]
  2c4362:	9505      	str	r5, [sp, #20]
  2c4364:	f7ca fa2a 	bl	28e7bc <_ZN13Box2DUserInfoC1EP11LevelObjectffffbPvff>
  2c4368:	9906      	ldr	r1, [sp, #24]
  2c436a:	2390      	movs	r3, #144
  2c436c:	50ce      	str	r6, [r1, r3]
  2c436e:	6ae0      	ldr	r0, [r4, #44]
  2c4370:	f2a3 f98e 	bl	567690 <_ZN6b2Body17SetMassFromShapesEv>
  2c4374:	4b4b      	ldr	r3, [pc, #300]	(2c44a4 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x340>)
  2c4376:	4652      	mov	r2, sl
  2c4378:	1c21      	adds	r1, r4, #0
  2c437a:	58d3      	ldr	r3, [r2, r3]
  2c437c:	2200      	movs	r2, #0
  2c437e:	6818      	ldr	r0, [r3, #0]
  2c4380:	f7d9 fb86 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  2c4384:	6ae3      	ldr	r3, [r4, #44]
  2c4386:	6c20      	ldr	r0, [r4, #64]
  2c4388:	4698      	mov	r8, r3
  2c438a:	f7ba ed02 	blx	27ed90 <_stack+0x1fed90>
  2c438e:	6839      	ldr	r1, [r7, #0]
  2c4390:	1c06      	adds	r6, r0, #0
  2c4392:	f7ba eefc 	blx	27f18c <_stack+0x1ff18c>
  2c4396:	6879      	ldr	r1, [r7, #4]
  2c4398:	4682      	mov	sl, r0
  2c439a:	1c30      	adds	r0, r6, #0
  2c439c:	f7ba eef6 	blx	27f18c <_stack+0x1ff18c>
  2c43a0:	4641      	mov	r1, r8
  2c43a2:	4652      	mov	r2, sl
  2c43a4:	6448      	str	r0, [r1, #68]
  2c43a6:	640a      	str	r2, [r1, #64]
  2c43a8:	6ae3      	ldr	r3, [r4, #44]
  2c43aa:	2108      	movs	r1, #8
  2c43ac:	881a      	ldrh	r2, [r3, #0]
  2c43ae:	438a      	bics	r2, r1
  2c43b0:	801a      	strh	r2, [r3, #0]
  2c43b2:	228c      	movs	r2, #140
  2c43b4:	509d      	str	r5, [r3, r2]
  2c43b6:	69a0      	ldr	r0, [r4, #24]
  2c43b8:	2100      	movs	r1, #0
  2c43ba:	2200      	movs	r2, #0
  2c43bc:	f7df fa40 	bl	2a3840 <_ZN16PhysicAttributes13SetIsOnGroundEib>
  2c43c0:	9b07      	ldr	r3, [sp, #28]
  2c43c2:	2b00      	cmp	r3, #0
  2c43c4:	d158      	bne.n	2c4478 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x314>
  2c43c6:	6b20      	ldr	r0, [r4, #48]
  2c43c8:	f001 f8b6 	bl	2c5538 <_ZNK6Weapon8getRangeEv>
  2c43cc:	f7ba ece0 	blx	27ed90 <_stack+0x1fed90>
  2c43d0:	6da5      	ldr	r5, [r4, #88]
  2c43d2:	1c06      	adds	r6, r0, #0
  2c43d4:	1c28      	adds	r0, r5, #0
  2c43d6:	f7ba ea24 	blx	27e820 <_stack+0x1fe820>
  2c43da:	1c31      	adds	r1, r6, #0
  2c43dc:	f7ba ea2c 	blx	27e838 <_stack+0x1fe838>
  2c43e0:	2800      	cmp	r0, #0
  2c43e2:	d004      	beq.n	2c43ee <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x28a>
  2c43e4:	1c30      	adds	r0, r6, #0
  2c43e6:	f0b2 ed22 	blx	376e2c <__aeabi_f2uiz>
  2c43ea:	1c05      	adds	r5, r0, #0
  2c43ec:	65a0      	str	r0, [r4, #88]
  2c43ee:	1c28      	adds	r0, r5, #0
  2c43f0:	f7ba ea16 	blx	27e820 <_stack+0x1fe820>
  2c43f4:	23a0      	movs	r3, #160
  2c43f6:	50e0      	str	r0, [r4, r3]
  2c43f8:	1c05      	adds	r5, r0, #0
  2c43fa:	6c20      	ldr	r0, [r4, #64]
  2c43fc:	0040      	lsls	r0, r0, #1
  2c43fe:	f7ba ecc8 	blx	27ed90 <_stack+0x1fed90>
  2c4402:	1c01      	adds	r1, r0, #0
  2c4404:	1c28      	adds	r0, r5, #0
  2c4406:	f7ba ee56 	blx	27f0b4 <_stack+0x1ff0b4>
  2c440a:	4927      	ldr	r1, [pc, #156]	(2c44a8 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x344>)
  2c440c:	f7ba eebe 	blx	27f18c <_stack+0x1ff18c>
  2c4410:	23ac      	movs	r3, #172
  2c4412:	50e0      	str	r0, [r4, r3]
  2c4414:	23bc      	movs	r3, #188
  2c4416:	58e1      	ldr	r1, [r4, r3]
  2c4418:	f7ba ee4c 	blx	27f0b4 <_stack+0x1ff0b4>
  2c441c:	23b4      	movs	r3, #180
  2c441e:	50e0      	str	r0, [r4, r3]
  2c4420:	4648      	mov	r0, r9
  2c4422:	6882      	ldr	r2, [r0, #8]
  2c4424:	23b8      	movs	r3, #184
  2c4426:	6920      	ldr	r0, [r4, #16]
  2c4428:	50e2      	str	r2, [r4, r3]
  2c442a:	2300      	movs	r3, #0
  2c442c:	66e3      	str	r3, [r4, #108]
  2c442e:	6802      	ldr	r2, [r0, #0]
  2c4430:	2394      	movs	r3, #148
  2c4432:	a933      	add	r1, sp, #204
  2c4434:	58d3      	ldr	r3, [r2, r3]
  2c4436:	2280      	movs	r2, #128
  2c4438:	05d2      	lsls	r2, r2, #23
  2c443a:	9233      	str	r2, [sp, #204]
  2c443c:	604a      	str	r2, [r1, #4]
  2c443e:	608a      	str	r2, [r1, #8]
  2c4440:	4798      	blx	r3
  2c4442:	b043      	add	sp, #268
  2c4444:	bc3c      	pop	{r2, r3, r4, r5}
  2c4446:	4690      	mov	r8, r2
  2c4448:	4699      	mov	r9, r3
  2c444a:	46a2      	mov	sl, r4
  2c444c:	46ab      	mov	fp, r5
  2c444e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c4450:	6823      	ldr	r3, [r4, #0]
  2c4452:	ad3f      	add	r5, sp, #252
  2c4454:	1c28      	adds	r0, r5, #0
  2c4456:	6e5b      	ldr	r3, [r3, #100]
  2c4458:	1c21      	adds	r1, r4, #0
  2c445a:	4798      	blx	r3
  2c445c:	686a      	ldr	r2, [r5, #4]
  2c445e:	2380      	movs	r3, #128
  2c4460:	061b      	lsls	r3, r3, #24
  2c4462:	18d2      	adds	r2, r2, r3
  2c4464:	993f      	ldr	r1, [sp, #252]
  2c4466:	68ab      	ldr	r3, [r5, #8]
  2c4468:	2080      	movs	r0, #128
  2c446a:	0600      	lsls	r0, r0, #24
  2c446c:	181b      	adds	r3, r3, r0
  2c446e:	1809      	adds	r1, r1, r0
  2c4470:	6039      	str	r1, [r7, #0]
  2c4472:	607a      	str	r2, [r7, #4]
  2c4474:	60bb      	str	r3, [r7, #8]
  2c4476:	e6f2      	b.n	2c425e <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0xfa>
  2c4478:	1c20      	adds	r0, r4, #0
  2c447a:	2101      	movs	r1, #1
  2c447c:	f7ff fbec 	bl	2c3c58 <_ZN7Grenade7explodeEb>
  2c4480:	e7a1      	b.n	2c43c6 <_ZN7Grenade6launchEN6glitch4core8vector3dIfEES3_b+0x262>
  2c4482:	46c0      	nop			(mov r8, r8)
  2c4484:	003af9c2 	.word	0x003af9c2
  2c4488:	000179bc 	.word	0x000179bc
  2c448c:	42c80000 	.word	0x42c80000
  2c4490:	000012ac 	.word	0x000012ac
  2c4494:	00002cec 	.word	0x00002cec
  2c4498:	3e99999a 	.word	0x3e99999a
  2c449c:	3f0a3d71 	.word	0x3f0a3d71
  2c44a0:	fff46804 	.word	0xfff46804
  2c44a4:	000021ac 	.word	0x000021ac
  2c44a8:	41200000 	.word	0x41200000
