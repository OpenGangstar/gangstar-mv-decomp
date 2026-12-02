/* _ZN7Vehicle14InitV6naSoundsEv
 * Vehicle::InitV6naSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71195
 * Address: 0x0034a119  Size: 0x264
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71195
 * Status: analysis listing
 */

0034a118 <_ZN7Vehicle14InitV6naSoundsEv>:
  34a118:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  34a11a:	465f      	mov	r7, fp
  34a11c:	4656      	mov	r6, sl
  34a11e:	464d      	mov	r5, r9
  34a120:	4644      	mov	r4, r8
  34a122:	b4f0      	push	{r4, r5, r6, r7}
  34a124:	4b7c      	ldr	r3, [pc, #496]	(34a318 <_ZN7Vehicle14InitV6naSoundsEv+0x200>)
  34a126:	497d      	ldr	r1, [pc, #500]	(34a31c <_ZN7Vehicle14InitV6naSoundsEv+0x204>)
  34a128:	1c05      	adds	r5, r0, #0
  34a12a:	447b      	add	r3, pc
  34a12c:	20bc      	movs	r0, #188
  34a12e:	1859      	adds	r1, r3, r1
  34a130:	4a7b      	ldr	r2, [pc, #492]	(34a320 <_ZN7Vehicle14InitV6naSoundsEv+0x208>)
  34a132:	0080      	lsls	r0, r0, #2
  34a134:	2301      	movs	r3, #1
  34a136:	f737 f9f3 	bl	281520 <_Z11CustomAllocjPKcii>
  34a13a:	1c04      	adds	r4, r0, #0
  34a13c:	f020 f846 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34a140:	2380      	movs	r3, #128
  34a142:	2700      	movs	r7, #0
  34a144:	009b      	lsls	r3, r3, #2
  34a146:	60a7      	str	r7, [r4, #8]
  34a148:	20f6      	movs	r0, #246
  34a14a:	50ef      	str	r7, [r5, r3]
  34a14c:	23fa      	movs	r3, #250
  34a14e:	0041      	lsls	r1, r0, #1
  34a150:	009b      	lsls	r3, r3, #2
  34a152:	506b      	str	r3, [r5, r1]
  34a154:	4a73      	ldr	r2, [pc, #460]	(34a324 <_ZN7Vehicle14InitV6naSoundsEv+0x20c>)
  34a156:	23f8      	movs	r3, #248
  34a158:	0058      	lsls	r0, r3, #1
  34a15a:	26ec      	movs	r6, #236
  34a15c:	23fa      	movs	r3, #250
  34a15e:	0076      	lsls	r6, r6, #1
  34a160:	011b      	lsls	r3, r3, #4
  34a162:	51aa      	str	r2, [r5, r6]
  34a164:	502b      	str	r3, [r5, r0]
  34a166:	6022      	str	r2, [r4, #0]
  34a168:	586a      	ldr	r2, [r5, r1]
  34a16a:	23f0      	movs	r3, #240
  34a16c:	005b      	lsls	r3, r3, #1
  34a16e:	6062      	str	r2, [r4, #4]
  34a170:	50ea      	str	r2, [r5, r3]
  34a172:	2301      	movs	r3, #1
  34a174:	425b      	negs	r3, r3
  34a176:	4688      	mov	r8, r1
  34a178:	6123      	str	r3, [r4, #16]
  34a17a:	2101      	movs	r1, #1
  34a17c:	23ca      	movs	r3, #202
  34a17e:	6161      	str	r1, [r4, #20]
  34a180:	005b      	lsls	r3, r3, #1
  34a182:	58ea      	ldr	r2, [r5, r3]
  34a184:	4682      	mov	sl, r0
  34a186:	468b      	mov	fp, r1
  34a188:	60e2      	str	r2, [r4, #12]
  34a18a:	2283      	movs	r2, #131
  34a18c:	0090      	lsls	r0, r2, #2
  34a18e:	4681      	mov	r9, r0
  34a190:	58e8      	ldr	r0, [r5, r3]
  34a192:	f734 edfe 	blx	27ed90 <_stack+0x1fed90>
  34a196:	23ba      	movs	r3, #186
  34a198:	4649      	mov	r1, r9
  34a19a:	465a      	mov	r2, fp
  34a19c:	009b      	lsls	r3, r3, #2
  34a19e:	5068      	str	r0, [r5, r1]
  34a1a0:	54e2      	strb	r2, [r4, r3]
  34a1a2:	4a61      	ldr	r2, [pc, #388]	(34a328 <_ZN7Vehicle14InitV6naSoundsEv+0x210>)
  34a1a4:	23bb      	movs	r3, #187
  34a1a6:	009b      	lsls	r3, r3, #2
  34a1a8:	50e2      	str	r2, [r4, r3]
  34a1aa:	23ae      	movs	r3, #174
  34a1ac:	4a5f      	ldr	r2, [pc, #380]	(34a32c <_ZN7Vehicle14InitV6naSoundsEv+0x214>)
  34a1ae:	2004      	movs	r0, #4
  34a1b0:	005b      	lsls	r3, r3, #1
  34a1b2:	50e0      	str	r0, [r4, r3]
  34a1b4:	23c0      	movs	r3, #192
  34a1b6:	005b      	lsls	r3, r3, #1
  34a1b8:	495d      	ldr	r1, [pc, #372]	(34a330 <_ZN7Vehicle14InitV6naSoundsEv+0x218>)
  34a1ba:	50e2      	str	r2, [r4, r3]
  34a1bc:	23b0      	movs	r3, #176
  34a1be:	005b      	lsls	r3, r3, #1
  34a1c0:	50e1      	str	r1, [r4, r3]
  34a1c2:	23b2      	movs	r3, #178
  34a1c4:	21d5      	movs	r1, #213
  34a1c6:	005b      	lsls	r3, r3, #1
  34a1c8:	00c9      	lsls	r1, r1, #3
  34a1ca:	50e1      	str	r1, [r4, r3]
  34a1cc:	4959      	ldr	r1, [pc, #356]	(34a334 <_ZN7Vehicle14InitV6naSoundsEv+0x21c>)
  34a1ce:	23b4      	movs	r3, #180
  34a1d0:	005b      	lsls	r3, r3, #1
  34a1d2:	50e1      	str	r1, [r4, r3]
  34a1d4:	23b6      	movs	r3, #182
  34a1d6:	005b      	lsls	r3, r3, #1
  34a1d8:	3101      	adds	r1, #1
  34a1da:	50e1      	str	r1, [r4, r3]
  34a1dc:	4956      	ldr	r1, [pc, #344]	(34a338 <_ZN7Vehicle14InitV6naSoundsEv+0x220>)
  34a1de:	23c2      	movs	r3, #194
  34a1e0:	005b      	lsls	r3, r3, #1
  34a1e2:	50e1      	str	r1, [r4, r3]
  34a1e4:	23c4      	movs	r3, #196
  34a1e6:	21fa      	movs	r1, #250
  34a1e8:	005b      	lsls	r3, r3, #1
  34a1ea:	00c9      	lsls	r1, r1, #3
  34a1ec:	50e1      	str	r1, [r4, r3]
  34a1ee:	4953      	ldr	r1, [pc, #332]	(34a33c <_ZN7Vehicle14InitV6naSoundsEv+0x224>)
  34a1f0:	23c6      	movs	r3, #198
  34a1f2:	4684      	mov	ip, r0
  34a1f4:	005b      	lsls	r3, r3, #1
  34a1f6:	4852      	ldr	r0, [pc, #328]	(34a340 <_ZN7Vehicle14InitV6naSoundsEv+0x228>)
  34a1f8:	50e1      	str	r1, [r4, r3]
  34a1fa:	23c8      	movs	r3, #200
  34a1fc:	005b      	lsls	r3, r3, #1
  34a1fe:	50e0      	str	r0, [r4, r3]
  34a200:	23d2      	movs	r3, #210
  34a202:	005b      	lsls	r3, r3, #1
  34a204:	494f      	ldr	r1, [pc, #316]	(34a344 <_ZN7Vehicle14InitV6naSoundsEv+0x22c>)
  34a206:	50e7      	str	r7, [r4, r3]
  34a208:	23d4      	movs	r3, #212
  34a20a:	005b      	lsls	r3, r3, #1
  34a20c:	50e1      	str	r1, [r4, r3]
  34a20e:	494e      	ldr	r1, [pc, #312]	(34a348 <_ZN7Vehicle14InitV6naSoundsEv+0x230>)
  34a210:	23d6      	movs	r3, #214
  34a212:	005b      	lsls	r3, r3, #1
  34a214:	50e1      	str	r1, [r4, r3]
  34a216:	23d8      	movs	r3, #216
  34a218:	21ff      	movs	r1, #255
  34a21a:	005b      	lsls	r3, r3, #1
  34a21c:	0109      	lsls	r1, r1, #4
  34a21e:	50e1      	str	r1, [r4, r3]
  34a220:	494a      	ldr	r1, [pc, #296]	(34a34c <_ZN7Vehicle14InitV6naSoundsEv+0x234>)
  34a222:	23e2      	movs	r3, #226
  34a224:	005b      	lsls	r3, r3, #1
  34a226:	50e1      	str	r1, [r4, r3]
  34a228:	4949      	ldr	r1, [pc, #292]	(34a350 <_ZN7Vehicle14InitV6naSoundsEv+0x238>)
  34a22a:	23e4      	movs	r3, #228
  34a22c:	005b      	lsls	r3, r3, #1
  34a22e:	50e1      	str	r1, [r4, r3]
  34a230:	4948      	ldr	r1, [pc, #288]	(34a354 <_ZN7Vehicle14InitV6naSoundsEv+0x23c>)
  34a232:	23e6      	movs	r3, #230
  34a234:	005b      	lsls	r3, r3, #1
  34a236:	50e1      	str	r1, [r4, r3]
  34a238:	59a9      	ldr	r1, [r5, r6]
  34a23a:	23e8      	movs	r3, #232
  34a23c:	005b      	lsls	r3, r3, #1
  34a23e:	50e1      	str	r1, [r4, r3]
  34a240:	21f2      	movs	r1, #242
  34a242:	4660      	mov	r0, ip
  34a244:	0049      	lsls	r1, r1, #1
  34a246:	5060      	str	r0, [r4, r1]
  34a248:	2182      	movs	r1, #130
  34a24a:	0089      	lsls	r1, r1, #2
  34a24c:	4842      	ldr	r0, [pc, #264]	(34a358 <_ZN7Vehicle14InitV6naSoundsEv+0x240>)
  34a24e:	5062      	str	r2, [r4, r1]
  34a250:	21f4      	movs	r1, #244
  34a252:	0049      	lsls	r1, r1, #1
  34a254:	5060      	str	r0, [r4, r1]
  34a256:	4941      	ldr	r1, [pc, #260]	(34a35c <_ZN7Vehicle14InitV6naSoundsEv+0x244>)
  34a258:	4640      	mov	r0, r8
  34a25a:	5021      	str	r1, [r4, r0]
  34a25c:	21d4      	movs	r1, #212
  34a25e:	4650      	mov	r0, sl
  34a260:	00c9      	lsls	r1, r1, #3
  34a262:	5021      	str	r1, [r4, r0]
  34a264:	483e      	ldr	r0, [pc, #248]	(34a360 <_ZN7Vehicle14InitV6naSoundsEv+0x248>)
  34a266:	21fa      	movs	r1, #250
  34a268:	0049      	lsls	r1, r1, #1
  34a26a:	5060      	str	r0, [r4, r1]
  34a26c:	21e1      	movs	r1, #225
  34a26e:	4648      	mov	r0, r9
  34a270:	0089      	lsls	r1, r1, #2
  34a272:	5021      	str	r1, [r4, r0]
  34a274:	2184      	movs	r1, #132
  34a276:	2096      	movs	r0, #150
  34a278:	0089      	lsls	r1, r1, #2
  34a27a:	0100      	lsls	r0, r0, #4
  34a27c:	5060      	str	r0, [r4, r1]
  34a27e:	482f      	ldr	r0, [pc, #188]	(34a33c <_ZN7Vehicle14InitV6naSoundsEv+0x224>)
  34a280:	2185      	movs	r1, #133
  34a282:	0089      	lsls	r1, r1, #2
  34a284:	5060      	str	r0, [r4, r1]
  34a286:	482e      	ldr	r0, [pc, #184]	(34a340 <_ZN7Vehicle14InitV6naSoundsEv+0x228>)
  34a288:	2186      	movs	r1, #134
  34a28a:	0089      	lsls	r1, r1, #2
  34a28c:	5060      	str	r0, [r4, r1]
  34a28e:	218b      	movs	r1, #139
  34a290:	0089      	lsls	r1, r1, #2
  34a292:	5067      	str	r7, [r4, r1]
  34a294:	208f      	movs	r0, #143
  34a296:	218c      	movs	r1, #140
  34a298:	0089      	lsls	r1, r1, #2
  34a29a:	00c0      	lsls	r0, r0, #3
  34a29c:	5060      	str	r0, [r4, r1]
  34a29e:	4831      	ldr	r0, [pc, #196]	(34a364 <_ZN7Vehicle14InitV6naSoundsEv+0x24c>)
  34a2a0:	218d      	movs	r1, #141
  34a2a2:	0089      	lsls	r1, r1, #2
  34a2a4:	5060      	str	r0, [r4, r1]
  34a2a6:	4830      	ldr	r0, [pc, #192]	(34a368 <_ZN7Vehicle14InitV6naSoundsEv+0x250>)
  34a2a8:	218e      	movs	r1, #142
  34a2aa:	0089      	lsls	r1, r1, #2
  34a2ac:	5060      	str	r0, [r4, r1]
  34a2ae:	482f      	ldr	r0, [pc, #188]	(34a36c <_ZN7Vehicle14InitV6naSoundsEv+0x254>)
  34a2b0:	2193      	movs	r1, #147
  34a2b2:	0089      	lsls	r1, r1, #2
  34a2b4:	5060      	str	r0, [r4, r1]
  34a2b6:	482e      	ldr	r0, [pc, #184]	(34a370 <_ZN7Vehicle14InitV6naSoundsEv+0x258>)
  34a2b8:	2194      	movs	r1, #148
  34a2ba:	0089      	lsls	r1, r1, #2
  34a2bc:	5060      	str	r0, [r4, r1]
  34a2be:	482d      	ldr	r0, [pc, #180]	(34a374 <_ZN7Vehicle14InitV6naSoundsEv+0x25c>)
  34a2c0:	2195      	movs	r1, #149
  34a2c2:	0089      	lsls	r1, r1, #2
  34a2c4:	5060      	str	r0, [r4, r1]
  34a2c6:	59a8      	ldr	r0, [r5, r6]
  34a2c8:	2196      	movs	r1, #150
  34a2ca:	0089      	lsls	r1, r1, #2
  34a2cc:	5060      	str	r0, [r4, r1]
  34a2ce:	219b      	movs	r1, #155
  34a2d0:	0089      	lsls	r1, r1, #2
  34a2d2:	5467      	strb	r7, [r4, r1]
  34a2d4:	21a2      	movs	r1, #162
  34a2d6:	4658      	mov	r0, fp
  34a2d8:	0089      	lsls	r1, r1, #2
  34a2da:	5460      	strb	r0, [r4, r1]
  34a2dc:	4826      	ldr	r0, [pc, #152]	(34a378 <_ZN7Vehicle14InitV6naSoundsEv+0x260>)
  34a2de:	21a3      	movs	r1, #163
  34a2e0:	0089      	lsls	r1, r1, #2
  34a2e2:	5060      	str	r0, [r4, r1]
  34a2e4:	21a4      	movs	r1, #164
  34a2e6:	0089      	lsls	r1, r1, #2
  34a2e8:	5062      	str	r2, [r4, r1]
  34a2ea:	22a5      	movs	r2, #165
  34a2ec:	0092      	lsls	r2, r2, #2
  34a2ee:	54a7      	strb	r7, [r4, r2]
  34a2f0:	22a8      	movs	r2, #168
  34a2f2:	0092      	lsls	r2, r2, #2
  34a2f4:	54a7      	strb	r7, [r4, r2]
  34a2f6:	58e8      	ldr	r0, [r5, r3]
  34a2f8:	1c21      	adds	r1, r4, #0
  34a2fa:	f021 f8a7 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34a2fe:	1c20      	adds	r0, r4, #0
  34a300:	f021 fb32 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34a304:	1c20      	adds	r0, r4, #0
  34a306:	f737 f88d 	bl	281424 <_ZdlPv>
  34a30a:	bc3c      	pop	{r2, r3, r4, r5}
  34a30c:	4690      	mov	r8, r2
  34a30e:	4699      	mov	r9, r3
  34a310:	46a2      	mov	sl, r4
  34a312:	46ab      	mov	fp, r5
  34a314:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  34a316:	46c0      	nop			(mov r8, r8)
  34a318:	00329a5a 	.word	0x00329a5a
  34a31c:	fff4eccc 	.word	0xfff4eccc
  34a320:	000015ea 	.word	0x000015ea
  34a324:	00001388 	.word	0x00001388
  34a328:	3dcccccd 	.word	0x3dcccccd
  34a32c:	42c80000 	.word	0x42c80000
  34a330:	000006a5 	.word	0x000006a5
  34a334:	000006a6 	.word	0x000006a6
  34a338:	0000042e 	.word	0x0000042e
  34a33c:	00000bb8 	.word	0x00000bb8
  34a340:	00001194 	.word	0x00001194
  34a344:	0000061e 	.word	0x0000061e
  34a348:	00000ad9 	.word	0x00000ad9
  34a34c:	000008b2 	.word	0x000008b2
  34a350:	00000d18 	.word	0x00000d18
  34a354:	000012cd 	.word	0x000012cd
  34a358:	0000069d 	.word	0x0000069d
  34a35c:	000006a3 	.word	0x000006a3
  34a360:	000006a1 	.word	0x000006a1
  34a364:	00000951 	.word	0x00000951
  34a368:	00000d4f 	.word	0x00000d4f
  34a36c:	00000661 	.word	0x00000661
  34a370:	00000b8a 	.word	0x00000b8a
  34a374:	00001014 	.word	0x00001014
  34a378:	000006a9 	.word	0x000006a9
