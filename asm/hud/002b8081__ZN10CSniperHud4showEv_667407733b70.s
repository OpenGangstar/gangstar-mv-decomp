/* _ZN10CSniperHud4showEv
 * CSniperHud::show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56327
 * Address: 0x002b8081  Size: 0x16a
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CSniperHud
 * Source file candidate: SniperHud.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56327
 * Status: analysis listing
 */

002b8080 <_ZN10CSniperHud4showEv>:
  2b8080:	b510      	push	{r4, lr}
  2b8082:	6883      	ldr	r3, [r0, #8]
  2b8084:	2101      	movs	r1, #1
  2b8086:	1c04      	adds	r4, r0, #0
  2b8088:	7101      	strb	r1, [r0, #4]
  2b808a:	68c2      	ldr	r2, [r0, #12]
  2b808c:	420b      	tst	r3, r1
  2b808e:	d000      	beq.n	2b8092 <_ZN10CSniperHud4showEv+0x12>
  2b8090:	e0a3      	b.n	2b81da <_ZN10CSniperHud4showEv+0x15a>
  2b8092:	0699      	lsls	r1, r3, #26
  2b8094:	d500      	bpl.n	2b8098 <_ZN10CSniperHud4showEv+0x18>
  2b8096:	e098      	b.n	2b81ca <_ZN10CSniperHud4showEv+0x14a>
  2b8098:	0159      	lsls	r1, r3, #5
  2b809a:	d500      	bpl.n	2b809e <_ZN10CSniperHud4showEv+0x1e>
  2b809c:	e08d      	b.n	2b81ba <_ZN10CSniperHud4showEv+0x13a>
  2b809e:	0659      	lsls	r1, r3, #25
  2b80a0:	d500      	bpl.n	2b80a4 <_ZN10CSniperHud4showEv+0x24>
  2b80a2:	e082      	b.n	2b81aa <_ZN10CSniperHud4showEv+0x12a>
  2b80a4:	0619      	lsls	r1, r3, #24
  2b80a6:	d500      	bpl.n	2b80aa <_ZN10CSniperHud4showEv+0x2a>
  2b80a8:	e076      	b.n	2b8198 <_ZN10CSniperHud4showEv+0x118>
  2b80aa:	0559      	lsls	r1, r3, #21
  2b80ac:	d500      	bpl.n	2b80b0 <_ZN10CSniperHud4showEv+0x30>
  2b80ae:	e06a      	b.n	2b8186 <_ZN10CSniperHud4showEv+0x106>
  2b80b0:	0099      	lsls	r1, r3, #2
  2b80b2:	d45f      	bmi.n	2b8174 <_ZN10CSniperHud4showEv+0xf4>
  2b80b4:	0119      	lsls	r1, r3, #4
  2b80b6:	d454      	bmi.n	2b8162 <_ZN10CSniperHud4showEv+0xe2>
  2b80b8:	0499      	lsls	r1, r3, #18
  2b80ba:	d449      	bmi.n	2b8150 <_ZN10CSniperHud4showEv+0xd0>
  2b80bc:	04d9      	lsls	r1, r3, #19
  2b80be:	d43e      	bmi.n	2b813e <_ZN10CSniperHud4showEv+0xbe>
  2b80c0:	05d9      	lsls	r1, r3, #23
  2b80c2:	d433      	bmi.n	2b812c <_ZN10CSniperHud4showEv+0xac>
  2b80c4:	0199      	lsls	r1, r3, #6
  2b80c6:	d428      	bmi.n	2b811a <_ZN10CSniperHud4showEv+0x9a>
  2b80c8:	00d9      	lsls	r1, r3, #3
  2b80ca:	d41d      	bmi.n	2b8108 <_ZN10CSniperHud4showEv+0x88>
  2b80cc:	0059      	lsls	r1, r3, #1
  2b80ce:	d407      	bmi.n	2b80e0 <_ZN10CSniperHud4showEv+0x60>
  2b80d0:	07d3      	lsls	r3, r2, #31
  2b80d2:	d504      	bpl.n	2b80de <_ZN10CSniperHud4showEv+0x5e>
  2b80d4:	6923      	ldr	r3, [r4, #16]
  2b80d6:	6fd8      	ldr	r0, [r3, #124]
  2b80d8:	6803      	ldr	r3, [r0, #0]
  2b80da:	691b      	ldr	r3, [r3, #16]
  2b80dc:	4798      	blx	r3
  2b80de:	bd10      	pop	{r4, pc}
  2b80e0:	6922      	ldr	r2, [r4, #16]
  2b80e2:	2380      	movs	r3, #128
  2b80e4:	58d0      	ldr	r0, [r2, r3]
  2b80e6:	6803      	ldr	r3, [r0, #0]
  2b80e8:	691b      	ldr	r3, [r3, #16]
  2b80ea:	4798      	blx	r3
  2b80ec:	6922      	ldr	r2, [r4, #16]
  2b80ee:	2388      	movs	r3, #136
  2b80f0:	58d0      	ldr	r0, [r2, r3]
  2b80f2:	6803      	ldr	r3, [r0, #0]
  2b80f4:	691b      	ldr	r3, [r3, #16]
  2b80f6:	4798      	blx	r3
  2b80f8:	6922      	ldr	r2, [r4, #16]
  2b80fa:	238c      	movs	r3, #140
  2b80fc:	58d0      	ldr	r0, [r2, r3]
  2b80fe:	6803      	ldr	r3, [r0, #0]
  2b8100:	691b      	ldr	r3, [r3, #16]
  2b8102:	4798      	blx	r3
  2b8104:	68e2      	ldr	r2, [r4, #12]
  2b8106:	e7e3      	b.n	2b80d0 <_ZN10CSniperHud4showEv+0x50>
  2b8108:	6922      	ldr	r2, [r4, #16]
  2b810a:	23c0      	movs	r3, #192
  2b810c:	58d0      	ldr	r0, [r2, r3]
  2b810e:	6803      	ldr	r3, [r0, #0]
  2b8110:	691b      	ldr	r3, [r3, #16]
  2b8112:	4798      	blx	r3
  2b8114:	68a3      	ldr	r3, [r4, #8]
  2b8116:	68e2      	ldr	r2, [r4, #12]
  2b8118:	e7d8      	b.n	2b80cc <_ZN10CSniperHud4showEv+0x4c>
  2b811a:	6922      	ldr	r2, [r4, #16]
  2b811c:	23b0      	movs	r3, #176
  2b811e:	58d0      	ldr	r0, [r2, r3]
  2b8120:	6803      	ldr	r3, [r0, #0]
  2b8122:	691b      	ldr	r3, [r3, #16]
  2b8124:	4798      	blx	r3
  2b8126:	68a3      	ldr	r3, [r4, #8]
  2b8128:	68e2      	ldr	r2, [r4, #12]
  2b812a:	e7cd      	b.n	2b80c8 <_ZN10CSniperHud4showEv+0x48>
  2b812c:	6922      	ldr	r2, [r4, #16]
  2b812e:	23d0      	movs	r3, #208
  2b8130:	58d0      	ldr	r0, [r2, r3]
  2b8132:	6803      	ldr	r3, [r0, #0]
  2b8134:	691b      	ldr	r3, [r3, #16]
  2b8136:	4798      	blx	r3
  2b8138:	68a3      	ldr	r3, [r4, #8]
  2b813a:	68e2      	ldr	r2, [r4, #12]
  2b813c:	e7c2      	b.n	2b80c4 <_ZN10CSniperHud4showEv+0x44>
  2b813e:	6922      	ldr	r2, [r4, #16]
  2b8140:	23bc      	movs	r3, #188
  2b8142:	58d0      	ldr	r0, [r2, r3]
  2b8144:	6803      	ldr	r3, [r0, #0]
  2b8146:	691b      	ldr	r3, [r3, #16]
  2b8148:	4798      	blx	r3
  2b814a:	68a3      	ldr	r3, [r4, #8]
  2b814c:	68e2      	ldr	r2, [r4, #12]
  2b814e:	e7b7      	b.n	2b80c0 <_ZN10CSniperHud4showEv+0x40>
  2b8150:	6922      	ldr	r2, [r4, #16]
  2b8152:	23b4      	movs	r3, #180
  2b8154:	58d0      	ldr	r0, [r2, r3]
  2b8156:	6803      	ldr	r3, [r0, #0]
  2b8158:	691b      	ldr	r3, [r3, #16]
  2b815a:	4798      	blx	r3
  2b815c:	68a3      	ldr	r3, [r4, #8]
  2b815e:	68e2      	ldr	r2, [r4, #12]
  2b8160:	e7ac      	b.n	2b80bc <_ZN10CSniperHud4showEv+0x3c>
  2b8162:	6922      	ldr	r2, [r4, #16]
  2b8164:	23a8      	movs	r3, #168
  2b8166:	58d0      	ldr	r0, [r2, r3]
  2b8168:	6803      	ldr	r3, [r0, #0]
  2b816a:	691b      	ldr	r3, [r3, #16]
  2b816c:	4798      	blx	r3
  2b816e:	68a3      	ldr	r3, [r4, #8]
  2b8170:	68e2      	ldr	r2, [r4, #12]
  2b8172:	e7a1      	b.n	2b80b8 <_ZN10CSniperHud4showEv+0x38>
  2b8174:	6922      	ldr	r2, [r4, #16]
  2b8176:	23a4      	movs	r3, #164
  2b8178:	58d0      	ldr	r0, [r2, r3]
  2b817a:	6803      	ldr	r3, [r0, #0]
  2b817c:	691b      	ldr	r3, [r3, #16]
  2b817e:	4798      	blx	r3
  2b8180:	68a3      	ldr	r3, [r4, #8]
  2b8182:	68e2      	ldr	r2, [r4, #12]
  2b8184:	e796      	b.n	2b80b4 <_ZN10CSniperHud4showEv+0x34>
  2b8186:	6922      	ldr	r2, [r4, #16]
  2b8188:	23a0      	movs	r3, #160
  2b818a:	58d0      	ldr	r0, [r2, r3]
  2b818c:	6803      	ldr	r3, [r0, #0]
  2b818e:	691b      	ldr	r3, [r3, #16]
  2b8190:	4798      	blx	r3
  2b8192:	68a3      	ldr	r3, [r4, #8]
  2b8194:	68e2      	ldr	r2, [r4, #12]
  2b8196:	e78b      	b.n	2b80b0 <_ZN10CSniperHud4showEv+0x30>
  2b8198:	6922      	ldr	r2, [r4, #16]
  2b819a:	239c      	movs	r3, #156
  2b819c:	58d0      	ldr	r0, [r2, r3]
  2b819e:	6803      	ldr	r3, [r0, #0]
  2b81a0:	691b      	ldr	r3, [r3, #16]
  2b81a2:	4798      	blx	r3
  2b81a4:	68a3      	ldr	r3, [r4, #8]
  2b81a6:	68e2      	ldr	r2, [r4, #12]
  2b81a8:	e77f      	b.n	2b80aa <_ZN10CSniperHud4showEv+0x2a>
  2b81aa:	6923      	ldr	r3, [r4, #16]
  2b81ac:	6d18      	ldr	r0, [r3, #80]
  2b81ae:	6803      	ldr	r3, [r0, #0]
  2b81b0:	691b      	ldr	r3, [r3, #16]
  2b81b2:	4798      	blx	r3
  2b81b4:	68a3      	ldr	r3, [r4, #8]
  2b81b6:	68e2      	ldr	r2, [r4, #12]
  2b81b8:	e774      	b.n	2b80a4 <_ZN10CSniperHud4showEv+0x24>
  2b81ba:	6923      	ldr	r3, [r4, #16]
  2b81bc:	6cd8      	ldr	r0, [r3, #76]
  2b81be:	6803      	ldr	r3, [r0, #0]
  2b81c0:	691b      	ldr	r3, [r3, #16]
  2b81c2:	4798      	blx	r3
  2b81c4:	68a3      	ldr	r3, [r4, #8]
  2b81c6:	68e2      	ldr	r2, [r4, #12]
  2b81c8:	e769      	b.n	2b809e <_ZN10CSniperHud4showEv+0x1e>
  2b81ca:	6923      	ldr	r3, [r4, #16]
  2b81cc:	6c98      	ldr	r0, [r3, #72]
  2b81ce:	6803      	ldr	r3, [r0, #0]
  2b81d0:	691b      	ldr	r3, [r3, #16]
  2b81d2:	4798      	blx	r3
  2b81d4:	68a3      	ldr	r3, [r4, #8]
  2b81d6:	68e2      	ldr	r2, [r4, #12]
  2b81d8:	e75e      	b.n	2b8098 <_ZN10CSniperHud4showEv+0x18>
  2b81da:	6903      	ldr	r3, [r0, #16]
  2b81dc:	6a98      	ldr	r0, [r3, #40]
  2b81de:	6803      	ldr	r3, [r0, #0]
  2b81e0:	691b      	ldr	r3, [r3, #16]
  2b81e2:	4798      	blx	r3
  2b81e4:	68a3      	ldr	r3, [r4, #8]
  2b81e6:	68e2      	ldr	r2, [r4, #12]
  2b81e8:	e753      	b.n	2b8092 <_ZN10CSniperHud4showEv+0x12>
