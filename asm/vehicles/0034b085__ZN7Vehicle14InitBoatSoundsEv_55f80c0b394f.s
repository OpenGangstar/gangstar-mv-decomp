/* _ZN7Vehicle14InitBoatSoundsEv
 * Vehicle::InitBoatSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57607
 * Address: 0x0034b085  Size: 0x1d8
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57607
 * Status: analysis listing
 */

0034b084 <_ZN7Vehicle14InitBoatSoundsEv>:
  34b084:	b5f0      	push	{r4, r5, r6, r7, lr}
  34b086:	465f      	mov	r7, fp
  34b088:	4656      	mov	r6, sl
  34b08a:	464d      	mov	r5, r9
  34b08c:	4644      	mov	r4, r8
  34b08e:	b4f0      	push	{r4, r5, r6, r7}
  34b090:	4b68      	ldr	r3, [pc, #416]	(34b234 <_ZN7Vehicle14InitBoatSoundsEv+0x1b0>)
  34b092:	4969      	ldr	r1, [pc, #420]	(34b238 <_ZN7Vehicle14InitBoatSoundsEv+0x1b4>)
  34b094:	1c05      	adds	r5, r0, #0
  34b096:	447b      	add	r3, pc
  34b098:	20bc      	movs	r0, #188
  34b09a:	b083      	sub	sp, #12
  34b09c:	1859      	adds	r1, r3, r1
  34b09e:	4a67      	ldr	r2, [pc, #412]	(34b23c <_ZN7Vehicle14InitBoatSoundsEv+0x1b8>)
  34b0a0:	0080      	lsls	r0, r0, #2
  34b0a2:	2301      	movs	r3, #1
  34b0a4:	f736 fa3c 	bl	281520 <_Z11CustomAllocjPKcii>
  34b0a8:	1c04      	adds	r4, r0, #0
  34b0aa:	f01f f88f 	bl	36a1cc <_ZN16CarSoundSettingsC1Ev>
  34b0ae:	2380      	movs	r3, #128
  34b0b0:	2700      	movs	r7, #0
  34b0b2:	009b      	lsls	r3, r3, #2
  34b0b4:	20f6      	movs	r0, #246
  34b0b6:	22c8      	movs	r2, #200
  34b0b8:	60a7      	str	r7, [r4, #8]
  34b0ba:	0041      	lsls	r1, r0, #1
  34b0bc:	50ef      	str	r7, [r5, r3]
  34b0be:	0053      	lsls	r3, r2, #1
  34b0c0:	506b      	str	r3, [r5, r1]
  34b0c2:	4698      	mov	r8, r3
  34b0c4:	20f8      	movs	r0, #248
  34b0c6:	26ec      	movs	r6, #236
  34b0c8:	23fa      	movs	r3, #250
  34b0ca:	468a      	mov	sl, r1
  34b0cc:	0076      	lsls	r6, r6, #1
  34b0ce:	0041      	lsls	r1, r0, #1
  34b0d0:	00db      	lsls	r3, r3, #3
  34b0d2:	00d2      	lsls	r2, r2, #3
  34b0d4:	51ab      	str	r3, [r5, r6]
  34b0d6:	506a      	str	r2, [r5, r1]
  34b0d8:	6023      	str	r3, [r4, #0]
  34b0da:	4653      	mov	r3, sl
  34b0dc:	4691      	mov	r9, r2
  34b0de:	58ea      	ldr	r2, [r5, r3]
  34b0e0:	23f0      	movs	r3, #240
  34b0e2:	005b      	lsls	r3, r3, #1
  34b0e4:	6062      	str	r2, [r4, #4]
  34b0e6:	50ea      	str	r2, [r5, r3]
  34b0e8:	2301      	movs	r3, #1
  34b0ea:	425b      	negs	r3, r3
  34b0ec:	6123      	str	r3, [r4, #16]
  34b0ee:	2001      	movs	r0, #1
  34b0f0:	23ca      	movs	r3, #202
  34b0f2:	6160      	str	r0, [r4, #20]
  34b0f4:	005b      	lsls	r3, r3, #1
  34b0f6:	58ea      	ldr	r2, [r5, r3]
  34b0f8:	468b      	mov	fp, r1
  34b0fa:	2183      	movs	r1, #131
  34b0fc:	60e2      	str	r2, [r4, #12]
  34b0fe:	58e8      	ldr	r0, [r5, r3]
  34b100:	0089      	lsls	r1, r1, #2
  34b102:	9101      	str	r1, [sp, #4]
  34b104:	f733 ee44 	blx	27ed90 <_stack+0x1fed90>
  34b108:	9a01      	ldr	r2, [sp, #4]
  34b10a:	23ba      	movs	r3, #186
  34b10c:	009b      	lsls	r3, r3, #2
  34b10e:	50a8      	str	r0, [r5, r2]
  34b110:	2001      	movs	r0, #1
  34b112:	4a4b      	ldr	r2, [pc, #300]	(34b240 <_ZN7Vehicle14InitBoatSoundsEv+0x1bc>)
  34b114:	54e0      	strb	r0, [r4, r3]
  34b116:	23bb      	movs	r3, #187
  34b118:	009b      	lsls	r3, r3, #2
  34b11a:	50e2      	str	r2, [r4, r3]
  34b11c:	23ae      	movs	r3, #174
  34b11e:	005b      	lsls	r3, r3, #1
  34b120:	2103      	movs	r1, #3
  34b122:	4a48      	ldr	r2, [pc, #288]	(34b244 <_ZN7Vehicle14InitBoatSoundsEv+0x1c0>)
  34b124:	50e1      	str	r1, [r4, r3]
  34b126:	23c0      	movs	r3, #192
  34b128:	005b      	lsls	r3, r3, #1
  34b12a:	4847      	ldr	r0, [pc, #284]	(34b248 <_ZN7Vehicle14InitBoatSoundsEv+0x1c4>)
  34b12c:	50e2      	str	r2, [r4, r3]
  34b12e:	23b0      	movs	r3, #176
  34b130:	005b      	lsls	r3, r3, #1
  34b132:	4946      	ldr	r1, [pc, #280]	(34b24c <_ZN7Vehicle14InitBoatSoundsEv+0x1c8>)
  34b134:	50e0      	str	r0, [r4, r3]
  34b136:	23b2      	movs	r3, #178
  34b138:	005b      	lsls	r3, r3, #1
  34b13a:	4a45      	ldr	r2, [pc, #276]	(34b250 <_ZN7Vehicle14InitBoatSoundsEv+0x1cc>)
  34b13c:	50e1      	str	r1, [r4, r3]
  34b13e:	23b4      	movs	r3, #180
  34b140:	005b      	lsls	r3, r3, #1
  34b142:	50e2      	str	r2, [r4, r3]
  34b144:	23c2      	movs	r3, #194
  34b146:	22af      	movs	r2, #175
  34b148:	0092      	lsls	r2, r2, #2
  34b14a:	005b      	lsls	r3, r3, #1
  34b14c:	50e2      	str	r2, [r4, r3]
  34b14e:	23c4      	movs	r3, #196
  34b150:	005b      	lsls	r3, r3, #1
  34b152:	3887      	subs	r0, #135
  34b154:	50e0      	str	r0, [r4, r3]
  34b156:	23c6      	movs	r3, #198
  34b158:	005b      	lsls	r3, r3, #1
  34b15a:	310e      	adds	r1, #14
  34b15c:	50e1      	str	r1, [r4, r3]
  34b15e:	23d2      	movs	r3, #210
  34b160:	005b      	lsls	r3, r3, #1
  34b162:	50e7      	str	r7, [r4, r3]
  34b164:	23d4      	movs	r3, #212
  34b166:	4640      	mov	r0, r8
  34b168:	005b      	lsls	r3, r3, #1
  34b16a:	50e0      	str	r0, [r4, r3]
  34b16c:	23d6      	movs	r3, #214
  34b16e:	4649      	mov	r1, r9
  34b170:	005b      	lsls	r3, r3, #1
  34b172:	50e1      	str	r1, [r4, r3]
  34b174:	21e2      	movs	r1, #226
  34b176:	23fa      	movs	r3, #250
  34b178:	009b      	lsls	r3, r3, #2
  34b17a:	4836      	ldr	r0, [pc, #216]	(34b254 <_ZN7Vehicle14InitBoatSoundsEv+0x1d0>)
  34b17c:	0049      	lsls	r1, r1, #1
  34b17e:	5063      	str	r3, [r4, r1]
  34b180:	21e4      	movs	r1, #228
  34b182:	0049      	lsls	r1, r1, #1
  34b184:	5060      	str	r0, [r4, r1]
  34b186:	4684      	mov	ip, r0
  34b188:	59a8      	ldr	r0, [r5, r6]
  34b18a:	21e6      	movs	r1, #230
  34b18c:	0049      	lsls	r1, r1, #1
  34b18e:	5060      	str	r0, [r4, r1]
  34b190:	21f2      	movs	r1, #242
  34b192:	0049      	lsls	r1, r1, #1
  34b194:	2003      	movs	r0, #3
  34b196:	5060      	str	r0, [r4, r1]
  34b198:	482a      	ldr	r0, [pc, #168]	(34b244 <_ZN7Vehicle14InitBoatSoundsEv+0x1c0>)
  34b19a:	2182      	movs	r1, #130
  34b19c:	0089      	lsls	r1, r1, #2
  34b19e:	5060      	str	r0, [r4, r1]
  34b1a0:	4829      	ldr	r0, [pc, #164]	(34b248 <_ZN7Vehicle14InitBoatSoundsEv+0x1c4>)
  34b1a2:	21f4      	movs	r1, #244
  34b1a4:	0049      	lsls	r1, r1, #1
  34b1a6:	5060      	str	r0, [r4, r1]
  34b1a8:	4651      	mov	r1, sl
  34b1aa:	3001      	adds	r0, #1
  34b1ac:	5060      	str	r0, [r4, r1]
  34b1ae:	4659      	mov	r1, fp
  34b1b0:	3001      	adds	r0, #1
  34b1b2:	5060      	str	r0, [r4, r1]
  34b1b4:	9901      	ldr	r1, [sp, #4]
  34b1b6:	3889      	subs	r0, #137
  34b1b8:	5062      	str	r2, [r4, r1]
  34b1ba:	2284      	movs	r2, #132
  34b1bc:	0092      	lsls	r2, r2, #2
  34b1be:	4926      	ldr	r1, [pc, #152]	(34b258 <_ZN7Vehicle14InitBoatSoundsEv+0x1d4>)
  34b1c0:	50a0      	str	r0, [r4, r2]
  34b1c2:	2285      	movs	r2, #133
  34b1c4:	0092      	lsls	r2, r2, #2
  34b1c6:	50a1      	str	r1, [r4, r2]
  34b1c8:	228b      	movs	r2, #139
  34b1ca:	4640      	mov	r0, r8
  34b1cc:	0092      	lsls	r2, r2, #2
  34b1ce:	50a0      	str	r0, [r4, r2]
  34b1d0:	228c      	movs	r2, #140
  34b1d2:	0092      	lsls	r2, r2, #2
  34b1d4:	50a0      	str	r0, [r4, r2]
  34b1d6:	228d      	movs	r2, #141
  34b1d8:	4649      	mov	r1, r9
  34b1da:	0092      	lsls	r2, r2, #2
  34b1dc:	50a1      	str	r1, [r4, r2]
  34b1de:	2293      	movs	r2, #147
  34b1e0:	0092      	lsls	r2, r2, #2
  34b1e2:	50a3      	str	r3, [r4, r2]
  34b1e4:	2394      	movs	r3, #148
  34b1e6:	4662      	mov	r2, ip
  34b1e8:	009b      	lsls	r3, r3, #2
  34b1ea:	50e2      	str	r2, [r4, r3]
  34b1ec:	59aa      	ldr	r2, [r5, r6]
  34b1ee:	2395      	movs	r3, #149
  34b1f0:	009b      	lsls	r3, r3, #2
  34b1f2:	50e2      	str	r2, [r4, r3]
  34b1f4:	239b      	movs	r3, #155
  34b1f6:	009b      	lsls	r3, r3, #2
  34b1f8:	54e7      	strb	r7, [r4, r3]
  34b1fa:	23a2      	movs	r3, #162
  34b1fc:	009b      	lsls	r3, r3, #2
  34b1fe:	54e7      	strb	r7, [r4, r3]
  34b200:	23a5      	movs	r3, #165
  34b202:	009b      	lsls	r3, r3, #2
  34b204:	54e7      	strb	r7, [r4, r3]
  34b206:	23a8      	movs	r3, #168
  34b208:	009b      	lsls	r3, r3, #2
  34b20a:	54e7      	strb	r7, [r4, r3]
  34b20c:	23e8      	movs	r3, #232
  34b20e:	005b      	lsls	r3, r3, #1
  34b210:	58e8      	ldr	r0, [r5, r3]
  34b212:	1c21      	adds	r1, r4, #0
  34b214:	f020 f91a 	bl	36b44c <_ZN9CarSounds4InitEP16CarSoundSettings>
  34b218:	1c20      	adds	r0, r4, #0
  34b21a:	f020 fba5 	bl	36b968 <_ZN16CarSoundSettingsD1Ev>
  34b21e:	1c20      	adds	r0, r4, #0
  34b220:	f736 f900 	bl	281424 <_ZdlPv>
  34b224:	b003      	add	sp, #12
  34b226:	bc3c      	pop	{r2, r3, r4, r5}
  34b228:	4690      	mov	r8, r2
  34b22a:	4699      	mov	r9, r3
  34b22c:	46a2      	mov	sl, r4
  34b22e:	46ab      	mov	fp, r5
  34b230:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34b232:	46c0      	nop			(mov r8, r8)
  34b234:	00328aee 	.word	0x00328aee
  34b238:	fff4eccc 	.word	0xfff4eccc
  34b23c:	000012c8 	.word	0x000012c8
  34b240:	3dcccccd 	.word	0x3dcccccd
  34b244:	42c80000 	.word	0x42c80000
  34b248:	00000663 	.word	0x00000663
  34b24c:	00000664 	.word	0x00000664
  34b250:	00000665 	.word	0x00000665
  34b254:	000007bc 	.word	0x000007bc
  34b258:	00000672 	.word	0x00000672
