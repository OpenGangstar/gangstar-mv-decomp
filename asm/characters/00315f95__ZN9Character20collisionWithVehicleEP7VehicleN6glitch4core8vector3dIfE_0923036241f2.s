/* _ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE
 * Character::collisionWithVehicle(Vehicle*, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51840
 * Address: 0x00315f95  Size: 0x3c2
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51840
 * Status: analysis listing
 */

00315f94 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE>:
  315f94:	b5f0      	push	{r4, r5, r6, r7, lr}
  315f96:	465f      	mov	r7, fp
  315f98:	4656      	mov	r6, sl
  315f9a:	464d      	mov	r5, r9
  315f9c:	4644      	mov	r4, r8
  315f9e:	b4f0      	push	{r4, r5, r6, r7}
  315fa0:	4bd9      	ldr	r3, [pc, #868]	(316308 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x374>)
  315fa2:	4dda      	ldr	r5, [pc, #872]	(31630c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x378>)
  315fa4:	1c16      	adds	r6, r2, #0
  315fa6:	58c2      	ldr	r2, [r0, r3]
  315fa8:	447d      	add	r5, pc
  315faa:	b08f      	sub	sp, #60
  315fac:	1c04      	adds	r4, r0, #0
  315fae:	1c0f      	adds	r7, r1, #0
  315fb0:	0693      	lsls	r3, r2, #26
  315fb2:	d404      	bmi.n	315fbe <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a>
  315fb4:	23ac      	movs	r3, #172
  315fb6:	00db      	lsls	r3, r3, #3
  315fb8:	58c3      	ldr	r3, [r0, r3]
  315fba:	2b00      	cmp	r3, #0
  315fbc:	d006      	beq.n	315fcc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x38>
  315fbe:	b00f      	add	sp, #60
  315fc0:	bc3c      	pop	{r2, r3, r4, r5}
  315fc2:	4690      	mov	r8, r2
  315fc4:	4699      	mov	r9, r3
  315fc6:	46a2      	mov	sl, r4
  315fc8:	46ab      	mov	fp, r5
  315fca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  315fcc:	03d3      	lsls	r3, r2, #15
  315fce:	d4f6      	bmi.n	315fbe <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a>
  315fd0:	680a      	ldr	r2, [r1, #0]
  315fd2:	238c      	movs	r3, #140
  315fd4:	1c08      	adds	r0, r1, #0
  315fd6:	58d3      	ldr	r3, [r2, r3]
  315fd8:	4798      	blx	r3
  315fda:	49cd      	ldr	r1, [pc, #820]	(316310 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x37c>)
  315fdc:	f768 ec2c 	blx	27e838 <_stack+0x1fe838>
  315fe0:	2800      	cmp	r0, #0
  315fe2:	d0ec      	beq.n	315fbe <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a>
  315fe4:	6873      	ldr	r3, [r6, #4]
  315fe6:	6831      	ldr	r1, [r6, #0]
  315fe8:	4698      	mov	r8, r3
  315fea:	68b3      	ldr	r3, [r6, #8]
  315fec:	1c08      	adds	r0, r1, #0
  315fee:	4699      	mov	r9, r3
  315ff0:	f769 e8cc 	blx	27f18c <_stack+0x1ff18c>
  315ff4:	4641      	mov	r1, r8
  315ff6:	4682      	mov	sl, r0
  315ff8:	4640      	mov	r0, r8
  315ffa:	f769 e8c8 	blx	27f18c <_stack+0x1ff18c>
  315ffe:	1c01      	adds	r1, r0, #0
  316000:	4650      	mov	r0, sl
  316002:	f768 efec 	blx	27efdc <_stack+0x1fefdc>
  316006:	4649      	mov	r1, r9
  316008:	4680      	mov	r8, r0
  31600a:	4648      	mov	r0, r9
  31600c:	f769 e8be 	blx	27f18c <_stack+0x1ff18c>
  316010:	1c01      	adds	r1, r0, #0
  316012:	4640      	mov	r0, r8
  316014:	f768 efe2 	blx	27efdc <_stack+0x1fefdc>
  316018:	f768 ee60 	blx	27ecdc <_stack+0x1fecdc>
  31601c:	f768 eb88 	blx	27e730 <_stack+0x1fe730>
  316020:	f768 edc0 	blx	27eba4 <_stack+0x1feba4>
  316024:	49bb      	ldr	r1, [pc, #748]	(316314 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x380>)
  316026:	f769 e846 	blx	27f0b4 <_stack+0x1ff0b4>
  31602a:	49bb      	ldr	r1, [pc, #748]	(316318 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x384>)
  31602c:	f769 e8ae 	blx	27f18c <_stack+0x1ff18c>
  316030:	49b7      	ldr	r1, [pc, #732]	(316310 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x37c>)
  316032:	4680      	mov	r8, r0
  316034:	f768 ec00 	blx	27e838 <_stack+0x1fe838>
  316038:	2800      	cmp	r0, #0
  31603a:	d0c0      	beq.n	315fbe <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a>
  31603c:	4640      	mov	r0, r8
  31603e:	49b7      	ldr	r1, [pc, #732]	(31631c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x388>)
  316040:	f768 edce 	blx	27ebe0 <_stack+0x1febe0>
  316044:	2800      	cmp	r0, #0
  316046:	d000      	beq.n	31604a <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0xb6>
  316048:	e124      	b.n	316294 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x300>
  31604a:	4640      	mov	r0, r8
  31604c:	49b3      	ldr	r1, [pc, #716]	(31631c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x388>)
  31604e:	f768 ec96 	blx	27e97c <_stack+0x1fe97c>
  316052:	2800      	cmp	r0, #0
  316054:	d000      	beq.n	316058 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0xc4>
  316056:	e0f7      	b.n	316248 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2b4>
  316058:	2300      	movs	r3, #0
  31605a:	469b      	mov	fp, r3
  31605c:	9301      	str	r3, [sp, #4]
  31605e:	ab0b      	add	r3, sp, #44
  316060:	4698      	mov	r8, r3
  316062:	6823      	ldr	r3, [r4, #0]
  316064:	4640      	mov	r0, r8
  316066:	1c21      	adds	r1, r4, #0
  316068:	6e9b      	ldr	r3, [r3, #104]
  31606a:	4798      	blx	r3
  31606c:	6830      	ldr	r0, [r6, #0]
  31606e:	2380      	movs	r3, #128
  316070:	061b      	lsls	r3, r3, #24
  316072:	18c0      	adds	r0, r0, r3
  316074:	990b      	ldr	r1, [sp, #44]
  316076:	f769 e88a 	blx	27f18c <_stack+0x1ff18c>
  31607a:	4682      	mov	sl, r0
  31607c:	6870      	ldr	r0, [r6, #4]
  31607e:	2380      	movs	r3, #128
  316080:	061b      	lsls	r3, r3, #24
  316082:	18c0      	adds	r0, r0, r3
  316084:	4643      	mov	r3, r8
  316086:	6859      	ldr	r1, [r3, #4]
  316088:	f769 e880 	blx	27f18c <_stack+0x1ff18c>
  31608c:	1c01      	adds	r1, r0, #0
  31608e:	4650      	mov	r0, sl
  316090:	f768 efa4 	blx	27efdc <_stack+0x1fefdc>
  316094:	4682      	mov	sl, r0
  316096:	68b0      	ldr	r0, [r6, #8]
  316098:	2380      	movs	r3, #128
  31609a:	061b      	lsls	r3, r3, #24
  31609c:	18c0      	adds	r0, r0, r3
  31609e:	4643      	mov	r3, r8
  3160a0:	6899      	ldr	r1, [r3, #8]
  3160a2:	f769 e874 	blx	27f18c <_stack+0x1ff18c>
  3160a6:	1c01      	adds	r1, r0, #0
  3160a8:	4650      	mov	r0, sl
  3160aa:	f768 ef98 	blx	27efdc <_stack+0x1fefdc>
  3160ae:	2100      	movs	r1, #0
  3160b0:	4680      	mov	r8, r0
  3160b2:	f768 ebc2 	blx	27e838 <_stack+0x1fe838>
  3160b6:	2800      	cmp	r0, #0
  3160b8:	d000      	beq.n	3160bc <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x128>
  3160ba:	e0da      	b.n	316272 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2de>
  3160bc:	2300      	movs	r3, #0
  3160be:	4698      	mov	r8, r3
  3160c0:	ab08      	add	r3, sp, #32
  3160c2:	469a      	mov	sl, r3
  3160c4:	6823      	ldr	r3, [r4, #0]
  3160c6:	4650      	mov	r0, sl
  3160c8:	1c21      	adds	r1, r4, #0
  3160ca:	6e5b      	ldr	r3, [r3, #100]
  3160cc:	4798      	blx	r3
  3160ce:	6830      	ldr	r0, [r6, #0]
  3160d0:	2380      	movs	r3, #128
  3160d2:	061b      	lsls	r3, r3, #24
  3160d4:	18c0      	adds	r0, r0, r3
  3160d6:	9908      	ldr	r1, [sp, #32]
  3160d8:	f769 e858 	blx	27f18c <_stack+0x1ff18c>
  3160dc:	4681      	mov	r9, r0
  3160de:	6870      	ldr	r0, [r6, #4]
  3160e0:	2380      	movs	r3, #128
  3160e2:	061b      	lsls	r3, r3, #24
  3160e4:	18c0      	adds	r0, r0, r3
  3160e6:	4653      	mov	r3, sl
  3160e8:	6859      	ldr	r1, [r3, #4]
  3160ea:	f769 e850 	blx	27f18c <_stack+0x1ff18c>
  3160ee:	1c01      	adds	r1, r0, #0
  3160f0:	4648      	mov	r0, r9
  3160f2:	f768 ef74 	blx	27efdc <_stack+0x1fefdc>
  3160f6:	4681      	mov	r9, r0
  3160f8:	68b0      	ldr	r0, [r6, #8]
  3160fa:	2380      	movs	r3, #128
  3160fc:	061b      	lsls	r3, r3, #24
  3160fe:	18c0      	adds	r0, r0, r3
  316100:	4653      	mov	r3, sl
  316102:	6899      	ldr	r1, [r3, #8]
  316104:	f769 e842 	blx	27f18c <_stack+0x1ff18c>
  316108:	1c01      	adds	r1, r0, #0
  31610a:	4648      	mov	r0, r9
  31610c:	f768 ef66 	blx	27efdc <_stack+0x1fefdc>
  316110:	4682      	mov	sl, r0
  316112:	4651      	mov	r1, sl
  316114:	4640      	mov	r0, r8
  316116:	f768 ed64 	blx	27ebe0 <_stack+0x1febe0>
  31611a:	2800      	cmp	r0, #0
  31611c:	d004      	beq.n	316128 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x194>
  31611e:	4b80      	ldr	r3, [pc, #512]	(316320 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x38c>)
  316120:	465a      	mov	r2, fp
  316122:	3207      	adds	r2, #7
  316124:	50e2      	str	r2, [r4, r3]
  316126:	46d0      	mov	r8, sl
  316128:	ab05      	add	r3, sp, #20
  31612a:	469a      	mov	sl, r3
  31612c:	6823      	ldr	r3, [r4, #0]
  31612e:	4650      	mov	r0, sl
  316130:	1c21      	adds	r1, r4, #0
  316132:	6e9b      	ldr	r3, [r3, #104]
  316134:	4798      	blx	r3
  316136:	6831      	ldr	r1, [r6, #0]
  316138:	9805      	ldr	r0, [sp, #20]
  31613a:	f769 e828 	blx	27f18c <_stack+0x1ff18c>
  31613e:	4653      	mov	r3, sl
  316140:	4681      	mov	r9, r0
  316142:	6871      	ldr	r1, [r6, #4]
  316144:	6858      	ldr	r0, [r3, #4]
  316146:	f769 e822 	blx	27f18c <_stack+0x1ff18c>
  31614a:	1c01      	adds	r1, r0, #0
  31614c:	4648      	mov	r0, r9
  31614e:	f768 ef46 	blx	27efdc <_stack+0x1fefdc>
  316152:	4653      	mov	r3, sl
  316154:	4681      	mov	r9, r0
  316156:	68b1      	ldr	r1, [r6, #8]
  316158:	6898      	ldr	r0, [r3, #8]
  31615a:	f769 e818 	blx	27f18c <_stack+0x1ff18c>
  31615e:	1c01      	adds	r1, r0, #0
  316160:	4648      	mov	r0, r9
  316162:	f768 ef3c 	blx	27efdc <_stack+0x1fefdc>
  316166:	4682      	mov	sl, r0
  316168:	4651      	mov	r1, sl
  31616a:	4640      	mov	r0, r8
  31616c:	f768 ed38 	blx	27ebe0 <_stack+0x1febe0>
  316170:	2800      	cmp	r0, #0
  316172:	d004      	beq.n	31617e <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x1ea>
  316174:	4b6a      	ldr	r3, [pc, #424]	(316320 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x38c>)
  316176:	465a      	mov	r2, fp
  316178:	3201      	adds	r2, #1
  31617a:	50e2      	str	r2, [r4, r3]
  31617c:	46d0      	mov	r8, sl
  31617e:	ab02      	add	r3, sp, #8
  316180:	469a      	mov	sl, r3
  316182:	6823      	ldr	r3, [r4, #0]
  316184:	4650      	mov	r0, sl
  316186:	1c21      	adds	r1, r4, #0
  316188:	6e5b      	ldr	r3, [r3, #100]
  31618a:	4798      	blx	r3
  31618c:	6831      	ldr	r1, [r6, #0]
  31618e:	9802      	ldr	r0, [sp, #8]
  316190:	f768 effc 	blx	27f18c <_stack+0x1ff18c>
  316194:	4653      	mov	r3, sl
  316196:	4681      	mov	r9, r0
  316198:	6871      	ldr	r1, [r6, #4]
  31619a:	6858      	ldr	r0, [r3, #4]
  31619c:	f768 eff6 	blx	27f18c <_stack+0x1ff18c>
  3161a0:	1c01      	adds	r1, r0, #0
  3161a2:	4648      	mov	r0, r9
  3161a4:	f768 ef1a 	blx	27efdc <_stack+0x1fefdc>
  3161a8:	4653      	mov	r3, sl
  3161aa:	4681      	mov	r9, r0
  3161ac:	68b1      	ldr	r1, [r6, #8]
  3161ae:	6898      	ldr	r0, [r3, #8]
  3161b0:	f768 efec 	blx	27f18c <_stack+0x1ff18c>
  3161b4:	1c01      	adds	r1, r0, #0
  3161b6:	4648      	mov	r0, r9
  3161b8:	f768 ef10 	blx	27efdc <_stack+0x1fefdc>
  3161bc:	1c01      	adds	r1, r0, #0
  3161be:	4640      	mov	r0, r8
  3161c0:	f768 ed0e 	blx	27ebe0 <_stack+0x1febe0>
  3161c4:	2800      	cmp	r0, #0
  3161c6:	d003      	beq.n	3161d0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x23c>
  3161c8:	4b55      	ldr	r3, [pc, #340]	(316320 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x38c>)
  3161ca:	465a      	mov	r2, fp
  3161cc:	3205      	adds	r2, #5
  3161ce:	50e2      	str	r2, [r4, r3]
  3161d0:	26a0      	movs	r6, #160
  3161d2:	00b6      	lsls	r6, r6, #2
  3161d4:	59b8      	ldr	r0, [r7, r6]
  3161d6:	2300      	movs	r3, #0
  3161d8:	2800      	cmp	r0, #0
  3161da:	d003      	beq.n	3161e4 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x250>
  3161dc:	2104      	movs	r1, #4
  3161de:	f7f7 f9e7 	bl	30d5b0 <_ZN9Character5shoutEi>
  3161e2:	59bb      	ldr	r3, [r7, r6]
  3161e4:	6821      	ldr	r1, [r4, #0]
  3161e6:	22b8      	movs	r2, #184
  3161e8:	1c20      	adds	r0, r4, #0
  3161ea:	588e      	ldr	r6, [r1, r2]
  3161ec:	2208      	movs	r2, #8
  3161ee:	9901      	ldr	r1, [sp, #4]
  3161f0:	47b0      	blx	r6
  3161f2:	23ac      	movs	r3, #172
  3161f4:	00db      	lsls	r3, r3, #3
  3161f6:	50e7      	str	r7, [r4, r3]
  3161f8:	4b4a      	ldr	r3, [pc, #296]	(316324 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x390>)
  3161fa:	2200      	movs	r2, #0
  3161fc:	1c20      	adds	r0, r4, #0
  3161fe:	50e2      	str	r2, [r4, r3]
  316200:	2395      	movs	r3, #149
  316202:	00db      	lsls	r3, r3, #3
  316204:	54e2      	strb	r2, [r4, r3]
  316206:	f7f6 f933 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  31620a:	2800      	cmp	r0, #0
  31620c:	d136      	bne.n	31627c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2e8>
  31620e:	4b46      	ldr	r3, [pc, #280]	(316328 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x394>)
  316210:	58eb      	ldr	r3, [r5, r3]
  316212:	6818      	ldr	r0, [r3, #0]
  316214:	f7b7 f956 	bl	2cd4c4 <_ZN18AchievementManager16recordRanOverPedEv>
  316218:	23a0      	movs	r3, #160
  31621a:	009b      	lsls	r3, r3, #2
  31621c:	58f9      	ldr	r1, [r7, r3]
  31621e:	4b43      	ldr	r3, [pc, #268]	(31632c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x398>)
  316220:	58ed      	ldr	r5, [r5, r3]
  316222:	682a      	ldr	r2, [r5, #0]
  316224:	1d13      	adds	r3, r2, #4
  316226:	1e50      	subs	r0, r2, #1
  316228:	4182      	sbcs	r2, r0
  31622a:	4252      	negs	r2, r2
  31622c:	4013      	ands	r3, r2
  31622e:	428b      	cmp	r3, r1
  316230:	d100      	bne.n	316234 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a0>
  316232:	e083      	b.n	31633c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x3a8>
  316234:	1c20      	adds	r0, r4, #0
  316236:	f7f5 ff95 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  31623a:	2800      	cmp	r0, #0
  31623c:	d100      	bne.n	316240 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2ac>
  31623e:	e6be      	b.n	315fbe <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a>
  316240:	4b37      	ldr	r3, [pc, #220]	(316320 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x38c>)
  316242:	2200      	movs	r2, #0
  316244:	50e2      	str	r2, [r4, r3]
  316246:	e6ba      	b.n	315fbe <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a>
  316248:	1c20      	adds	r0, r4, #0
  31624a:	f7f6 f901 	bl	30c450 <_ZNK9Character8isPlayerEv>
  31624e:	2800      	cmp	r0, #0
  316250:	d04d      	beq.n	3162ee <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x35a>
  316252:	6822      	ldr	r2, [r4, #0]
  316254:	2380      	movs	r3, #128
  316256:	1c20      	adds	r0, r4, #0
  316258:	58d3      	ldr	r3, [r2, r3]
  31625a:	4798      	blx	r3
  31625c:	f768 ed98 	blx	27ed90 <_stack+0x1fed90>
  316260:	4933      	ldr	r1, [pc, #204]	(316330 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x39c>)
  316262:	f768 ef28 	blx	27f0b4 <_stack+0x1ff0b4>
  316266:	f768 eb96 	blx	27e994 <_stack+0x1fe994>
  31626a:	2301      	movs	r3, #1
  31626c:	9001      	str	r0, [sp, #4]
  31626e:	469b      	mov	fp, r3
  316270:	e6f5      	b.n	31605e <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0xca>
  316272:	4b2b      	ldr	r3, [pc, #172]	(316320 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x38c>)
  316274:	465a      	mov	r2, fp
  316276:	3203      	adds	r2, #3
  316278:	50e2      	str	r2, [r4, r3]
  31627a:	e721      	b.n	3160c0 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x12c>
  31627c:	1c20      	adds	r0, r4, #0
  31627e:	f7f5 ff71 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  316282:	2800      	cmp	r0, #0
  316284:	d01e      	beq.n	3162c4 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x330>
  316286:	6822      	ldr	r2, [r4, #0]
  316288:	23cc      	movs	r3, #204
  31628a:	1c20      	adds	r0, r4, #0
  31628c:	58d3      	ldr	r3, [r2, r3]
  31628e:	210d      	movs	r1, #13
  316290:	4798      	blx	r3
  316292:	e7cf      	b.n	316234 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a0>
  316294:	1c20      	adds	r0, r4, #0
  316296:	f7f6 f8db 	bl	30c450 <_ZNK9Character8isPlayerEv>
  31629a:	2800      	cmp	r0, #0
  31629c:	d01f      	beq.n	3162de <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x34a>
  31629e:	6822      	ldr	r2, [r4, #0]
  3162a0:	2380      	movs	r3, #128
  3162a2:	1c20      	adds	r0, r4, #0
  3162a4:	58d3      	ldr	r3, [r2, r3]
  3162a6:	4798      	blx	r3
  3162a8:	f768 ed72 	blx	27ed90 <_stack+0x1fed90>
  3162ac:	4920      	ldr	r1, [pc, #128]	(316330 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x39c>)
  3162ae:	f768 ef02 	blx	27f0b4 <_stack+0x1ff0b4>
  3162b2:	4920      	ldr	r1, [pc, #128]	(316334 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x3a0>)
  3162b4:	f768 ef6a 	blx	27f18c <_stack+0x1ff18c>
  3162b8:	f768 eb6c 	blx	27e994 <_stack+0x1fe994>
  3162bc:	2300      	movs	r3, #0
  3162be:	9001      	str	r0, [sp, #4]
  3162c0:	469b      	mov	fp, r3
  3162c2:	e6cc      	b.n	31605e <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0xca>
  3162c4:	4b19      	ldr	r3, [pc, #100]	(31632c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x398>)
  3162c6:	58eb      	ldr	r3, [r5, r3]
  3162c8:	6818      	ldr	r0, [r3, #0]
  3162ca:	3004      	adds	r0, #4
  3162cc:	f7f8 ff64 	bl	30f198 <_ZN9Character12stopShootingEv>
  3162d0:	f76c f89a 	bl	282408 <_ZN11Application11GetInstanceEv>
  3162d4:	4b18      	ldr	r3, [pc, #96]	(316338 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x3a4>)
  3162d6:	58c0      	ldr	r0, [r0, r3]
  3162d8:	f7aa ff22 	bl	2c1120 <_ZN15CControlManager4lockEv>
  3162dc:	e7d3      	b.n	316286 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2f2>
  3162de:	6822      	ldr	r2, [r4, #0]
  3162e0:	2380      	movs	r3, #128
  3162e2:	1c20      	adds	r0, r4, #0
  3162e4:	58d3      	ldr	r3, [r2, r3]
  3162e6:	4798      	blx	r3
  3162e8:	f768 ed52 	blx	27ed90 <_stack+0x1fed90>
  3162ec:	e7e1      	b.n	3162b2 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x31e>
  3162ee:	6822      	ldr	r2, [r4, #0]
  3162f0:	2380      	movs	r3, #128
  3162f2:	1c20      	adds	r0, r4, #0
  3162f4:	58d3      	ldr	r3, [r2, r3]
  3162f6:	4798      	blx	r3
  3162f8:	f768 ed4a 	blx	27ed90 <_stack+0x1fed90>
  3162fc:	f768 eb4a 	blx	27e994 <_stack+0x1fe994>
  316300:	2301      	movs	r3, #1
  316302:	9001      	str	r0, [sp, #4]
  316304:	469b      	mov	fp, r3
  316306:	e6aa      	b.n	31605e <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0xca>
  316308:	00000584 	.word	0x00000584
  31630c:	0035dbdc 	.word	0x0035dbdc
  316310:	41900000 	.word	0x41900000
  316314:	447a0000 	.word	0x447a0000
  316318:	45610000 	.word	0x45610000
  31631c:	42480000 	.word	0x42480000
  316320:	00000564 	.word	0x00000564
  316324:	00000684 	.word	0x00000684
  316328:	00000950 	.word	0x00000950
  31632c:	00002844 	.word	0x00002844
  316330:	40400000 	.word	0x40400000
  316334:	3e999999 	.word	0x3e999999
  316338:	000179e4 	.word	0x000179e4
  31633c:	6822      	ldr	r2, [r4, #0]
  31633e:	2384      	movs	r3, #132
  316340:	1c20      	adds	r0, r4, #0
  316342:	58d3      	ldr	r3, [r2, r3]
  316344:	4798      	blx	r3
  316346:	2800      	cmp	r0, #0
  316348:	dd00      	ble.n	31634c <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x3b8>
  31634a:	e773      	b.n	316234 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a0>
  31634c:	6828      	ldr	r0, [r5, #0]
  31634e:	1c21      	adds	r1, r4, #0
  316350:	f014 f9dc 	bl	32a70c <_ZN6Player14onObjectKilledEP11LevelObject>
  316354:	e76e      	b.n	316234 <_ZN9Character20collisionWithVehicleEP7VehicleN6glitch4core8vector3dIfEE+0x2a0>
