/* _ZN4Boat4stepEv
 * Boat::step()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65747
 * Address: 0x00336f79  Size: 0x4f8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65747
 * Status: analysis listing
 */

00336f78 <_ZN4Boat4stepEv>:
  336f78:	b5f0      	push	{r4, r5, r6, r7, lr}
  336f7a:	465f      	mov	r7, fp
  336f7c:	4656      	mov	r6, sl
  336f7e:	464d      	mov	r5, r9
  336f80:	4644      	mov	r4, r8
  336f82:	b4f0      	push	{r4, r5, r6, r7}
  336f84:	4de6      	ldr	r5, [pc, #920]	(337320 <_ZN4Boat4stepEv+0x3a8>)
  336f86:	b0b1      	sub	sp, #196
  336f88:	1c04      	adds	r4, r0, #0
  336f8a:	447d      	add	r5, pc
  336f8c:	f768 fbc8 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  336f90:	2800      	cmp	r0, #0
  336f92:	d100      	bne.n	336f96 <_ZN4Boat4stepEv+0x1e>
  336f94:	e1d8      	b.n	337348 <_ZN4Boat4stepEv+0x3d0>
  336f96:	23a0      	movs	r3, #160
  336f98:	009b      	lsls	r3, r3, #2
  336f9a:	58e0      	ldr	r0, [r4, r3]
  336f9c:	2800      	cmp	r0, #0
  336f9e:	d00b      	beq.n	336fb8 <_ZN4Boat4stepEv+0x40>
  336fa0:	f7d5 fa66 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  336fa4:	2800      	cmp	r0, #0
  336fa6:	d007      	beq.n	336fb8 <_ZN4Boat4stepEv+0x40>
  336fa8:	6822      	ldr	r2, [r4, #0]
  336faa:	23b6      	movs	r3, #182
  336fac:	005b      	lsls	r3, r3, #1
  336fae:	58d3      	ldr	r3, [r2, r3]
  336fb0:	1c20      	adds	r0, r4, #0
  336fb2:	2101      	movs	r1, #1
  336fb4:	22c0      	movs	r2, #192
  336fb6:	4798      	blx	r3
  336fb8:	23c0      	movs	r3, #192
  336fba:	005b      	lsls	r3, r3, #1
  336fbc:	58e2      	ldr	r2, [r4, r3]
  336fbe:	210f      	movs	r1, #15
  336fc0:	438a      	bics	r2, r1
  336fc2:	50e2      	str	r2, [r4, r3]
  336fc4:	23ba      	movs	r3, #186
  336fc6:	005b      	lsls	r3, r3, #1
  336fc8:	2200      	movs	r2, #0
  336fca:	54e2      	strb	r2, [r4, r3]
  336fcc:	219a      	movs	r1, #154
  336fce:	23bc      	movs	r3, #188
  336fd0:	2200      	movs	r2, #0
  336fd2:	0049      	lsls	r1, r1, #1
  336fd4:	005b      	lsls	r3, r3, #1
  336fd6:	50e2      	str	r2, [r4, r3]
  336fd8:	4692      	mov	sl, r2
  336fda:	5862      	ldr	r2, [r4, r1]
  336fdc:	2394      	movs	r3, #148
  336fde:	005b      	lsls	r3, r3, #1
  336fe0:	50e2      	str	r2, [r4, r3]
  336fe2:	229c      	movs	r2, #156
  336fe4:	0052      	lsls	r2, r2, #1
  336fe6:	58a0      	ldr	r0, [r4, r2]
  336fe8:	2396      	movs	r3, #150
  336fea:	005b      	lsls	r3, r3, #1
  336fec:	50e0      	str	r0, [r4, r3]
  336fee:	239e      	movs	r3, #158
  336ff0:	005b      	lsls	r3, r3, #1
  336ff2:	58e6      	ldr	r6, [r4, r3]
  336ff4:	2098      	movs	r0, #152
  336ff6:	0040      	lsls	r0, r0, #1
  336ff8:	5026      	str	r6, [r4, r0]
  336ffa:	2094      	movs	r0, #148
  336ffc:	0080      	lsls	r0, r0, #2
  336ffe:	5820      	ldr	r0, [r4, r0]
  337000:	6823      	ldr	r3, [r4, #0]
  337002:	ae2d      	add	r6, sp, #180
  337004:	6c07      	ldr	r7, [r0, #64]
  337006:	6c40      	ldr	r0, [r0, #68]
  337008:	5067      	str	r7, [r4, r1]
  33700a:	50a0      	str	r0, [r4, r2]
  33700c:	6ddb      	ldr	r3, [r3, #92]
  33700e:	1c30      	adds	r0, r6, #0
  337010:	1c21      	adds	r1, r4, #0
  337012:	4798      	blx	r3
  337014:	23a8      	movs	r3, #168
  337016:	009b      	lsls	r3, r3, #2
  337018:	58e7      	ldr	r7, [r4, r3]
  33701a:	1c38      	adds	r0, r7, #0
  33701c:	f747 ee5e 	blx	27ecdc <_stack+0x1fecdc>
  337020:	4bbe      	ldr	r3, [pc, #760]	(33731c <_ZN4Boat4stepEv+0x3a4>)
  337022:	4abd      	ldr	r2, [pc, #756]	(337318 <_ZN4Boat4stepEv+0x3a0>)
  337024:	f747 ef44 	blx	27eeb0 <_stack+0x1feeb0>
  337028:	f747 edbc 	blx	27eba4 <_stack+0x1feba4>
  33702c:	23f5      	movs	r3, #245
  33702e:	009b      	lsls	r3, r3, #2
  337030:	4680      	mov	r8, r0
  337032:	4641      	mov	r1, r8
  337034:	58e0      	ldr	r0, [r4, r3]
  337036:	f747 ec36 	blx	27e8a4 <_stack+0x1fe8a4>
  33703a:	4641      	mov	r1, r8
  33703c:	4681      	mov	r9, r0
  33703e:	1c38      	adds	r0, r7, #0
  337040:	f747 ec30 	blx	27e8a4 <_stack+0x1fe8a4>
  337044:	1c01      	adds	r1, r0, #0
  337046:	4648      	mov	r0, r9
  337048:	f748 e834 	blx	27f0b4 <_stack+0x1ff0b4>
  33704c:	69a3      	ldr	r3, [r4, #24]
  33704e:	4680      	mov	r8, r0
  337050:	6b1b      	ldr	r3, [r3, #48]
  337052:	881f      	ldrh	r7, [r3, #0]
  337054:	4bb3      	ldr	r3, [pc, #716]	(337324 <_ZN4Boat4stepEv+0x3ac>)
  337056:	58eb      	ldr	r3, [r5, r3]
  337058:	681b      	ldr	r3, [r3, #0]
  33705a:	1aff      	subs	r7, r7, r3
  33705c:	427b      	negs	r3, r7
  33705e:	415f      	adcs	r7, r3
  337060:	2385      	movs	r3, #133
  337062:	00db      	lsls	r3, r3, #3
  337064:	58e3      	ldr	r3, [r4, r3]
  337066:	2b00      	cmp	r3, #0
  337068:	d030      	beq.n	3370cc <_ZN4Boat4stepEv+0x154>
  33706a:	2586      	movs	r5, #134
  33706c:	00ed      	lsls	r5, r5, #3
  33706e:	5960      	ldr	r0, [r4, r5]
  337070:	2101      	movs	r1, #1
  337072:	6803      	ldr	r3, [r0, #0]
  337074:	6c9b      	ldr	r3, [r3, #72]
  337076:	4798      	blx	r3
  337078:	5960      	ldr	r0, [r4, r5]
  33707a:	f0b2 fa3b 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  33707e:	6803      	ldr	r3, [r0, #0]
  337080:	6898      	ldr	r0, [r3, #8]
  337082:	6803      	ldr	r3, [r0, #0]
  337084:	6c5b      	ldr	r3, [r3, #68]
  337086:	4798      	blx	r3
  337088:	1e05      	subs	r5, r0, #0
  33708a:	d01f      	beq.n	3370cc <_ZN4Boat4stepEv+0x154>
  33708c:	68b0      	ldr	r0, [r6, #8]
  33708e:	4651      	mov	r1, sl
  337090:	f747 eda6 	blx	27ebe0 <_stack+0x1febe0>
  337094:	2800      	cmp	r0, #0
  337096:	d008      	beq.n	3370aa <_ZN4Boat4stepEv+0x132>
  337098:	4648      	mov	r0, r9
  33709a:	4651      	mov	r1, sl
  33709c:	f747 ebcc 	blx	27e838 <_stack+0x1fe838>
  3370a0:	2800      	cmp	r0, #0
  3370a2:	d002      	beq.n	3370aa <_ZN4Boat4stepEv+0x132>
  3370a4:	2f00      	cmp	r7, #0
  3370a6:	d000      	beq.n	3370aa <_ZN4Boat4stepEv+0x132>
  3370a8:	e1c9      	b.n	33743e <_ZN4Boat4stepEv+0x4c6>
  3370aa:	682b      	ldr	r3, [r5, #0]
  3370ac:	6929      	ldr	r1, [r5, #16]
  3370ae:	1c28      	adds	r0, r5, #0
  3370b0:	68db      	ldr	r3, [r3, #12]
  3370b2:	4798      	blx	r3
  3370b4:	2386      	movs	r3, #134
  3370b6:	00db      	lsls	r3, r3, #3
  3370b8:	58e0      	ldr	r0, [r4, r3]
  3370ba:	f0b2 fa1b 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3370be:	6803      	ldr	r3, [r0, #0]
  3370c0:	2100      	movs	r1, #0
  3370c2:	2200      	movs	r2, #0
  3370c4:	6898      	ldr	r0, [r3, #8]
  3370c6:	6803      	ldr	r3, [r0, #0]
  3370c8:	691b      	ldr	r3, [r3, #16]
  3370ca:	4798      	blx	r3
  3370cc:	4b96      	ldr	r3, [pc, #600]	(337328 <_ZN4Boat4stepEv+0x3b0>)
  3370ce:	58e3      	ldr	r3, [r4, r3]
  3370d0:	2b00      	cmp	r3, #0
  3370d2:	d023      	beq.n	33711c <_ZN4Boat4stepEv+0x1a4>
  3370d4:	4d95      	ldr	r5, [pc, #596]	(33732c <_ZN4Boat4stepEv+0x3b4>)
  3370d6:	2101      	movs	r1, #1
  3370d8:	5960      	ldr	r0, [r4, r5]
  3370da:	6803      	ldr	r3, [r0, #0]
  3370dc:	6c9b      	ldr	r3, [r3, #72]
  3370de:	4798      	blx	r3
  3370e0:	5960      	ldr	r0, [r4, r5]
  3370e2:	f0b2 fa07 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  3370e6:	6803      	ldr	r3, [r0, #0]
  3370e8:	6898      	ldr	r0, [r3, #8]
  3370ea:	6803      	ldr	r3, [r0, #0]
  3370ec:	6c5b      	ldr	r3, [r3, #68]
  3370ee:	4798      	blx	r3
  3370f0:	1e05      	subs	r5, r0, #0
  3370f2:	d013      	beq.n	33711c <_ZN4Boat4stepEv+0x1a4>
  3370f4:	68b0      	ldr	r0, [r6, #8]
  3370f6:	2100      	movs	r1, #0
  3370f8:	f747 ed72 	blx	27ebe0 <_stack+0x1febe0>
  3370fc:	2800      	cmp	r0, #0
  3370fe:	d008      	beq.n	337112 <_ZN4Boat4stepEv+0x19a>
  337100:	4648      	mov	r0, r9
  337102:	2100      	movs	r1, #0
  337104:	f747 eb98 	blx	27e838 <_stack+0x1fe838>
  337108:	2800      	cmp	r0, #0
  33710a:	d002      	beq.n	337112 <_ZN4Boat4stepEv+0x19a>
  33710c:	2f00      	cmp	r7, #0
  33710e:	d000      	beq.n	337112 <_ZN4Boat4stepEv+0x19a>
  337110:	e181      	b.n	337416 <_ZN4Boat4stepEv+0x49e>
  337112:	682b      	ldr	r3, [r5, #0]
  337114:	6929      	ldr	r1, [r5, #16]
  337116:	1c28      	adds	r0, r5, #0
  337118:	68db      	ldr	r3, [r3, #12]
  33711a:	4798      	blx	r3
  33711c:	1c20      	adds	r0, r4, #0
  33711e:	f7ff fc51 	bl	3369c4 <_ZN4Boat17_updateWaterSoundEv>
  337122:	2394      	movs	r3, #148
  337124:	009b      	lsls	r3, r3, #2
  337126:	58e3      	ldr	r3, [r4, r3]
  337128:	4981      	ldr	r1, [pc, #516]	(337330 <_ZN4Boat4stepEv+0x3b8>)
  33712a:	6b98      	ldr	r0, [r3, #56]
  33712c:	f748 e82e 	blx	27f18c <_stack+0x1ff18c>
  337130:	4980      	ldr	r1, [pc, #512]	(337334 <_ZN4Boat4stepEv+0x3bc>)
  337132:	67a0      	str	r0, [r4, #120]
  337134:	f748 e82a 	blx	27f18c <_stack+0x1ff18c>
  337138:	1c01      	adds	r1, r0, #0
  33713a:	1c20      	adds	r0, r4, #0
  33713c:	f011 f9ca 	bl	3484d4 <_ZN7Vehicle7_setYawEf>
  337140:	4b7d      	ldr	r3, [pc, #500]	(337338 <_ZN4Boat4stepEv+0x3c0>)
  337142:	5ce3      	ldrb	r3, [r4, r3]
  337144:	2b00      	cmp	r3, #0
  337146:	d100      	bne.n	33714a <_ZN4Boat4stepEv+0x1d2>
  337148:	e110      	b.n	33736c <_ZN4Boat4stepEv+0x3f4>
  33714a:	2384      	movs	r3, #132
  33714c:	58e3      	ldr	r3, [r4, r3]
  33714e:	2b00      	cmp	r3, #0
  337150:	dd63      	ble.n	33721a <_ZN4Boat4stepEv+0x2a2>
  337152:	2700      	movs	r7, #0
  337154:	ab24      	add	r3, sp, #144
  337156:	46b9      	mov	r9, r7
  337158:	4698      	mov	r8, r3
  33715a:	2288      	movs	r2, #136
  33715c:	58a2      	ldr	r2, [r4, r2]
  33715e:	23fc      	movs	r3, #252
  337160:	58e0      	ldr	r0, [r4, r3]
  337162:	19d5      	adds	r5, r2, r7
  337164:	4693      	mov	fp, r2
  337166:	f747 eb5c 	blx	27e820 <_stack+0x1fe820>
  33716a:	6aa9      	ldr	r1, [r5, #40]
  33716c:	4682      	mov	sl, r0
  33716e:	f747 ef36 	blx	27efdc <_stack+0x1fefdc>
  337172:	2100      	movs	r1, #0
  337174:	1c06      	adds	r6, r0, #0
  337176:	69a8      	ldr	r0, [r5, #24]
  337178:	f747 ef30 	blx	27efdc <_stack+0x1fefdc>
  33717c:	9001      	str	r0, [sp, #4]
  33717e:	69e8      	ldr	r0, [r5, #28]
  337180:	2100      	movs	r1, #0
  337182:	f747 ef2c 	blx	27efdc <_stack+0x1fefdc>
  337186:	9002      	str	r0, [sp, #8]
  337188:	6a29      	ldr	r1, [r5, #32]
  33718a:	1c30      	adds	r0, r6, #0
  33718c:	f747 ef26 	blx	27efdc <_stack+0x1fefdc>
  337190:	1c3e      	adds	r6, r7, #0
  337192:	3648      	adds	r6, #72
  337194:	445e      	add	r6, fp
  337196:	9003      	str	r0, [sp, #12]
  337198:	6ab1      	ldr	r1, [r6, #40]
  33719a:	4650      	mov	r0, sl
  33719c:	f747 ef1e 	blx	27efdc <_stack+0x1fefdc>
  3371a0:	682d      	ldr	r5, [r5, #0]
  3371a2:	22a4      	movs	r2, #164
  3371a4:	4682      	mov	sl, r0
  3371a6:	682b      	ldr	r3, [r5, #0]
  3371a8:	2100      	movs	r1, #0
  3371aa:	3790      	adds	r7, #144
  3371ac:	589b      	ldr	r3, [r3, r2]
  3371ae:	9300      	str	r3, [sp, #0]
  3371b0:	69f0      	ldr	r0, [r6, #28]
  3371b2:	f747 ef14 	blx	27efdc <_stack+0x1fefdc>
  3371b6:	1c01      	adds	r1, r0, #0
  3371b8:	9802      	ldr	r0, [sp, #8]
  3371ba:	f747 ef10 	blx	27efdc <_stack+0x1fefdc>
  3371be:	21fc      	movs	r1, #252
  3371c0:	0589      	lsls	r1, r1, #22
  3371c2:	f747 efe4 	blx	27f18c <_stack+0x1ff18c>
  3371c6:	6a31      	ldr	r1, [r6, #32]
  3371c8:	4683      	mov	fp, r0
  3371ca:	4650      	mov	r0, sl
  3371cc:	f747 ef06 	blx	27efdc <_stack+0x1fefdc>
  3371d0:	1c01      	adds	r1, r0, #0
  3371d2:	9803      	ldr	r0, [sp, #12]
  3371d4:	f747 ef02 	blx	27efdc <_stack+0x1fefdc>
  3371d8:	21fc      	movs	r1, #252
  3371da:	0589      	lsls	r1, r1, #22
  3371dc:	f747 efd6 	blx	27f18c <_stack+0x1ff18c>
  3371e0:	2100      	movs	r1, #0
  3371e2:	4682      	mov	sl, r0
  3371e4:	69b0      	ldr	r0, [r6, #24]
  3371e6:	f747 eefa 	blx	27efdc <_stack+0x1fefdc>
  3371ea:	1c01      	adds	r1, r0, #0
  3371ec:	9801      	ldr	r0, [sp, #4]
  3371ee:	f747 eef6 	blx	27efdc <_stack+0x1fefdc>
  3371f2:	21fc      	movs	r1, #252
  3371f4:	0589      	lsls	r1, r1, #22
  3371f6:	f747 efca 	blx	27f18c <_stack+0x1ff18c>
  3371fa:	4643      	mov	r3, r8
  3371fc:	465a      	mov	r2, fp
  3371fe:	605a      	str	r2, [r3, #4]
  337200:	4652      	mov	r2, sl
  337202:	6018      	str	r0, [r3, #0]
  337204:	4641      	mov	r1, r8
  337206:	609a      	str	r2, [r3, #8]
  337208:	1c28      	adds	r0, r5, #0
  33720a:	9b00      	ldr	r3, [sp, #0]
  33720c:	4798      	blx	r3
  33720e:	2202      	movs	r2, #2
  337210:	4491      	add	r9, r2
  337212:	2284      	movs	r2, #132
  337214:	58a3      	ldr	r3, [r4, r2]
  337216:	454b      	cmp	r3, r9
  337218:	dc9f      	bgt.n	33715a <_ZN4Boat4stepEv+0x1e2>
  33721a:	259c      	movs	r5, #156
  33721c:	00ad      	lsls	r5, r5, #2
  33721e:	5963      	ldr	r3, [r4, r5]
  337220:	2b00      	cmp	r3, #0
  337222:	d065      	beq.n	3372f0 <_ZN4Boat4stepEv+0x378>
  337224:	6823      	ldr	r3, [r4, #0]
  337226:	ae21      	add	r6, sp, #132
  337228:	1c30      	adds	r0, r6, #0
  33722a:	6ddb      	ldr	r3, [r3, #92]
  33722c:	1c21      	adds	r1, r4, #0
  33722e:	4798      	blx	r3
  337230:	239b      	movs	r3, #155
  337232:	009b      	lsls	r3, r3, #2
  337234:	58e0      	ldr	r0, [r4, r3]
  337236:	4941      	ldr	r1, [pc, #260]	(33733c <_ZN4Boat4stepEv+0x3c4>)
  337238:	f747 eed0 	blx	27efdc <_stack+0x1fefdc>
  33723c:	60b0      	str	r0, [r6, #8]
  33723e:	5960      	ldr	r0, [r4, r5]
  337240:	23a4      	movs	r3, #164
  337242:	1c31      	adds	r1, r6, #0
  337244:	6802      	ldr	r2, [r0, #0]
  337246:	2500      	movs	r5, #0
  337248:	af08      	add	r7, sp, #32
  33724a:	58d3      	ldr	r3, [r2, r3]
  33724c:	4798      	blx	r3
  33724e:	69a6      	ldr	r6, [r4, #24]
  337250:	1c29      	adds	r1, r5, #0
  337252:	6b33      	ldr	r3, [r6, #48]
  337254:	6ada      	ldr	r2, [r3, #44]
  337256:	6a98      	ldr	r0, [r3, #40]
  337258:	6b1b      	ldr	r3, [r3, #48]
  33725a:	4691      	mov	r9, r2
  33725c:	22fe      	movs	r2, #254
  33725e:	0592      	lsls	r2, r2, #22
  337260:	9300      	str	r3, [sp, #0]
  337262:	ab0c      	add	r3, sp, #48
  337264:	605d      	str	r5, [r3, #4]
  337266:	609d      	str	r5, [r3, #8]
  337268:	60da      	str	r2, [r3, #12]
  33726a:	60fa      	str	r2, [r7, #12]
  33726c:	607d      	str	r5, [r7, #4]
  33726e:	60bd      	str	r5, [r7, #8]
  337270:	4698      	mov	r8, r3
  337272:	4692      	mov	sl, r2
  337274:	950c      	str	r5, [sp, #48]
  337276:	9508      	str	r5, [sp, #32]
  337278:	f747 ef88 	blx	27f18c <_stack+0x1ff18c>
  33727c:	1c29      	adds	r1, r5, #0
  33727e:	4683      	mov	fp, r0
  337280:	4648      	mov	r0, r9
  337282:	f747 ef84 	blx	27f18c <_stack+0x1ff18c>
  337286:	1c01      	adds	r1, r0, #0
  337288:	4658      	mov	r0, fp
  33728a:	f747 eea8 	blx	27efdc <_stack+0x1fefdc>
  33728e:	1c01      	adds	r1, r0, #0
  337290:	9800      	ldr	r0, [sp, #0]
  337292:	f747 eea4 	blx	27efdc <_stack+0x1fefdc>
  337296:	492a      	ldr	r1, [pc, #168]	(337340 <_ZN4Boat4stepEv+0x3c8>)
  337298:	f747 ed98 	blx	27edcc <_stack+0x1fedcc>
  33729c:	2800      	cmp	r0, #0
  33729e:	d05a      	beq.n	337356 <_ZN4Boat4stepEv+0x3de>
  3372a0:	aa1e      	add	r2, sp, #120
  3372a2:	4653      	mov	r3, sl
  3372a4:	6055      	str	r5, [r2, #4]
  3372a6:	6093      	str	r3, [r2, #8]
  3372a8:	1c38      	adds	r0, r7, #0
  3372aa:	4926      	ldr	r1, [pc, #152]	(337344 <_ZN4Boat4stepEv+0x3cc>)
  3372ac:	951e      	str	r5, [sp, #120]
  3372ae:	f76d fee9 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  3372b2:	6fa0      	ldr	r0, [r4, #120]
  3372b4:	491f      	ldr	r1, [pc, #124]	(337334 <_ZN4Boat4stepEv+0x3bc>)
  3372b6:	f747 ef6a 	blx	27f18c <_stack+0x1ff18c>
  3372ba:	aa18      	add	r2, sp, #96
  3372bc:	2300      	movs	r3, #0
  3372be:	6053      	str	r3, [r2, #4]
  3372c0:	9318      	str	r3, [sp, #96]
  3372c2:	23fe      	movs	r3, #254
  3372c4:	059b      	lsls	r3, r3, #22
  3372c6:	1c01      	adds	r1, r0, #0
  3372c8:	6093      	str	r3, [r2, #8]
  3372ca:	4640      	mov	r0, r8
  3372cc:	f76d feda 	bl	2a5084 <_ZN6glitch4core10quaternion13fromAngleAxisEfRKNS0_8vector3dIfEE>
  3372d0:	239c      	movs	r3, #156
  3372d2:	009b      	lsls	r3, r3, #2
  3372d4:	58e6      	ldr	r6, [r4, r3]
  3372d6:	239c      	movs	r3, #156
  3372d8:	ad04      	add	r5, sp, #16
  3372da:	6832      	ldr	r2, [r6, #0]
  3372dc:	1c28      	adds	r0, r5, #0
  3372de:	1c39      	adds	r1, r7, #0
  3372e0:	58d3      	ldr	r3, [r2, r3]
  3372e2:	4642      	mov	r2, r8
  3372e4:	469a      	mov	sl, r3
  3372e6:	f7d4 fd9b 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  3372ea:	1c30      	adds	r0, r6, #0
  3372ec:	1c29      	adds	r1, r5, #0
  3372ee:	47d0      	blx	sl
  3372f0:	2384      	movs	r3, #132
  3372f2:	58e3      	ldr	r3, [r4, r3]
  3372f4:	2b00      	cmp	r3, #0
  3372f6:	dd27      	ble.n	337348 <_ZN4Boat4stepEv+0x3d0>
  3372f8:	2200      	movs	r2, #0
  3372fa:	2300      	movs	r3, #0
  3372fc:	2688      	movs	r6, #136
  3372fe:	2500      	movs	r5, #0
  337300:	2084      	movs	r0, #132
  337302:	59a1      	ldr	r1, [r4, r6]
  337304:	3301      	adds	r3, #1
  337306:	1889      	adds	r1, r1, r2
  337308:	624d      	str	r5, [r1, #36]
  33730a:	5821      	ldr	r1, [r4, r0]
  33730c:	3248      	adds	r2, #72
  33730e:	4299      	cmp	r1, r3
  337310:	dcf7      	bgt.n	337302 <_ZN4Boat4stepEv+0x38a>
  337312:	e019      	b.n	337348 <_ZN4Boat4stepEv+0x3d0>
  337314:	46c0      	nop			(mov r8, r8)
  337316:	46c0      	nop			(mov r8, r8)
  337318:	9999999a 	.word	0x9999999a
  33731c:	3fc99999 	.word	0x3fc99999
  337320:	0033cbfa 	.word	0x0033cbfa
  337324:	000033a4 	.word	0x000033a4
  337328:	0000042c 	.word	0x0000042c
  33732c:	00000434 	.word	0x00000434
  337330:	c2652ee0 	.word	0xc2652ee0
  337334:	3c8efa35 	.word	0x3c8efa35
  337338:	0000043c 	.word	0x0000043c
  33733c:	40400000 	.word	0x40400000
  337340:	bf800000 	.word	0xbf800000
  337344:	40490fdb 	.word	0x40490fdb
  337348:	b031      	add	sp, #196
  33734a:	bc3c      	pop	{r2, r3, r4, r5}
  33734c:	4690      	mov	r8, r2
  33734e:	4699      	mov	r9, r3
  337350:	46a2      	mov	sl, r4
  337352:	46ab      	mov	fp, r5
  337354:	bdf0      	pop	{r4, r5, r6, r7, pc}
  337356:	6b31      	ldr	r1, [r6, #48]
  337358:	aa1b      	add	r2, sp, #108
  33735a:	4653      	mov	r3, sl
  33735c:	3128      	adds	r1, #40
  33735e:	6055      	str	r5, [r2, #4]
  337360:	6093      	str	r3, [r2, #8]
  337362:	1c38      	adds	r0, r7, #0
  337364:	951b      	str	r5, [sp, #108]
  337366:	f771 fb07 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  33736a:	e7a2      	b.n	3372b2 <_ZN4Boat4stepEv+0x33a>
  33736c:	6823      	ldr	r3, [r4, #0]
  33736e:	2688      	movs	r6, #136
  337370:	1c20      	adds	r0, r4, #0
  337372:	599b      	ldr	r3, [r3, r6]
  337374:	4798      	blx	r3
  337376:	2800      	cmp	r0, #0
  337378:	d132      	bne.n	3373e0 <_ZN4Boat4stepEv+0x468>
  33737a:	4b3c      	ldr	r3, [pc, #240]	(33746c <_ZN4Boat4stepEv+0x4f4>)
  33737c:	59a6      	ldr	r6, [r4, r6]
  33737e:	2700      	movs	r7, #0
  337380:	58e5      	ldr	r5, [r4, r3]
  337382:	4698      	mov	r8, r3
  337384:	23a4      	movs	r3, #164
  337386:	682a      	ldr	r2, [r5, #0]
  337388:	6bf0      	ldr	r0, [r6, #60]
  33738a:	58d3      	ldr	r3, [r2, r3]
  33738c:	469a      	mov	sl, r3
  33738e:	2384      	movs	r3, #132
  337390:	58f1      	ldr	r1, [r6, r3]
  337392:	f747 ee24 	blx	27efdc <_stack+0x1fefdc>
  337396:	1c33      	adds	r3, r6, #0
  337398:	3390      	adds	r3, #144
  33739a:	6bd9      	ldr	r1, [r3, #60]
  33739c:	36d8      	adds	r6, #216
  33739e:	f747 ee1e 	blx	27efdc <_stack+0x1fefdc>
  3373a2:	6bf1      	ldr	r1, [r6, #60]
  3373a4:	f747 ee1a 	blx	27efdc <_stack+0x1fefdc>
  3373a8:	21fa      	movs	r1, #250
  3373aa:	0589      	lsls	r1, r1, #22
  3373ac:	f747 eeee 	blx	27f18c <_stack+0x1ff18c>
  3373b0:	a92a      	add	r1, sp, #168
  3373b2:	604f      	str	r7, [r1, #4]
  3373b4:	6088      	str	r0, [r1, #8]
  3373b6:	972a      	str	r7, [sp, #168]
  3373b8:	1c28      	adds	r0, r5, #0
  3373ba:	47d0      	blx	sl
  3373bc:	4642      	mov	r2, r8
  3373be:	58a6      	ldr	r6, [r4, r2]
  3373c0:	239c      	movs	r3, #156
  3373c2:	ad14      	add	r5, sp, #80
  3373c4:	6832      	ldr	r2, [r6, #0]
  3373c6:	1c39      	adds	r1, r7, #0
  3373c8:	1c28      	adds	r0, r5, #0
  3373ca:	58d3      	ldr	r3, [r2, r3]
  3373cc:	4698      	mov	r8, r3
  3373ce:	2380      	movs	r3, #128
  3373d0:	58e2      	ldr	r2, [r4, r3]
  3373d2:	1c3b      	adds	r3, r7, #0
  3373d4:	f768 faa8 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  3373d8:	1c30      	adds	r0, r6, #0
  3373da:	1c29      	adds	r1, r5, #0
  3373dc:	47c0      	blx	r8
  3373de:	e6b4      	b.n	33714a <_ZN4Boat4stepEv+0x1d2>
  3373e0:	4e22      	ldr	r6, [pc, #136]	(33746c <_ZN4Boat4stepEv+0x4f4>)
  3373e2:	2500      	movs	r5, #0
  3373e4:	a927      	add	r1, sp, #156
  3373e6:	59a0      	ldr	r0, [r4, r6]
  3373e8:	23a4      	movs	r3, #164
  3373ea:	6802      	ldr	r2, [r0, #0]
  3373ec:	58d3      	ldr	r3, [r2, r3]
  3373ee:	604d      	str	r5, [r1, #4]
  3373f0:	608d      	str	r5, [r1, #8]
  3373f2:	9527      	str	r5, [sp, #156]
  3373f4:	4798      	blx	r3
  3373f6:	59a7      	ldr	r7, [r4, r6]
  3373f8:	239c      	movs	r3, #156
  3373fa:	ae10      	add	r6, sp, #64
  3373fc:	683a      	ldr	r2, [r7, #0]
  3373fe:	1c29      	adds	r1, r5, #0
  337400:	1c30      	adds	r0, r6, #0
  337402:	58d3      	ldr	r3, [r2, r3]
  337404:	1c2a      	adds	r2, r5, #0
  337406:	4698      	mov	r8, r3
  337408:	1c2b      	adds	r3, r5, #0
  33740a:	f768 fa8d 	bl	29f928 <_ZN6glitch4core10quaternion3setEfff>
  33740e:	1c38      	adds	r0, r7, #0
  337410:	1c31      	adds	r1, r6, #0
  337412:	47c0      	blx	r8
  337414:	e699      	b.n	33714a <_ZN4Boat4stepEv+0x1d2>
  337416:	692b      	ldr	r3, [r5, #16]
  337418:	6968      	ldr	r0, [r5, #20]
  33741a:	682e      	ldr	r6, [r5, #0]
  33741c:	18c0      	adds	r0, r0, r3
  33741e:	f747 ecb8 	blx	27ed90 <_stack+0x1fed90>
  337422:	21fc      	movs	r1, #252
  337424:	0589      	lsls	r1, r1, #22
  337426:	f747 eeb2 	blx	27f18c <_stack+0x1ff18c>
  33742a:	4641      	mov	r1, r8
  33742c:	f747 eeae 	blx	27f18c <_stack+0x1ff18c>
  337430:	f747 eab0 	blx	27e994 <_stack+0x1fe994>
  337434:	68f3      	ldr	r3, [r6, #12]
  337436:	1c01      	adds	r1, r0, #0
  337438:	1c28      	adds	r0, r5, #0
  33743a:	4798      	blx	r3
  33743c:	e66e      	b.n	33711c <_ZN4Boat4stepEv+0x1a4>
  33743e:	682b      	ldr	r3, [r5, #0]
  337440:	6968      	ldr	r0, [r5, #20]
  337442:	469a      	mov	sl, r3
  337444:	692b      	ldr	r3, [r5, #16]
  337446:	18c0      	adds	r0, r0, r3
  337448:	f747 eca2 	blx	27ed90 <_stack+0x1fed90>
  33744c:	21fc      	movs	r1, #252
  33744e:	0589      	lsls	r1, r1, #22
  337450:	f747 ee9c 	blx	27f18c <_stack+0x1ff18c>
  337454:	4641      	mov	r1, r8
  337456:	f747 ee9a 	blx	27f18c <_stack+0x1ff18c>
  33745a:	f747 ea9c 	blx	27e994 <_stack+0x1fe994>
  33745e:	4652      	mov	r2, sl
  337460:	1c01      	adds	r1, r0, #0
  337462:	68d3      	ldr	r3, [r2, #12]
  337464:	1c28      	adds	r0, r5, #0
  337466:	4798      	blx	r3
  337468:	e630      	b.n	3370cc <_ZN4Boat4stepEv+0x154>
  33746a:	46c0      	nop			(mov r8, r8)
  33746c:	0000041c 	.word	0x0000041c
