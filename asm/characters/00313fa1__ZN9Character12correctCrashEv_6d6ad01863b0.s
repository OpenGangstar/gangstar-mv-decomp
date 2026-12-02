/* _ZN9Character12correctCrashEv
 * Character::correctCrash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70201
 * Address: 0x00313fa1  Size: 0x334
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70201
 * Status: analysis listing
 */

00313fa0 <_ZN9Character12correctCrashEv>:
  313fa0:	b5f0      	push	{r4, r5, r6, r7, lr}
  313fa2:	465f      	mov	r7, fp
  313fa4:	4656      	mov	r6, sl
  313fa6:	464d      	mov	r5, r9
  313fa8:	4644      	mov	r4, r8
  313faa:	b4f0      	push	{r4, r5, r6, r7}
  313fac:	23ab      	movs	r3, #171
  313fae:	00db      	lsls	r3, r3, #3
  313fb0:	1c04      	adds	r4, r0, #0
  313fb2:	58c0      	ldr	r0, [r0, r3]
  313fb4:	4bc0      	ldr	r3, [pc, #768]	(3142b8 <_ZN9Character12correctCrashEv+0x318>)
  313fb6:	b09d      	sub	sp, #116
  313fb8:	58e3      	ldr	r3, [r4, r3]
  313fba:	075a      	lsls	r2, r3, #29
  313fbc:	d500      	bpl.n	313fc0 <_ZN9Character12correctCrashEv+0x20>
  313fbe:	e16a      	b.n	314296 <_ZN9Character12correctCrashEv+0x2f6>
  313fc0:	21fc      	movs	r1, #252
  313fc2:	0589      	lsls	r1, r1, #22
  313fc4:	25ab      	movs	r5, #171
  313fc6:	00ed      	lsls	r5, r5, #3
  313fc8:	f031 ff12 	bl	345df0 <_ZN7Vehicle7reverseEf>
  313fcc:	5961      	ldr	r1, [r4, r5]
  313fce:	ae19      	add	r6, sp, #100
  313fd0:	1c30      	adds	r0, r6, #0
  313fd2:	680b      	ldr	r3, [r1, #0]
  313fd4:	6ddb      	ldr	r3, [r3, #92]
  313fd6:	4798      	blx	r3
  313fd8:	23a3      	movs	r3, #163
  313fda:	00db      	lsls	r3, r3, #3
  313fdc:	58e0      	ldr	r0, [r4, r3]
  313fde:	6871      	ldr	r1, [r6, #4]
  313fe0:	f76a ec60 	blx	27e8a4 <_stack+0x1fe8a4>
  313fe4:	4bb5      	ldr	r3, [pc, #724]	(3142bc <_ZN9Character12correctCrashEv+0x31c>)
  313fe6:	68b1      	ldr	r1, [r6, #8]
  313fe8:	4680      	mov	r8, r0
  313fea:	58e0      	ldr	r0, [r4, r3]
  313fec:	f76a ec5a 	blx	27e8a4 <_stack+0x1fe8a4>
  313ff0:	4bb3      	ldr	r3, [pc, #716]	(3142c0 <_ZN9Character12correctCrashEv+0x320>)
  313ff2:	1c07      	adds	r7, r0, #0
  313ff4:	9919      	ldr	r1, [sp, #100]
  313ff6:	58e0      	ldr	r0, [r4, r3]
  313ff8:	f76a ec54 	blx	27e8a4 <_stack+0x1fe8a4>
  313ffc:	ae16      	add	r6, sp, #88
  313ffe:	4643      	mov	r3, r8
  314000:	6073      	str	r3, [r6, #4]
  314002:	a913      	add	r1, sp, #76
  314004:	2300      	movs	r3, #0
  314006:	60b7      	str	r7, [r6, #8]
  314008:	604b      	str	r3, [r1, #4]
  31400a:	608b      	str	r3, [r1, #8]
  31400c:	9016      	str	r0, [sp, #88]
  31400e:	1c30      	adds	r0, r6, #0
  314010:	9313      	str	r3, [sp, #76]
  314012:	f7ff fdb7 	bl	313b84 <_ZN6glitch4core8vector3dIfE10rotateXYByEdRKS2_.clone.4>
  314016:	5961      	ldr	r1, [r4, r5]
  314018:	af10      	add	r7, sp, #64
  31401a:	1c38      	adds	r0, r7, #0
  31401c:	680b      	ldr	r3, [r1, #0]
  31401e:	6e9b      	ldr	r3, [r3, #104]
  314020:	4798      	blx	r3
  314022:	9910      	ldr	r1, [sp, #64]
  314024:	9816      	ldr	r0, [sp, #88]
  314026:	f76b e8b2 	blx	27f18c <_stack+0x1ff18c>
  31402a:	6879      	ldr	r1, [r7, #4]
  31402c:	4680      	mov	r8, r0
  31402e:	6870      	ldr	r0, [r6, #4]
  314030:	f76b e8ac 	blx	27f18c <_stack+0x1ff18c>
  314034:	1c01      	adds	r1, r0, #0
  314036:	4640      	mov	r0, r8
  314038:	f76a efd0 	blx	27efdc <_stack+0x1fefdc>
  31403c:	68b9      	ldr	r1, [r7, #8]
  31403e:	4680      	mov	r8, r0
  314040:	68b0      	ldr	r0, [r6, #8]
  314042:	f76b e8a4 	blx	27f18c <_stack+0x1ff18c>
  314046:	1c01      	adds	r1, r0, #0
  314048:	4640      	mov	r0, r8
  31404a:	f76a efc8 	blx	27efdc <_stack+0x1fefdc>
  31404e:	5961      	ldr	r1, [r4, r5]
  314050:	ae0d      	add	r6, sp, #52
  314052:	4683      	mov	fp, r0
  314054:	680b      	ldr	r3, [r1, #0]
  314056:	1c30      	adds	r0, r6, #0
  314058:	6ddb      	ldr	r3, [r3, #92]
  31405a:	4798      	blx	r3
  31405c:	23a4      	movs	r3, #164
  31405e:	00db      	lsls	r3, r3, #3
  314060:	58e0      	ldr	r0, [r4, r3]
  314062:	990d      	ldr	r1, [sp, #52]
  314064:	f76a ec1e 	blx	27e8a4 <_stack+0x1fe8a4>
  314068:	4b96      	ldr	r3, [pc, #600]	(3142c4 <_ZN9Character12correctCrashEv+0x324>)
  31406a:	4680      	mov	r8, r0
  31406c:	6871      	ldr	r1, [r6, #4]
  31406e:	58e0      	ldr	r0, [r4, r3]
  314070:	f76a ec18 	blx	27e8a4 <_stack+0x1fe8a4>
  314074:	23a5      	movs	r3, #165
  314076:	00db      	lsls	r3, r3, #3
  314078:	4682      	mov	sl, r0
  31407a:	68b1      	ldr	r1, [r6, #8]
  31407c:	58e0      	ldr	r0, [r4, r3]
  31407e:	f76a ec12 	blx	27e8a4 <_stack+0x1fe8a4>
  314082:	5961      	ldr	r1, [r4, r5]
  314084:	ae0a      	add	r6, sp, #40
  314086:	1c07      	adds	r7, r0, #0
  314088:	680b      	ldr	r3, [r1, #0]
  31408a:	1c30      	adds	r0, r6, #0
  31408c:	6e9b      	ldr	r3, [r3, #104]
  31408e:	4798      	blx	r3
  314090:	990a      	ldr	r1, [sp, #40]
  314092:	2280      	movs	r2, #128
  314094:	0612      	lsls	r2, r2, #24
  314096:	1889      	adds	r1, r1, r2
  314098:	4640      	mov	r0, r8
  31409a:	f76b e878 	blx	27f18c <_stack+0x1ff18c>
  31409e:	6871      	ldr	r1, [r6, #4]
  3140a0:	2380      	movs	r3, #128
  3140a2:	061b      	lsls	r3, r3, #24
  3140a4:	18c9      	adds	r1, r1, r3
  3140a6:	4681      	mov	r9, r0
  3140a8:	4650      	mov	r0, sl
  3140aa:	f76b e870 	blx	27f18c <_stack+0x1ff18c>
  3140ae:	1c01      	adds	r1, r0, #0
  3140b0:	4648      	mov	r0, r9
  3140b2:	f76a ef94 	blx	27efdc <_stack+0x1fefdc>
  3140b6:	68b1      	ldr	r1, [r6, #8]
  3140b8:	2280      	movs	r2, #128
  3140ba:	0612      	lsls	r2, r2, #24
  3140bc:	1889      	adds	r1, r1, r2
  3140be:	4681      	mov	r9, r0
  3140c0:	1c38      	adds	r0, r7, #0
  3140c2:	f76b e864 	blx	27f18c <_stack+0x1ff18c>
  3140c6:	1c01      	adds	r1, r0, #0
  3140c8:	4648      	mov	r0, r9
  3140ca:	f76a ef88 	blx	27efdc <_stack+0x1fefdc>
  3140ce:	4641      	mov	r1, r8
  3140d0:	4681      	mov	r9, r0
  3140d2:	4640      	mov	r0, r8
  3140d4:	f76b e85a 	blx	27f18c <_stack+0x1ff18c>
  3140d8:	4651      	mov	r1, sl
  3140da:	1c06      	adds	r6, r0, #0
  3140dc:	4650      	mov	r0, sl
  3140de:	f76b e856 	blx	27f18c <_stack+0x1ff18c>
  3140e2:	1c01      	adds	r1, r0, #0
  3140e4:	1c30      	adds	r0, r6, #0
  3140e6:	f76a ef7a 	blx	27efdc <_stack+0x1fefdc>
  3140ea:	1c39      	adds	r1, r7, #0
  3140ec:	1c06      	adds	r6, r0, #0
  3140ee:	1c38      	adds	r0, r7, #0
  3140f0:	f76b e84c 	blx	27f18c <_stack+0x1ff18c>
  3140f4:	1c01      	adds	r1, r0, #0
  3140f6:	1c30      	adds	r0, r6, #0
  3140f8:	f76a ef70 	blx	27efdc <_stack+0x1fefdc>
  3140fc:	f76a edee 	blx	27ecdc <_stack+0x1fecdc>
  314100:	9000      	str	r0, [sp, #0]
  314102:	9101      	str	r1, [sp, #4]
  314104:	f76a eb14 	blx	27e730 <_stack+0x1fe730>
  314108:	9002      	str	r0, [sp, #8]
  31410a:	9103      	str	r1, [sp, #12]
  31410c:	5961      	ldr	r1, [r4, r5]
  31410e:	ad07      	add	r5, sp, #28
  314110:	1c28      	adds	r0, r5, #0
  314112:	680b      	ldr	r3, [r1, #0]
  314114:	6e9b      	ldr	r3, [r3, #104]
  314116:	4798      	blx	r3
  314118:	9907      	ldr	r1, [sp, #28]
  31411a:	686e      	ldr	r6, [r5, #4]
  31411c:	68ad      	ldr	r5, [r5, #8]
  31411e:	1c08      	adds	r0, r1, #0
  314120:	f76b e834 	blx	27f18c <_stack+0x1ff18c>
  314124:	1c31      	adds	r1, r6, #0
  314126:	1c07      	adds	r7, r0, #0
  314128:	1c30      	adds	r0, r6, #0
  31412a:	f76b e830 	blx	27f18c <_stack+0x1ff18c>
  31412e:	1c01      	adds	r1, r0, #0
  314130:	1c38      	adds	r0, r7, #0
  314132:	f76a ef54 	blx	27efdc <_stack+0x1fefdc>
  314136:	1c29      	adds	r1, r5, #0
  314138:	1c06      	adds	r6, r0, #0
  31413a:	1c28      	adds	r0, r5, #0
  31413c:	f76b e826 	blx	27f18c <_stack+0x1ff18c>
  314140:	1c01      	adds	r1, r0, #0
  314142:	1c30      	adds	r0, r6, #0
  314144:	f76a ef4a 	blx	27efdc <_stack+0x1fefdc>
  314148:	f76a edc8 	blx	27ecdc <_stack+0x1fecdc>
  31414c:	f76a eaf0 	blx	27e730 <_stack+0x1fe730>
  314150:	f76a ed28 	blx	27eba4 <_stack+0x1feba4>
  314154:	2380      	movs	r3, #128
  314156:	061b      	lsls	r3, r3, #24
  314158:	18c5      	adds	r5, r0, r3
  31415a:	9802      	ldr	r0, [sp, #8]
  31415c:	9903      	ldr	r1, [sp, #12]
  31415e:	f76a ed22 	blx	27eba4 <_stack+0x1feba4>
  314162:	1c01      	adds	r1, r0, #0
  314164:	1c28      	adds	r0, r5, #0
  314166:	f76b e812 	blx	27f18c <_stack+0x1ff18c>
  31416a:	1c01      	adds	r1, r0, #0
  31416c:	4648      	mov	r0, r9
  31416e:	f76a efa2 	blx	27f0b4 <_stack+0x1ff0b4>
  314172:	4955      	ldr	r1, [pc, #340]	(3142c8 <_ZN9Character12correctCrashEv+0x328>)
  314174:	1c05      	adds	r5, r0, #0
  314176:	f76a ed34 	blx	27ebe0 <_stack+0x1febe0>
  31417a:	2800      	cmp	r0, #0
  31417c:	d029      	beq.n	3141d2 <_ZN9Character12correctCrashEv+0x232>
  31417e:	4d52      	ldr	r5, [pc, #328]	(3142c8 <_ZN9Character12correctCrashEv+0x328>)
  314180:	1c28      	adds	r0, r5, #0
  314182:	f76a eba8 	blx	27e8d4 <_stack+0x1fe8d4>
  314186:	4b4b      	ldr	r3, [pc, #300]	(3142b4 <_ZN9Character12correctCrashEv+0x314>)
  314188:	4a49      	ldr	r2, [pc, #292]	(3142b0 <_ZN9Character12correctCrashEv+0x310>)
  31418a:	4680      	mov	r8, r0
  31418c:	9800      	ldr	r0, [sp, #0]
  31418e:	9901      	ldr	r1, [sp, #4]
  314190:	f76a ed38 	blx	27ec04 <_stack+0x1fec04>
  314194:	2800      	cmp	r0, #0
  314196:	d001      	beq.n	31419c <_ZN9Character12correctCrashEv+0x1fc>
  314198:	2200      	movs	r2, #0
  31419a:	4690      	mov	r8, r2
  31419c:	4658      	mov	r0, fp
  31419e:	2100      	movs	r1, #0
  3141a0:	f76a eb4a 	blx	27e838 <_stack+0x1fe838>
  3141a4:	2800      	cmp	r0, #0
  3141a6:	d01e      	beq.n	3141e6 <_ZN9Character12correctCrashEv+0x246>
  3141a8:	2393      	movs	r3, #147
  3141aa:	00db      	lsls	r3, r3, #3
  3141ac:	58e2      	ldr	r2, [r4, r3]
  3141ae:	2a02      	cmp	r2, #2
  3141b0:	d100      	bne.n	3141b4 <_ZN9Character12correctCrashEv+0x214>
  3141b2:	e073      	b.n	31429c <_ZN9Character12correctCrashEv+0x2fc>
  3141b4:	4253      	negs	r3, r2
  3141b6:	4153      	adcs	r3, r2
  3141b8:	469a      	mov	sl, r3
  3141ba:	23ab      	movs	r3, #171
  3141bc:	00db      	lsls	r3, r3, #3
  3141be:	58e0      	ldr	r0, [r4, r3]
  3141c0:	2388      	movs	r3, #136
  3141c2:	005b      	lsls	r3, r3, #1
  3141c4:	6802      	ldr	r2, [r0, #0]
  3141c6:	2100      	movs	r1, #0
  3141c8:	58d3      	ldr	r3, [r2, r3]
  3141ca:	22fe      	movs	r2, #254
  3141cc:	0592      	lsls	r2, r2, #22
  3141ce:	4798      	blx	r3
  3141d0:	e01d      	b.n	31420e <_ZN9Character12correctCrashEv+0x26e>
  3141d2:	21fe      	movs	r1, #254
  3141d4:	1c28      	adds	r0, r5, #0
  3141d6:	0589      	lsls	r1, r1, #22
  3141d8:	f76a ed02 	blx	27ebe0 <_stack+0x1febe0>
  3141dc:	2800      	cmp	r0, #0
  3141de:	d1cf      	bne.n	314180 <_ZN9Character12correctCrashEv+0x1e0>
  3141e0:	25fe      	movs	r5, #254
  3141e2:	05ad      	lsls	r5, r5, #22
  3141e4:	e7cc      	b.n	314180 <_ZN9Character12correctCrashEv+0x1e0>
  3141e6:	2393      	movs	r3, #147
  3141e8:	00db      	lsls	r3, r3, #3
  3141ea:	58e2      	ldr	r2, [r4, r3]
  3141ec:	2a02      	cmp	r2, #2
  3141ee:	d05a      	beq.n	3142a6 <_ZN9Character12correctCrashEv+0x306>
  3141f0:	3a01      	subs	r2, #1
  3141f2:	4253      	negs	r3, r2
  3141f4:	4153      	adcs	r3, r2
  3141f6:	469a      	mov	sl, r3
  3141f8:	23ab      	movs	r3, #171
  3141fa:	00db      	lsls	r3, r3, #3
  3141fc:	58e0      	ldr	r0, [r4, r3]
  3141fe:	2388      	movs	r3, #136
  314200:	005b      	lsls	r3, r3, #1
  314202:	6802      	ldr	r2, [r0, #0]
  314204:	2101      	movs	r1, #1
  314206:	58d3      	ldr	r3, [r2, r3]
  314208:	22fe      	movs	r2, #254
  31420a:	0592      	lsls	r2, r2, #22
  31420c:	4798      	blx	r3
  31420e:	23ab      	movs	r3, #171
  314210:	00db      	lsls	r3, r3, #3
  314212:	58e6      	ldr	r6, [r4, r3]
  314214:	6823      	ldr	r3, [r4, #0]
  314216:	ad04      	add	r5, sp, #16
  314218:	1c28      	adds	r0, r5, #0
  31421a:	6e9b      	ldr	r3, [r3, #104]
  31421c:	1c21      	adds	r1, r4, #0
  31421e:	4798      	blx	r3
  314220:	23cc      	movs	r3, #204
  314222:	005b      	lsls	r3, r3, #1
  314224:	58f0      	ldr	r0, [r6, r3]
  314226:	9904      	ldr	r1, [sp, #16]
  314228:	f76a efb0 	blx	27f18c <_stack+0x1ff18c>
  31422c:	23ce      	movs	r3, #206
  31422e:	005b      	lsls	r3, r3, #1
  314230:	1c07      	adds	r7, r0, #0
  314232:	6869      	ldr	r1, [r5, #4]
  314234:	58f0      	ldr	r0, [r6, r3]
  314236:	f76a efaa 	blx	27f18c <_stack+0x1ff18c>
  31423a:	1c01      	adds	r1, r0, #0
  31423c:	1c38      	adds	r0, r7, #0
  31423e:	f76a eece 	blx	27efdc <_stack+0x1fefdc>
  314242:	23d0      	movs	r3, #208
  314244:	005b      	lsls	r3, r3, #1
  314246:	1c07      	adds	r7, r0, #0
  314248:	68a9      	ldr	r1, [r5, #8]
  31424a:	58f0      	ldr	r0, [r6, r3]
  31424c:	f76a ef9e 	blx	27f18c <_stack+0x1ff18c>
  314250:	1c01      	adds	r1, r0, #0
  314252:	1c38      	adds	r0, r7, #0
  314254:	f76a eec2 	blx	27efdc <_stack+0x1fefdc>
  314258:	2100      	movs	r1, #0
  31425a:	f76a ecc2 	blx	27ebe0 <_stack+0x1febe0>
  31425e:	2800      	cmp	r0, #0
  314260:	d00f      	beq.n	314282 <_ZN9Character12correctCrashEv+0x2e2>
  314262:	23ab      	movs	r3, #171
  314264:	00db      	lsls	r3, r3, #3
  314266:	58e2      	ldr	r2, [r4, r3]
  314268:	23c0      	movs	r3, #192
  31426a:	005b      	lsls	r3, r3, #1
  31426c:	58d0      	ldr	r0, [r2, r3]
  31426e:	4917      	ldr	r1, [pc, #92]	(3142cc <_ZN9Character12correctCrashEv+0x32c>)
  314270:	4001      	ands	r1, r0
  314272:	50d1      	str	r1, [r2, r3]
  314274:	b01d      	add	sp, #116
  314276:	bc3c      	pop	{r2, r3, r4, r5}
  314278:	4690      	mov	r8, r2
  31427a:	4699      	mov	r9, r3
  31427c:	46a2      	mov	sl, r4
  31427e:	46ab      	mov	fp, r5
  314280:	bdf0      	pop	{r4, r5, r6, r7, pc}
  314282:	4640      	mov	r0, r8
  314284:	4912      	ldr	r1, [pc, #72]	(3142d0 <_ZN9Character12correctCrashEv+0x330>)
  314286:	f76a ecac 	blx	27ebe0 <_stack+0x1febe0>
  31428a:	2800      	cmp	r0, #0
  31428c:	d1e9      	bne.n	314262 <_ZN9Character12correctCrashEv+0x2c2>
  31428e:	4652      	mov	r2, sl
  314290:	2a00      	cmp	r2, #0
  314292:	d0ef      	beq.n	314274 <_ZN9Character12correctCrashEv+0x2d4>
  314294:	e7e5      	b.n	314262 <_ZN9Character12correctCrashEv+0x2c2>
  314296:	21fe      	movs	r1, #254
  314298:	0589      	lsls	r1, r1, #22
  31429a:	e693      	b.n	313fc4 <_ZN9Character12correctCrashEv+0x24>
  31429c:	2201      	movs	r2, #1
  31429e:	50e2      	str	r2, [r4, r3]
  3142a0:	2300      	movs	r3, #0
  3142a2:	469a      	mov	sl, r3
  3142a4:	e789      	b.n	3141ba <_ZN9Character12correctCrashEv+0x21a>
  3142a6:	2200      	movs	r2, #0
  3142a8:	50e2      	str	r2, [r4, r3]
  3142aa:	4692      	mov	sl, r2
  3142ac:	e7a4      	b.n	3141f8 <_ZN9Character12correctCrashEv+0x258>
  3142ae:	46c0      	nop			(mov r8, r8)
  3142b0:	9999999a 	.word	0x9999999a
  3142b4:	3fb99999 	.word	0x3fb99999
  3142b8:	00000584 	.word	0x00000584
  3142bc:	0000051c 	.word	0x0000051c
  3142c0:	00000514 	.word	0x00000514
  3142c4:	00000524 	.word	0x00000524
  3142c8:	bf800000 	.word	0xbf800000
  3142cc:	fff7ffff 	.word	0xfff7ffff
  3142d0:	3e4ccccd 	.word	0x3e4ccccd
