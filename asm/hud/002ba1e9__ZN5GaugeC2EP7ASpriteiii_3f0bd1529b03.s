/* _ZN5GaugeC2EP7ASpriteiii
 * Gauge::Gauge(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48397
 * Address: 0x002ba1e9  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48397
 * Status: analysis listing
 */

002ba1e8 <_ZN5GaugeC2EP7ASpriteiii>:
  2ba1e8:	b570      	push	{r4, r5, r6, lr}
  2ba1ea:	1c1e      	adds	r6, r3, #0
  2ba1ec:	4d2c      	ldr	r5, [pc, #176]	(2ba2a0 <_ZN5GaugeC2EP7ASpriteiii+0xb8>)
  2ba1ee:	2301      	movs	r3, #1
  2ba1f0:	1c04      	adds	r4, r0, #0
  2ba1f2:	f000 fadb 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2ba1f6:	4929      	ldr	r1, [pc, #164]	(2ba29c <_ZN5GaugeC2EP7ASpriteiii+0xb4>)
  2ba1f8:	4827      	ldr	r0, [pc, #156]	(2ba298 <_ZN5GaugeC2EP7ASpriteiii+0xb0>)
  2ba1fa:	4b2a      	ldr	r3, [pc, #168]	(2ba2a4 <_ZN5GaugeC2EP7ASpriteiii+0xbc>)
  2ba1fc:	447d      	add	r5, pc
  2ba1fe:	6720      	str	r0, [r4, #112]
  2ba200:	6761      	str	r1, [r4, #116]
  2ba202:	58eb      	ldr	r3, [r5, r3]
  2ba204:	2178      	movs	r1, #120
  2ba206:	6ae0      	ldr	r0, [r4, #44]
  2ba208:	1c1a      	adds	r2, r3, #0
  2ba20a:	3370      	adds	r3, #112
  2ba20c:	60a3      	str	r3, [r4, #8]
  2ba20e:	3208      	adds	r2, #8
  2ba210:	2300      	movs	r3, #0
  2ba212:	5463      	strb	r3, [r4, r1]
  2ba214:	6022      	str	r2, [r4, #0]
  2ba216:	2179      	movs	r1, #121
  2ba218:	324c      	adds	r2, #76
  2ba21a:	5463      	strb	r3, [r4, r1]
  2ba21c:	6062      	str	r2, [r4, #4]
  2ba21e:	21fa      	movs	r1, #250
  2ba220:	2201      	movs	r2, #1
  2ba222:	4252      	negs	r2, r2
  2ba224:	67e1      	str	r1, [r4, #124]
  2ba226:	2180      	movs	r1, #128
  2ba228:	5062      	str	r2, [r4, r1]
  2ba22a:	9904      	ldr	r1, [sp, #16]
  2ba22c:	66a2      	str	r2, [r4, #104]
  2ba22e:	66e2      	str	r2, [r4, #108]
  2ba230:	2288      	movs	r2, #136
  2ba232:	50a6      	str	r6, [r4, r2]
  2ba234:	228c      	movs	r2, #140
  2ba236:	50a1      	str	r1, [r4, r2]
  2ba238:	4a1b      	ldr	r2, [pc, #108]	(2ba2a8 <_ZN5GaugeC2EP7ASpriteiii+0xc0>)
  2ba23a:	6623      	str	r3, [r4, #96]
  2ba23c:	6663      	str	r3, [r4, #100]
  2ba23e:	63a2      	str	r2, [r4, #56]
  2ba240:	22fa      	movs	r2, #250
  2ba242:	0092      	lsls	r2, r2, #2
  2ba244:	63e2      	str	r2, [r4, #60]
  2ba246:	6363      	str	r3, [r4, #52]
  2ba248:	6b21      	ldr	r1, [r4, #48]
  2ba24a:	f0a9 f925 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2ba24e:	1c03      	adds	r3, r0, #0
  2ba250:	7d59      	ldrb	r1, [r3, #21]
  2ba252:	7d1a      	ldrb	r2, [r3, #20]
  2ba254:	6ae0      	ldr	r0, [r4, #44]
  2ba256:	0209      	lsls	r1, r1, #8
  2ba258:	4311      	orrs	r1, r2
  2ba25a:	0409      	lsls	r1, r1, #16
  2ba25c:	1409      	asrs	r1, r1, #16
  2ba25e:	f0a9 f923 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2ba262:	1c03      	adds	r3, r0, #0
  2ba264:	7859      	ldrb	r1, [r3, #1]
  2ba266:	781a      	ldrb	r2, [r3, #0]
  2ba268:	6ae0      	ldr	r0, [r4, #44]
  2ba26a:	0209      	lsls	r1, r1, #8
  2ba26c:	4311      	orrs	r1, r2
  2ba26e:	f0a9 f921 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2ba272:	79c3      	ldrb	r3, [r0, #7]
  2ba274:	7982      	ldrb	r2, [r0, #6]
  2ba276:	021b      	lsls	r3, r3, #8
  2ba278:	4313      	orrs	r3, r2
  2ba27a:	041b      	lsls	r3, r3, #16
  2ba27c:	141b      	asrs	r3, r3, #16
  2ba27e:	65a3      	str	r3, [r4, #88]
  2ba280:	7a43      	ldrb	r3, [r0, #9]
  2ba282:	7a02      	ldrb	r2, [r0, #8]
  2ba284:	1c20      	adds	r0, r4, #0
  2ba286:	021b      	lsls	r3, r3, #8
  2ba288:	4313      	orrs	r3, r2
  2ba28a:	041b      	lsls	r3, r3, #16
  2ba28c:	141b      	asrs	r3, r3, #16
  2ba28e:	65e3      	str	r3, [r4, #92]
  2ba290:	bd70      	pop	{r4, r5, r6, pc}
  2ba292:	46c0      	nop			(mov r8, r8)
  2ba294:	46c0      	nop			(mov r8, r8)
  2ba296:	46c0      	nop			(mov r8, r8)
  2ba298:	00000000 	.word	0x00000000
  2ba29c:	00000000 	.word	0x00000000
  2ba2a0:	003b9988 	.word	0x003b9988
  2ba2a4:	00000934 	.word	0x00000934
  2ba2a8:	00001770 	.word	0x00001770
