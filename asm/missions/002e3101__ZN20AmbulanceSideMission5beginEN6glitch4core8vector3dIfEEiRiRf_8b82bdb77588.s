/* _ZN20AmbulanceSideMission5beginEN6glitch4core8vector3dIfEEiRiRf
 * AmbulanceSideMission::begin(glitch::core::vector3d<float>, int, int&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49794
 * Address: 0x002e3101  Size: 0x128
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: AmbulanceSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49794
 * Status: analysis listing
 */

002e3100 <_ZN20AmbulanceSideMission5beginEN6glitch4core8vector3dIfEEiRiRf>:
  2e3100:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e3102:	4657      	mov	r7, sl
  2e3104:	4646      	mov	r6, r8
  2e3106:	b4c0      	push	{r6, r7}
  2e3108:	1c1e      	adds	r6, r3, #0
  2e310a:	23c8      	movs	r3, #200
  2e310c:	b09b      	sub	sp, #108
  2e310e:	005b      	lsls	r3, r3, #1
  2e3110:	6082      	str	r2, [r0, #8]
  2e3112:	9300      	str	r3, [sp, #0]
  2e3114:	2396      	movs	r3, #150
  2e3116:	009b      	lsls	r3, r3, #2
  2e3118:	9301      	str	r3, [sp, #4]
  2e311a:	23af      	movs	r3, #175
  2e311c:	009b      	lsls	r3, r3, #2
  2e311e:	9302      	str	r3, [sp, #8]
  2e3120:	2396      	movs	r3, #150
  2e3122:	1c04      	adds	r4, r0, #0
  2e3124:	1c0d      	adds	r5, r1, #0
  2e3126:	a818      	add	r0, sp, #96
  2e3128:	a917      	add	r1, sp, #92
  2e312a:	005b      	lsls	r3, r3, #1
  2e312c:	f000 faae 	bl	2e368c <_ZN11SideMission8getRangeERfS0_iiiii>
  2e3130:	682b      	ldr	r3, [r5, #0]
  2e3132:	a914      	add	r1, sp, #80
  2e3134:	4f3a      	ldr	r7, [pc, #232]	(2e3220 <_ZN20AmbulanceSideMission5beginEN6glitch4core8vector3dIfEEiRiRf+0x120>)
  2e3136:	9314      	str	r3, [sp, #80]
  2e3138:	686b      	ldr	r3, [r5, #4]
  2e313a:	447f      	add	r7, pc
  2e313c:	2266      	movs	r2, #102
  2e313e:	604b      	str	r3, [r1, #4]
  2e3140:	68ab      	ldr	r3, [r5, #8]
  2e3142:	446a      	add	r2, sp
  2e3144:	4690      	mov	r8, r2
  2e3146:	608b      	str	r3, [r1, #8]
  2e3148:	4b36      	ldr	r3, [pc, #216]	(2e3224 <_ZN20AmbulanceSideMission5beginEN6glitch4core8vector3dIfEEiRiRf+0x124>)
  2e314a:	202f      	movs	r0, #47
  2e314c:	58ff      	ldr	r7, [r7, r3]
  2e314e:	883b      	ldrh	r3, [r7, #0]
  2e3150:	9201      	str	r2, [sp, #4]
  2e3152:	9a18      	ldr	r2, [sp, #96]
  2e3154:	9300      	str	r3, [sp, #0]
  2e3156:	9b17      	ldr	r3, [sp, #92]
  2e3158:	f000 fec2 	bl	2e3ee0 <_ZN11SideMission13addCheckpointEiN6glitch4core8vector3dIfEEfftRt>
  2e315c:	ab11      	add	r3, sp, #68
  2e315e:	6220      	str	r0, [r4, #32]
  2e3160:	469a      	mov	sl, r3
  2e3162:	6803      	ldr	r3, [r0, #0]
  2e3164:	1c01      	adds	r1, r0, #0
  2e3166:	4650      	mov	r0, sl
  2e3168:	6ddb      	ldr	r3, [r3, #92]
  2e316a:	4798      	blx	r3
  2e316c:	883b      	ldrh	r3, [r7, #0]
  2e316e:	4642      	mov	r2, r8
  2e3170:	2101      	movs	r1, #1
  2e3172:	9300      	str	r3, [sp, #0]
  2e3174:	8813      	ldrh	r3, [r2, #0]
  2e3176:	4249      	negs	r1, r1
  2e3178:	1c0a      	adds	r2, r1, #0
  2e317a:	9301      	str	r3, [sp, #4]
  2e317c:	1c20      	adds	r0, r4, #0
  2e317e:	4653      	mov	r3, sl
  2e3180:	f000 fd70 	bl	2e3c64 <_ZN11SideMission6addNPCEiiN6glitch4core8vector3dIfEEtt>
  2e3184:	69a0      	ldr	r0, [r4, #24]
  2e3186:	23a4      	movs	r3, #164
  2e3188:	6802      	ldr	r2, [r0, #0]
  2e318a:	58d3      	ldr	r3, [r2, r3]
  2e318c:	4798      	blx	r3
  2e318e:	69a0      	ldr	r0, [r4, #24]
  2e3190:	2101      	movs	r1, #1
  2e3192:	f029 ff39 	bl	30d008 <_ZN9Character8shutDownEb>
  2e3196:	69a0      	ldr	r0, [r4, #24]
  2e3198:	2106      	movs	r1, #6
  2e319a:	23c4      	movs	r3, #196
  2e319c:	6802      	ldr	r2, [r0, #0]
  2e319e:	9100      	str	r1, [sp, #0]
  2e31a0:	217d      	movs	r1, #125
  2e31a2:	9101      	str	r1, [sp, #4]
  2e31a4:	2100      	movs	r1, #0
  2e31a6:	9102      	str	r1, [sp, #8]
  2e31a8:	005b      	lsls	r3, r3, #1
  2e31aa:	58d7      	ldr	r7, [r2, r3]
  2e31ac:	22fe      	movs	r2, #254
  2e31ae:	0592      	lsls	r2, r2, #22
  2e31b0:	2149      	movs	r1, #73
  2e31b2:	2300      	movs	r3, #0
  2e31b4:	47b8      	blx	r7
  2e31b6:	682b      	ldr	r3, [r5, #0]
  2e31b8:	af0b      	add	r7, sp, #44
  2e31ba:	930b      	str	r3, [sp, #44]
  2e31bc:	686b      	ldr	r3, [r5, #4]
  2e31be:	607b      	str	r3, [r7, #4]
  2e31c0:	68ab      	ldr	r3, [r5, #8]
  2e31c2:	60bb      	str	r3, [r7, #8]
  2e31c4:	6a21      	ldr	r1, [r4, #32]
  2e31c6:	ab0e      	add	r3, sp, #56
  2e31c8:	4698      	mov	r8, r3
  2e31ca:	680b      	ldr	r3, [r1, #0]
  2e31cc:	4640      	mov	r0, r8
  2e31ce:	6ddb      	ldr	r3, [r3, #92]
  2e31d0:	4798      	blx	r3
  2e31d2:	68a3      	ldr	r3, [r4, #8]
  2e31d4:	2296      	movs	r2, #150
  2e31d6:	2b01      	cmp	r3, #1
  2e31d8:	d000      	beq.n	2e31dc <_ZN20AmbulanceSideMission5beginEN6glitch4core8vector3dIfEEiRiRf+0xdc>
  2e31da:	2250      	movs	r2, #80
  2e31dc:	4641      	mov	r1, r8
  2e31de:	1c38      	adds	r0, r7, #0
  2e31e0:	f000 ffe0 	bl	2e41a4 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  2e31e4:	682b      	ldr	r3, [r5, #0]
  2e31e6:	af05      	add	r7, sp, #20
  2e31e8:	4680      	mov	r8, r0
  2e31ea:	9305      	str	r3, [sp, #20]
  2e31ec:	686b      	ldr	r3, [r5, #4]
  2e31ee:	607b      	str	r3, [r7, #4]
  2e31f0:	68ab      	ldr	r3, [r5, #8]
  2e31f2:	ad08      	add	r5, sp, #32
  2e31f4:	1c28      	adds	r0, r5, #0
  2e31f6:	60bb      	str	r3, [r7, #8]
  2e31f8:	6a21      	ldr	r1, [r4, #32]
  2e31fa:	680b      	ldr	r3, [r1, #0]
  2e31fc:	6ddb      	ldr	r3, [r3, #92]
  2e31fe:	4798      	blx	r3
  2e3200:	68a3      	ldr	r3, [r4, #8]
  2e3202:	1c38      	adds	r0, r7, #0
  2e3204:	1c29      	adds	r1, r5, #0
  2e3206:	224b      	movs	r2, #75
  2e3208:	f000 ff7c 	bl	2e4104 <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  2e320c:	6833      	ldr	r3, [r6, #0]
  2e320e:	4443      	add	r3, r8
  2e3210:	6033      	str	r3, [r6, #0]
  2e3212:	9b22      	ldr	r3, [sp, #136]
  2e3214:	b01b      	add	sp, #108
  2e3216:	6018      	str	r0, [r3, #0]
  2e3218:	bc0c      	pop	{r2, r3}
  2e321a:	4690      	mov	r8, r2
  2e321c:	469a      	mov	sl, r3
  2e321e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e3220:	00390a4a 	.word	0x00390a4a
  2e3224:	00001b2c 	.word	0x00001b2c
