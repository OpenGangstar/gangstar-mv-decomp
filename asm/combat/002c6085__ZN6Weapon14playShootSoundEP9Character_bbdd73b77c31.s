/* _ZN6Weapon14playShootSoundEP9Character
 * Weapon::playShootSound(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63073
 * Address: 0x002c6085  Size: 0x298
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63073
 * Status: analysis listing
 */

002c6084 <_ZN6Weapon14playShootSoundEP9Character>:
  2c6084:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c6086:	4657      	mov	r7, sl
  2c6088:	4646      	mov	r6, r8
  2c608a:	b4c0      	push	{r6, r7}
  2c608c:	4d9f      	ldr	r5, [pc, #636]	(2c630c <_ZN6Weapon14playShootSoundEP9Character+0x288>)
  2c608e:	b093      	sub	sp, #76
  2c6090:	2300      	movs	r3, #0
  2c6092:	ac0f      	add	r4, sp, #60
  2c6094:	447d      	add	r5, pc
  2c6096:	1c06      	adds	r6, r0, #0
  2c6098:	1c0f      	adds	r7, r1, #0
  2c609a:	930f      	str	r3, [sp, #60]
  2c609c:	6063      	str	r3, [r4, #4]
  2c609e:	60a3      	str	r3, [r4, #8]
  2c60a0:	2900      	cmp	r1, #0
  2c60a2:	d004      	beq.n	2c60ae <_ZN6Weapon14playShootSoundEP9Character+0x2a>
  2c60a4:	1c08      	adds	r0, r1, #0
  2c60a6:	f7c8 fb53 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2c60aa:	2800      	cmp	r0, #0
  2c60ac:	d126      	bne.n	2c60fc <_ZN6Weapon14playShootSoundEP9Character+0x78>
  2c60ae:	ab09      	add	r3, sp, #36
  2c60b0:	4698      	mov	r8, r3
  2c60b2:	6833      	ldr	r3, [r6, #0]
  2c60b4:	4640      	mov	r0, r8
  2c60b6:	1c31      	adds	r1, r6, #0
  2c60b8:	6ddb      	ldr	r3, [r3, #92]
  2c60ba:	4798      	blx	r3
  2c60bc:	9b09      	ldr	r3, [sp, #36]
  2c60be:	930f      	str	r3, [sp, #60]
  2c60c0:	4641      	mov	r1, r8
  2c60c2:	684b      	ldr	r3, [r1, #4]
  2c60c4:	1c30      	adds	r0, r6, #0
  2c60c6:	6063      	str	r3, [r4, #4]
  2c60c8:	688b      	ldr	r3, [r1, #8]
  2c60ca:	60a3      	str	r3, [r4, #8]
  2c60cc:	f7ff fa2a 	bl	2c5524 <_ZNK6Weapon13getWeaponTypeEv>
  2c60d0:	3803      	subs	r0, #3
  2c60d2:	280c      	cmp	r0, #12
  2c60d4:	d80d      	bhi.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c60d6:	4b8e      	ldr	r3, [pc, #568]	(2c6310 <_ZN6Weapon14playShootSoundEP9Character+0x28c>)
  2c60d8:	0080      	lsls	r0, r0, #2
  2c60da:	18eb      	adds	r3, r5, r3
  2c60dc:	581a      	ldr	r2, [r3, r0]
  2c60de:	18d3      	adds	r3, r2, r3
  2c60e0:	469f      	mov	pc, r3
  2c60e2:	f7be ff5b 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c60e6:	2300      	movs	r3, #0
  2c60e8:	21da      	movs	r1, #218
  2c60ea:	1c22      	adds	r2, r4, #0
  2c60ec:	9300      	str	r3, [sp, #0]
  2c60ee:	f0a8 fc1d 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c60f2:	b013      	add	sp, #76
  2c60f4:	bc0c      	pop	{r2, r3}
  2c60f6:	4690      	mov	r8, r2
  2c60f8:	469a      	mov	sl, r3
  2c60fa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c60fc:	683a      	ldr	r2, [r7, #0]
  2c60fe:	2386      	movs	r3, #134
  2c6100:	005b      	lsls	r3, r3, #1
  2c6102:	58d3      	ldr	r3, [r2, r3]
  2c6104:	1c38      	adds	r0, r7, #0
  2c6106:	4798      	blx	r3
  2c6108:	6803      	ldr	r3, [r0, #0]
  2c610a:	aa0c      	add	r2, sp, #48
  2c610c:	1c01      	adds	r1, r0, #0
  2c610e:	6ddb      	ldr	r3, [r3, #92]
  2c6110:	1c10      	adds	r0, r2, #0
  2c6112:	4690      	mov	r8, r2
  2c6114:	4798      	blx	r3
  2c6116:	9b0c      	ldr	r3, [sp, #48]
  2c6118:	6023      	str	r3, [r4, #0]
  2c611a:	e7d1      	b.n	2c60c0 <_ZN6Weapon14playShootSoundEP9Character+0x3c>
  2c611c:	f7be ff3e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6120:	2300      	movs	r3, #0
  2c6122:	21ff      	movs	r1, #255
  2c6124:	1c22      	adds	r2, r4, #0
  2c6126:	9300      	str	r3, [sp, #0]
  2c6128:	f0a8 fc00 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c612c:	e7e1      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c612e:	f7be ff35 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6132:	2300      	movs	r3, #0
  2c6134:	21d7      	movs	r1, #215
  2c6136:	1c22      	adds	r2, r4, #0
  2c6138:	9300      	str	r3, [sp, #0]
  2c613a:	f0a8 fbf7 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c613e:	e7d8      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c6140:	f7be ff2c 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6144:	1c06      	adds	r6, r0, #0
  2c6146:	f7b9 e840 	blx	27f1c8 <_stack+0x1ff1c8>
  2c614a:	17c3      	asrs	r3, r0, #31
  2c614c:	0f9b      	lsrs	r3, r3, #30
  2c614e:	18c1      	adds	r1, r0, r3
  2c6150:	2203      	movs	r2, #3
  2c6152:	4011      	ands	r1, r2
  2c6154:	1ac9      	subs	r1, r1, r3
  2c6156:	4b6f      	ldr	r3, [pc, #444]	(2c6314 <_ZN6Weapon14playShootSoundEP9Character+0x290>)
  2c6158:	31f2      	adds	r1, #242
  2c615a:	58eb      	ldr	r3, [r5, r3]
  2c615c:	681a      	ldr	r2, [r3, #0]
  2c615e:	1d13      	adds	r3, r2, #4
  2c6160:	1e50      	subs	r0, r2, #1
  2c6162:	4182      	sbcs	r2, r0
  2c6164:	4252      	negs	r2, r2
  2c6166:	4013      	ands	r3, r2
  2c6168:	1bdb      	subs	r3, r3, r7
  2c616a:	2200      	movs	r2, #0
  2c616c:	9200      	str	r2, [sp, #0]
  2c616e:	425f      	negs	r7, r3
  2c6170:	417b      	adcs	r3, r7
  2c6172:	1c30      	adds	r0, r6, #0
  2c6174:	1c22      	adds	r2, r4, #0
  2c6176:	f0a8 fbd9 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c617a:	e7ba      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c617c:	f7be ff0e 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6180:	2300      	movs	r3, #0
  2c6182:	21fd      	movs	r1, #253
  2c6184:	1c22      	adds	r2, r4, #0
  2c6186:	9300      	str	r3, [sp, #0]
  2c6188:	f0a8 fbd0 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c618c:	e7b1      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c618e:	6e72      	ldr	r2, [r6, #100]
  2c6190:	2308      	movs	r3, #8
  2c6192:	1c11      	adds	r1, r2, #0
  2c6194:	4019      	ands	r1, r3
  2c6196:	4688      	mov	r8, r1
  2c6198:	d079      	beq.n	2c628e <_ZN6Weapon14playShootSoundEP9Character+0x20a>
  2c619a:	439a      	bics	r2, r3
  2c619c:	6672      	str	r2, [r6, #100]
  2c619e:	f7be fefd 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c61a2:	4b5c      	ldr	r3, [pc, #368]	(2c6314 <_ZN6Weapon14playShootSoundEP9Character+0x290>)
  2c61a4:	58eb      	ldr	r3, [r5, r3]
  2c61a6:	681a      	ldr	r2, [r3, #0]
  2c61a8:	1d13      	adds	r3, r2, #4
  2c61aa:	1e51      	subs	r1, r2, #1
  2c61ac:	418a      	sbcs	r2, r1
  2c61ae:	4252      	negs	r2, r2
  2c61b0:	4013      	ands	r3, r2
  2c61b2:	1bdb      	subs	r3, r3, r7
  2c61b4:	2200      	movs	r2, #0
  2c61b6:	2181      	movs	r1, #129
  2c61b8:	9200      	str	r2, [sp, #0]
  2c61ba:	425f      	negs	r7, r3
  2c61bc:	417b      	adcs	r3, r7
  2c61be:	0049      	lsls	r1, r1, #1
  2c61c0:	1c22      	adds	r2, r4, #0
  2c61c2:	f0a8 fbb3 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c61c6:	e794      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c61c8:	6e72      	ldr	r2, [r6, #100]
  2c61ca:	2308      	movs	r3, #8
  2c61cc:	1c11      	adds	r1, r2, #0
  2c61ce:	4019      	ands	r1, r3
  2c61d0:	4688      	mov	r8, r1
  2c61d2:	d046      	beq.n	2c6262 <_ZN6Weapon14playShootSoundEP9Character+0x1de>
  2c61d4:	439a      	bics	r2, r3
  2c61d6:	6672      	str	r2, [r6, #100]
  2c61d8:	f7be fee0 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c61dc:	4b4d      	ldr	r3, [pc, #308]	(2c6314 <_ZN6Weapon14playShootSoundEP9Character+0x290>)
  2c61de:	58eb      	ldr	r3, [r5, r3]
  2c61e0:	681a      	ldr	r2, [r3, #0]
  2c61e2:	1d13      	adds	r3, r2, #4
  2c61e4:	1e51      	subs	r1, r2, #1
  2c61e6:	418a      	sbcs	r2, r1
  2c61e8:	4252      	negs	r2, r2
  2c61ea:	4013      	ands	r3, r2
  2c61ec:	1bdb      	subs	r3, r3, r7
  2c61ee:	2200      	movs	r2, #0
  2c61f0:	9200      	str	r2, [sp, #0]
  2c61f2:	425f      	negs	r7, r3
  2c61f4:	417b      	adcs	r3, r7
  2c61f6:	21cf      	movs	r1, #207
  2c61f8:	1c22      	adds	r2, r4, #0
  2c61fa:	f0a8 fb97 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c61fe:	e778      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c6200:	2588      	movs	r5, #136
  2c6202:	5973      	ldr	r3, [r6, r5]
  2c6204:	1c9a      	adds	r2, r3, #2
  2c6206:	d072      	beq.n	2c62ee <_ZN6Weapon14playShootSoundEP9Character+0x26a>
  2c6208:	3301      	adds	r3, #1
  2c620a:	d056      	beq.n	2c62ba <_ZN6Weapon14playShootSoundEP9Character+0x236>
  2c620c:	f7be fec6 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6210:	5972      	ldr	r2, [r6, r5]
  2c6212:	21e3      	movs	r1, #227
  2c6214:	1c23      	adds	r3, r4, #0
  2c6216:	f0a8 f985 	bl	36e524 <_ZN12SoundManager12setSourcePosEiiRKN6glitch4core8vector3dIfEE>
  2c621a:	e76a      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c621c:	f7be febe 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6220:	2300      	movs	r3, #0
  2c6222:	21fb      	movs	r1, #251
  2c6224:	1c22      	adds	r2, r4, #0
  2c6226:	9300      	str	r3, [sp, #0]
  2c6228:	f0a8 fb80 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c622c:	e761      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c622e:	6ef3      	ldr	r3, [r6, #108]
  2c6230:	2b78      	cmp	r3, #120
  2c6232:	d800      	bhi.n	2c6236 <_ZN6Weapon14playShootSoundEP9Character+0x1b2>
  2c6234:	e75d      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c6236:	f7be feb1 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c623a:	2300      	movs	r3, #0
  2c623c:	21e8      	movs	r1, #232
  2c623e:	1c22      	adds	r2, r4, #0
  2c6240:	9300      	str	r3, [sp, #0]
  2c6242:	f0a8 fb73 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6246:	e754      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c6248:	6ef3      	ldr	r3, [r6, #108]
  2c624a:	2b78      	cmp	r3, #120
  2c624c:	d800      	bhi.n	2c6250 <_ZN6Weapon14playShootSoundEP9Character+0x1cc>
  2c624e:	e750      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c6250:	f7be fea4 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6254:	2300      	movs	r3, #0
  2c6256:	21f8      	movs	r1, #248
  2c6258:	1c22      	adds	r2, r4, #0
  2c625a:	9300      	str	r3, [sp, #0]
  2c625c:	f0a8 fb66 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c6260:	e747      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c6262:	4313      	orrs	r3, r2
  2c6264:	6673      	str	r3, [r6, #100]
  2c6266:	f7be fe99 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c626a:	4b2a      	ldr	r3, [pc, #168]	(2c6314 <_ZN6Weapon14playShootSoundEP9Character+0x290>)
  2c626c:	58eb      	ldr	r3, [r5, r3]
  2c626e:	681a      	ldr	r2, [r3, #0]
  2c6270:	1d13      	adds	r3, r2, #4
  2c6272:	1e51      	subs	r1, r2, #1
  2c6274:	418a      	sbcs	r2, r1
  2c6276:	4252      	negs	r2, r2
  2c6278:	4013      	ands	r3, r2
  2c627a:	1bdb      	subs	r3, r3, r7
  2c627c:	4642      	mov	r2, r8
  2c627e:	9200      	str	r2, [sp, #0]
  2c6280:	425f      	negs	r7, r3
  2c6282:	417b      	adcs	r3, r7
  2c6284:	21d0      	movs	r1, #208
  2c6286:	1c22      	adds	r2, r4, #0
  2c6288:	f0a8 fb50 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c628c:	e731      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c628e:	4313      	orrs	r3, r2
  2c6290:	6673      	str	r3, [r6, #100]
  2c6292:	f7be fe83 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c6296:	4b1f      	ldr	r3, [pc, #124]	(2c6314 <_ZN6Weapon14playShootSoundEP9Character+0x290>)
  2c6298:	58eb      	ldr	r3, [r5, r3]
  2c629a:	681a      	ldr	r2, [r3, #0]
  2c629c:	1d13      	adds	r3, r2, #4
  2c629e:	1e51      	subs	r1, r2, #1
  2c62a0:	418a      	sbcs	r2, r1
  2c62a2:	4252      	negs	r2, r2
  2c62a4:	4013      	ands	r3, r2
  2c62a6:	1bdb      	subs	r3, r3, r7
  2c62a8:	4642      	mov	r2, r8
  2c62aa:	9200      	str	r2, [sp, #0]
  2c62ac:	425f      	negs	r7, r3
  2c62ae:	417b      	adcs	r3, r7
  2c62b0:	4919      	ldr	r1, [pc, #100]	(2c6318 <_ZN6Weapon14playShootSoundEP9Character+0x294>)
  2c62b2:	1c22      	adds	r2, r4, #0
  2c62b4:	f0a8 fb3a 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  2c62b8:	e71b      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c62ba:	f7be fe6f 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2c62be:	279f      	movs	r7, #159
  2c62c0:	23fe      	movs	r3, #254
  2c62c2:	2100      	movs	r1, #0
  2c62c4:	2201      	movs	r2, #1
  2c62c6:	059b      	lsls	r3, r3, #22
  2c62c8:	00bf      	lsls	r7, r7, #2
  2c62ca:	55c2      	strb	r2, [r0, r7]
  2c62cc:	4688      	mov	r8, r1
  2c62ce:	9300      	str	r3, [sp, #0]
  2c62d0:	9101      	str	r1, [sp, #4]
  2c62d2:	9202      	str	r2, [sp, #8]
  2c62d4:	9303      	str	r3, [sp, #12]
  2c62d6:	9104      	str	r1, [sp, #16]
  2c62d8:	1c22      	adds	r2, r4, #0
  2c62da:	2301      	movs	r3, #1
  2c62dc:	21e3      	movs	r1, #227
  2c62de:	4682      	mov	sl, r0
  2c62e0:	f0aa f93a 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  2c62e4:	4643      	mov	r3, r8
  2c62e6:	4652      	mov	r2, sl
  2c62e8:	55d3      	strb	r3, [r2, r7]
  2c62ea:	5170      	str	r0, [r6, r5]
  2c62ec:	e701      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c62ee:	9b0f      	ldr	r3, [sp, #60]
  2c62f0:	a906      	add	r1, sp, #24
  2c62f2:	1c30      	adds	r0, r6, #0
  2c62f4:	9306      	str	r3, [sp, #24]
  2c62f6:	6863      	ldr	r3, [r4, #4]
  2c62f8:	604b      	str	r3, [r1, #4]
  2c62fa:	68a3      	ldr	r3, [r4, #8]
  2c62fc:	608b      	str	r3, [r1, #8]
  2c62fe:	f7ff fea1 	bl	2c6044 <_ZNK6Weapon19playStartShootSoundEN6glitch4core8vector3dIfEE>
  2c6302:	2301      	movs	r3, #1
  2c6304:	425b      	negs	r3, r3
  2c6306:	5173      	str	r3, [r6, r5]
  2c6308:	e6f3      	b.n	2c60f2 <_ZN6Weapon14playShootSoundEP9Character+0x6e>
  2c630a:	46c0      	nop			(mov r8, r8)
  2c630c:	003adaf0 	.word	0x003adaf0
  2c6310:	fff468b8 	.word	0xfff468b8
  2c6314:	00002844 	.word	0x00002844
  2c6318:	00000103 	.word	0x00000103
