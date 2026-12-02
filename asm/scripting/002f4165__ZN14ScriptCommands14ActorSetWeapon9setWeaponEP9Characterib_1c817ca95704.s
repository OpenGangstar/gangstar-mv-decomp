/* _ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib
 * ScriptCommands::ActorSetWeapon::setWeapon(Character*, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64245
 * Address: 0x002f4165  Size: 0x144
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64245
 * Status: analysis listing
 */

002f4164 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib>:
  2f4164:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2f4166:	465f      	mov	r7, fp
  2f4168:	4656      	mov	r6, sl
  2f416a:	464d      	mov	r5, r9
  2f416c:	4644      	mov	r4, r8
  2f416e:	b4f0      	push	{r4, r5, r6, r7}
  2f4170:	4f4a      	ldr	r7, [pc, #296]	(2f429c <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0x138>)
  2f4172:	1c06      	adds	r6, r0, #0
  2f4174:	1c08      	adds	r0, r1, #0
  2f4176:	447f      	add	r7, pc
  2f4178:	1c0d      	adds	r5, r1, #0
  2f417a:	4690      	mov	r8, r2
  2f417c:	4699      	mov	r9, r3
  2f417e:	f018 fd9f 	bl	30ccc0 <_ZNK9Character17getPreviousWeaponEv>
  2f4182:	3001      	adds	r0, #1
  2f4184:	d068      	beq.n	2f4258 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0xf4>
  2f4186:	1c28      	adds	r0, r5, #0
  2f4188:	f018 f962 	bl	30c450 <_ZNK9Character8isPlayerEv>
  2f418c:	2800      	cmp	r0, #0
  2f418e:	d058      	beq.n	2f4242 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0xde>
  2f4190:	1f2c      	subs	r4, r5, #4
  2f4192:	1e6b      	subs	r3, r5, #1
  2f4194:	419d      	sbcs	r5, r3
  2f4196:	4b42      	ldr	r3, [pc, #264]	(2f42a0 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0x13c>)
  2f4198:	426d      	negs	r5, r5
  2f419a:	402c      	ands	r4, r5
  2f419c:	58fb      	ldr	r3, [r7, r3]
  2f419e:	2590      	movs	r5, #144
  2f41a0:	1c20      	adds	r0, r4, #0
  2f41a2:	681b      	ldr	r3, [r3, #0]
  2f41a4:	469a      	mov	sl, r3
  2f41a6:	6823      	ldr	r3, [r4, #0]
  2f41a8:	595b      	ldr	r3, [r3, r5]
  2f41aa:	4798      	blx	r3
  2f41ac:	4641      	mov	r1, r8
  2f41ae:	1c02      	adds	r2, r0, #0
  2f41b0:	464b      	mov	r3, r9
  2f41b2:	4650      	mov	r0, sl
  2f41b4:	f7d3 fec8 	bl	2c7f48 <_ZN13WeaponManager12unlockWeaponEiR11WeaponInfosb>
  2f41b8:	6823      	ldr	r3, [r4, #0]
  2f41ba:	1c20      	adds	r0, r4, #0
  2f41bc:	4641      	mov	r1, r8
  2f41be:	6f5b      	ldr	r3, [r3, #116]
  2f41c0:	4798      	blx	r3
  2f41c2:	6933      	ldr	r3, [r6, #16]
  2f41c4:	2b00      	cmp	r3, #0
  2f41c6:	dd36      	ble.n	2f4236 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0xd2>
  2f41c8:	6823      	ldr	r3, [r4, #0]
  2f41ca:	1c20      	adds	r0, r4, #0
  2f41cc:	595b      	ldr	r3, [r3, r5]
  2f41ce:	4798      	blx	r3
  2f41d0:	4641      	mov	r1, r8
  2f41d2:	1c02      	adds	r2, r0, #0
  2f41d4:	4650      	mov	r0, sl
  2f41d6:	f7d3 fbc3 	bl	2c7960 <_ZN13WeaponManager15getWeaponInListEiR11WeaponInfos>
  2f41da:	4680      	mov	r8, r0
  2f41dc:	f7d1 f9a4 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2f41e0:	6823      	ldr	r3, [r4, #0]
  2f41e2:	4681      	mov	r9, r0
  2f41e4:	1c20      	adds	r0, r4, #0
  2f41e6:	595b      	ldr	r3, [r3, r5]
  2f41e8:	4798      	blx	r3
  2f41ea:	4649      	mov	r1, r9
  2f41ec:	1c02      	adds	r2, r0, #0
  2f41ee:	4650      	mov	r0, sl
  2f41f0:	f7d3 fb90 	bl	2c7914 <_ZN13WeaponManager7getAmmoEiR11WeaponInfos>
  2f41f4:	6823      	ldr	r3, [r4, #0]
  2f41f6:	4683      	mov	fp, r0
  2f41f8:	1c20      	adds	r0, r4, #0
  2f41fa:	6c9b      	ldr	r3, [r3, #72]
  2f41fc:	4798      	blx	r3
  2f41fe:	f7d1 f995 	bl	2c552c <_ZNK6Weapon11getClipSizeEv>
  2f4202:	4681      	mov	r9, r0
  2f4204:	4649      	mov	r1, r9
  2f4206:	4658      	mov	r0, fp
  2f4208:	f78a eaf8 	blx	27e7fc <_stack+0x1fe7fc>
  2f420c:	6933      	ldr	r3, [r6, #16]
  2f420e:	3802      	subs	r0, #2
  2f4210:	4298      	cmp	r0, r3
  2f4212:	db2e      	blt.n	2f4272 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0x10e>
  2f4214:	4640      	mov	r0, r8
  2f4216:	f7d1 f987 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2f421a:	6823      	ldr	r3, [r4, #0]
  2f421c:	1c06      	adds	r6, r0, #0
  2f421e:	1c20      	adds	r0, r4, #0
  2f4220:	595b      	ldr	r3, [r3, r5]
  2f4222:	4798      	blx	r3
  2f4224:	4649      	mov	r1, r9
  2f4226:	004a      	lsls	r2, r1, #1
  2f4228:	4659      	mov	r1, fp
  2f422a:	1c03      	adds	r3, r0, #0
  2f422c:	1a8a      	subs	r2, r1, r2
  2f422e:	4650      	mov	r0, sl
  2f4230:	1c31      	adds	r1, r6, #0
  2f4232:	f7d3 fb7b 	bl	2c792c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  2f4236:	bc3c      	pop	{r2, r3, r4, r5}
  2f4238:	4690      	mov	r8, r2
  2f423a:	4699      	mov	r9, r3
  2f423c:	46a2      	mov	sl, r4
  2f423e:	46ab      	mov	fp, r5
  2f4240:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2f4242:	682a      	ldr	r2, [r5, #0]
  2f4244:	23f8      	movs	r3, #248
  2f4246:	1c28      	adds	r0, r5, #0
  2f4248:	4641      	mov	r1, r8
  2f424a:	58d3      	ldr	r3, [r2, r3]
  2f424c:	4798      	blx	r3
  2f424e:	1c28      	adds	r0, r5, #0
  2f4250:	4641      	mov	r1, r8
  2f4252:	f023 f943 	bl	3174dc <_ZN9Character12changeWeaponEi>
  2f4256:	e7ee      	b.n	2f4236 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0xd2>
  2f4258:	682a      	ldr	r2, [r5, #0]
  2f425a:	239e      	movs	r3, #158
  2f425c:	005b      	lsls	r3, r3, #1
  2f425e:	58d3      	ldr	r3, [r2, r3]
  2f4260:	1c28      	adds	r0, r5, #0
  2f4262:	4798      	blx	r3
  2f4264:	f7d1 f95e 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2f4268:	1c01      	adds	r1, r0, #0
  2f426a:	1c28      	adds	r0, r5, #0
  2f426c:	f018 fd2e 	bl	30cccc <_ZN9Character17setPreviousWeaponEi>
  2f4270:	e789      	b.n	2f4186 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0x22>
  2f4272:	4640      	mov	r0, r8
  2f4274:	f7d1 f958 	bl	2c5528 <_ZNK6Weapon11getAmmoTypeEv>
  2f4278:	4b0a      	ldr	r3, [pc, #40]	(2f42a4 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0x140>)
  2f427a:	4680      	mov	r8, r0
  2f427c:	6934      	ldr	r4, [r6, #16]
  2f427e:	58fb      	ldr	r3, [r7, r3]
  2f4280:	1c21      	adds	r1, r4, #0
  2f4282:	6818      	ldr	r0, [r3, #0]
  2f4284:	464c      	mov	r4, r9
  2f4286:	434c      	muls	r4, r1
  2f4288:	6803      	ldr	r3, [r0, #0]
  2f428a:	595b      	ldr	r3, [r3, r5]
  2f428c:	4798      	blx	r3
  2f428e:	4641      	mov	r1, r8
  2f4290:	1c03      	adds	r3, r0, #0
  2f4292:	1c22      	adds	r2, r4, #0
  2f4294:	4650      	mov	r0, sl
  2f4296:	f7d3 fb49 	bl	2c792c <_ZN13WeaponManager7setAmmoEiiR11WeaponInfos>
  2f429a:	e7cc      	b.n	2f4236 <_ZN14ScriptCommands14ActorSetWeapon9setWeaponEP9Characterib+0xd2>
  2f429c:	0037fa0e 	.word	0x0037fa0e
  2f42a0:	00001224 	.word	0x00001224
  2f42a4:	00002844 	.word	0x00002844
