/* _ZN5GaugeC1EP7ASpriteiii
 * Gauge::Gauge(ASprite*, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67936
 * Address: 0x002ba121  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Gauge
 * Source file candidate: Gauge.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67936
 * Status: analysis listing
 */

002ba120 <_ZN5GaugeC1EP7ASpriteiii>:
  2ba120:	b570      	push	{r4, r5, r6, lr}
  2ba122:	1c1e      	adds	r6, r3, #0
  2ba124:	4d2c      	ldr	r5, [pc, #176]	(2ba1d8 <_ZN5GaugeC1EP7ASpriteiii+0xb8>)
  2ba126:	2301      	movs	r3, #1
  2ba128:	1c04      	adds	r4, r0, #0
  2ba12a:	f000 fb3f 	bl	2ba7ac <_ZN10HudElementC2EP7ASpriteib>
  2ba12e:	4929      	ldr	r1, [pc, #164]	(2ba1d4 <_ZN5GaugeC1EP7ASpriteiii+0xb4>)
  2ba130:	4827      	ldr	r0, [pc, #156]	(2ba1d0 <_ZN5GaugeC1EP7ASpriteiii+0xb0>)
  2ba132:	4b2a      	ldr	r3, [pc, #168]	(2ba1dc <_ZN5GaugeC1EP7ASpriteiii+0xbc>)
  2ba134:	447d      	add	r5, pc
  2ba136:	6720      	str	r0, [r4, #112]
  2ba138:	6761      	str	r1, [r4, #116]
  2ba13a:	58eb      	ldr	r3, [r5, r3]
  2ba13c:	2178      	movs	r1, #120
  2ba13e:	6ae0      	ldr	r0, [r4, #44]
  2ba140:	1c1a      	adds	r2, r3, #0
  2ba142:	3370      	adds	r3, #112
  2ba144:	60a3      	str	r3, [r4, #8]
  2ba146:	3208      	adds	r2, #8
  2ba148:	2300      	movs	r3, #0
  2ba14a:	5463      	strb	r3, [r4, r1]
  2ba14c:	6022      	str	r2, [r4, #0]
  2ba14e:	2179      	movs	r1, #121
  2ba150:	324c      	adds	r2, #76
  2ba152:	5463      	strb	r3, [r4, r1]
  2ba154:	6062      	str	r2, [r4, #4]
  2ba156:	21fa      	movs	r1, #250
  2ba158:	2201      	movs	r2, #1
  2ba15a:	4252      	negs	r2, r2
  2ba15c:	67e1      	str	r1, [r4, #124]
  2ba15e:	2180      	movs	r1, #128
  2ba160:	5062      	str	r2, [r4, r1]
  2ba162:	9904      	ldr	r1, [sp, #16]
  2ba164:	66a2      	str	r2, [r4, #104]
  2ba166:	66e2      	str	r2, [r4, #108]
  2ba168:	2288      	movs	r2, #136
  2ba16a:	50a6      	str	r6, [r4, r2]
  2ba16c:	228c      	movs	r2, #140
  2ba16e:	50a1      	str	r1, [r4, r2]
  2ba170:	4a1b      	ldr	r2, [pc, #108]	(2ba1e0 <_ZN5GaugeC1EP7ASpriteiii+0xc0>)
  2ba172:	6623      	str	r3, [r4, #96]
  2ba174:	6663      	str	r3, [r4, #100]
  2ba176:	63a2      	str	r2, [r4, #56]
  2ba178:	22fa      	movs	r2, #250
  2ba17a:	0092      	lsls	r2, r2, #2
  2ba17c:	63e2      	str	r2, [r4, #60]
  2ba17e:	6363      	str	r3, [r4, #52]
  2ba180:	6b21      	ldr	r1, [r4, #48]
  2ba182:	f0a9 f989 	bl	363498 <_ZNK7ASprite8GetFrameEi>
  2ba186:	1c03      	adds	r3, r0, #0
  2ba188:	7d59      	ldrb	r1, [r3, #21]
  2ba18a:	7d1a      	ldrb	r2, [r3, #20]
  2ba18c:	6ae0      	ldr	r0, [r4, #44]
  2ba18e:	0209      	lsls	r1, r1, #8
  2ba190:	4311      	orrs	r1, r2
  2ba192:	0409      	lsls	r1, r1, #16
  2ba194:	1409      	asrs	r1, r1, #16
  2ba196:	f0a9 f987 	bl	3634a8 <_ZNK7ASprite10GetFModuleEi>
  2ba19a:	1c03      	adds	r3, r0, #0
  2ba19c:	7859      	ldrb	r1, [r3, #1]
  2ba19e:	781a      	ldrb	r2, [r3, #0]
  2ba1a0:	6ae0      	ldr	r0, [r4, #44]
  2ba1a2:	0209      	lsls	r1, r1, #8
  2ba1a4:	4311      	orrs	r1, r2
  2ba1a6:	f0a9 f985 	bl	3634b4 <_ZNK7ASprite9GetModuleEi>
  2ba1aa:	79c3      	ldrb	r3, [r0, #7]
  2ba1ac:	7982      	ldrb	r2, [r0, #6]
  2ba1ae:	021b      	lsls	r3, r3, #8
  2ba1b0:	4313      	orrs	r3, r2
  2ba1b2:	041b      	lsls	r3, r3, #16
  2ba1b4:	141b      	asrs	r3, r3, #16
  2ba1b6:	65a3      	str	r3, [r4, #88]
  2ba1b8:	7a43      	ldrb	r3, [r0, #9]
  2ba1ba:	7a02      	ldrb	r2, [r0, #8]
  2ba1bc:	1c20      	adds	r0, r4, #0
  2ba1be:	021b      	lsls	r3, r3, #8
  2ba1c0:	4313      	orrs	r3, r2
  2ba1c2:	041b      	lsls	r3, r3, #16
  2ba1c4:	141b      	asrs	r3, r3, #16
  2ba1c6:	65e3      	str	r3, [r4, #92]
  2ba1c8:	bd70      	pop	{r4, r5, r6, pc}
  2ba1ca:	46c0      	nop			(mov r8, r8)
  2ba1cc:	46c0      	nop			(mov r8, r8)
  2ba1ce:	46c0      	nop			(mov r8, r8)
  2ba1d0:	00000000 	.word	0x00000000
  2ba1d4:	00000000 	.word	0x00000000
  2ba1d8:	003b9a50 	.word	0x003b9a50
  2ba1dc:	00000934 	.word	0x00000934
  2ba1e0:	00001770 	.word	0x00001770
