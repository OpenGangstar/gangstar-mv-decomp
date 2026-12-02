/* _ZN11CHudManager15setSteeringModeENS_12SteeringModeE
 * CHudManager::setSteeringMode(CHudManager::SteeringMode)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55191
 * Address: 0x002c20b1  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager; source-marker subsystem differs:input
 * Source file candidate: FlyingControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55191
 * Status: analysis listing
 */

002c20b0 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE>:
  2c20b0:	b510      	push	{r4, lr}
  2c20b2:	2380      	movs	r3, #128
  2c20b4:	031b      	lsls	r3, r3, #12
  2c20b6:	1c04      	adds	r4, r0, #0
  2c20b8:	61c1      	str	r1, [r0, #28]
  2c20ba:	4299      	cmp	r1, r3
  2c20bc:	d054      	beq.n	2c2168 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xb8>
  2c20be:	2380      	movs	r3, #128
  2c20c0:	041b      	lsls	r3, r3, #16
  2c20c2:	4299      	cmp	r1, r3
  2c20c4:	d046      	beq.n	2c2154 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xa4>
  2c20c6:	2902      	cmp	r1, #2
  2c20c8:	d026      	beq.n	2c2118 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x68>
  2c20ca:	68c3      	ldr	r3, [r0, #12]
  2c20cc:	2201      	movs	r2, #1
  2c20ce:	6898      	ldr	r0, [r3, #8]
  2c20d0:	4302      	orrs	r2, r0
  2c20d2:	609a      	str	r2, [r3, #8]
  2c20d4:	68e3      	ldr	r3, [r4, #12]
  2c20d6:	4a2c      	ldr	r2, [pc, #176]	(2c2188 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xd8>)
  2c20d8:	6898      	ldr	r0, [r3, #8]
  2c20da:	4002      	ands	r2, r0
  2c20dc:	609a      	str	r2, [r3, #8]
  2c20de:	2380      	movs	r3, #128
  2c20e0:	041b      	lsls	r3, r3, #16
  2c20e2:	4299      	cmp	r1, r3
  2c20e4:	d025      	beq.n	2c2132 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x82>
  2c20e6:	68e0      	ldr	r0, [r4, #12]
  2c20e8:	4b28      	ldr	r3, [pc, #160]	(2c218c <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xdc>)
  2c20ea:	6882      	ldr	r2, [r0, #8]
  2c20ec:	1c19      	adds	r1, r3, #0
  2c20ee:	4011      	ands	r1, r2
  2c20f0:	4299      	cmp	r1, r3
  2c20f2:	d043      	beq.n	2c217c <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xcc>
  2c20f4:	4b26      	ldr	r3, [pc, #152]	(2c2190 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xe0>)
  2c20f6:	401a      	ands	r2, r3
  2c20f8:	429a      	cmp	r2, r3
  2c20fa:	d03f      	beq.n	2c217c <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xcc>
  2c20fc:	6803      	ldr	r3, [r0, #0]
  2c20fe:	689b      	ldr	r3, [r3, #8]
  2c2100:	4798      	blx	r3
  2c2102:	2800      	cmp	r0, #0
  2c2104:	d007      	beq.n	2c2116 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x66>
  2c2106:	68e0      	ldr	r0, [r4, #12]
  2c2108:	6803      	ldr	r3, [r0, #0]
  2c210a:	685b      	ldr	r3, [r3, #4]
  2c210c:	4798      	blx	r3
  2c210e:	68e0      	ldr	r0, [r4, #12]
  2c2110:	6803      	ldr	r3, [r0, #0]
  2c2112:	681b      	ldr	r3, [r3, #0]
  2c2114:	4798      	blx	r3
  2c2116:	bd10      	pop	{r4, pc}
  2c2118:	68c3      	ldr	r3, [r0, #12]
  2c211a:	689a      	ldr	r2, [r3, #8]
  2c211c:	430a      	orrs	r2, r1
  2c211e:	609a      	str	r2, [r3, #8]
  2c2120:	68c3      	ldr	r3, [r0, #12]
  2c2122:	4a1c      	ldr	r2, [pc, #112]	(2c2194 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xe4>)
  2c2124:	6898      	ldr	r0, [r3, #8]
  2c2126:	4002      	ands	r2, r0
  2c2128:	609a      	str	r2, [r3, #8]
  2c212a:	2380      	movs	r3, #128
  2c212c:	041b      	lsls	r3, r3, #16
  2c212e:	4299      	cmp	r1, r3
  2c2130:	d1d9      	bne.n	2c20e6 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x36>
  2c2132:	68e0      	ldr	r0, [r4, #12]
  2c2134:	4b18      	ldr	r3, [pc, #96]	(2c2198 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xe8>)
  2c2136:	6882      	ldr	r2, [r0, #8]
  2c2138:	1c19      	adds	r1, r3, #0
  2c213a:	4011      	ands	r1, r2
  2c213c:	4299      	cmp	r1, r3
  2c213e:	d003      	beq.n	2c2148 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x98>
  2c2140:	4b16      	ldr	r3, [pc, #88]	(2c219c <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xec>)
  2c2142:	401a      	ands	r2, r3
  2c2144:	429a      	cmp	r2, r3
  2c2146:	d1d9      	bne.n	2c20fc <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x4c>
  2c2148:	1c20      	adds	r0, r4, #0
  2c214a:	4910      	ldr	r1, [pc, #64]	(2c218c <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xdc>)
  2c214c:	f7ff ff66 	bl	2c201c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  2c2150:	68e0      	ldr	r0, [r4, #12]
  2c2152:	e7d3      	b.n	2c20fc <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x4c>
  2c2154:	68c3      	ldr	r3, [r0, #12]
  2c2156:	689a      	ldr	r2, [r3, #8]
  2c2158:	430a      	orrs	r2, r1
  2c215a:	609a      	str	r2, [r3, #8]
  2c215c:	68c3      	ldr	r3, [r0, #12]
  2c215e:	4a10      	ldr	r2, [pc, #64]	(2c21a0 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xf0>)
  2c2160:	6898      	ldr	r0, [r3, #8]
  2c2162:	4002      	ands	r2, r0
  2c2164:	609a      	str	r2, [r3, #8]
  2c2166:	e7ba      	b.n	2c20de <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x2e>
  2c2168:	68c3      	ldr	r3, [r0, #12]
  2c216a:	689a      	ldr	r2, [r3, #8]
  2c216c:	430a      	orrs	r2, r1
  2c216e:	609a      	str	r2, [r3, #8]
  2c2170:	68c3      	ldr	r3, [r0, #12]
  2c2172:	4a0c      	ldr	r2, [pc, #48]	(2c21a4 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xf4>)
  2c2174:	6898      	ldr	r0, [r3, #8]
  2c2176:	4002      	ands	r2, r0
  2c2178:	609a      	str	r2, [r3, #8]
  2c217a:	e7b0      	b.n	2c20de <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x2e>
  2c217c:	1c20      	adds	r0, r4, #0
  2c217e:	4906      	ldr	r1, [pc, #24]	(2c2198 <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0xe8>)
  2c2180:	f7ff ff4c 	bl	2c201c <_ZN11CHudManager15setThrottleModeENS_12ThrottleModeE>
  2c2184:	68e0      	ldr	r0, [r4, #12]
  2c2186:	e7b9      	b.n	2c20fc <_ZN11CHudManager15setSteeringModeENS_12SteeringModeE+0x4c>
  2c2188:	ff77fffd 	.word	0xff77fffd
  2c218c:	00300008 	.word	0x00300008
  2c2190:	00200008 	.word	0x00200008
  2c2194:	ff77fffe 	.word	0xff77fffe
  2c2198:	0000c004 	.word	0x0000c004
  2c219c:	00008004 	.word	0x00008004
  2c21a0:	fff7fffc 	.word	0xfff7fffc
  2c21a4:	ff7ffffc 	.word	0xff7ffffc
