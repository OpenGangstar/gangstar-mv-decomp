/* _ZN11LevelObject14loadHighlightsEPKc
 * LevelObject::loadHighlights(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61348
 * Address: 0x002a2139  Size: 0x150
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:LevelObject
 * Source file candidate: LevelObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61348
 * Status: analysis listing
 */

002a2138 <_ZN11LevelObject14loadHighlightsEPKc>:
  2a2138:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a213a:	465f      	mov	r7, fp
  2a213c:	4656      	mov	r6, sl
  2a213e:	464d      	mov	r5, r9
  2a2140:	4644      	mov	r4, r8
  2a2142:	b4f0      	push	{r4, r5, r6, r7}
  2a2144:	4e46      	ldr	r6, [pc, #280]	(2a2260 <_ZN11LevelObject14loadHighlightsEPKc+0x128>)
  2a2146:	4a47      	ldr	r2, [pc, #284]	(2a2264 <_ZN11LevelObject14loadHighlightsEPKc+0x12c>)
  2a2148:	4c47      	ldr	r4, [pc, #284]	(2a2268 <_ZN11LevelObject14loadHighlightsEPKc+0x130>)
  2a214a:	447e      	add	r6, pc
  2a214c:	58b3      	ldr	r3, [r6, r2]
  2a214e:	44a5      	add	sp, r4
  2a2150:	9200      	str	r2, [sp, #0]
  2a2152:	4a46      	ldr	r2, [pc, #280]	(2a226c <_ZN11LevelObject14loadHighlightsEPKc+0x134>)
  2a2154:	681b      	ldr	r3, [r3, #0]
  2a2156:	1c01      	adds	r1, r0, #0
  2a2158:	446a      	add	r2, sp
  2a215a:	6013      	str	r3, [r2, #0]
  2a215c:	ab07      	add	r3, sp, #28
  2a215e:	1c18      	adds	r0, r3, #0
  2a2160:	2201      	movs	r2, #1
  2a2162:	469b      	mov	fp, r3
  2a2164:	f0c7 fec6 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  2a2168:	a903      	add	r1, sp, #12
  2a216a:	2200      	movs	r2, #0
  2a216c:	4688      	mov	r8, r1
  2a216e:	1c08      	adds	r0, r1, #0
  2a2170:	4659      	mov	r1, fp
  2a2172:	f0c7 fbeb 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  2a2176:	4640      	mov	r0, r8
  2a2178:	f0c7 fa74 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2a217c:	4a3c      	ldr	r2, [pc, #240]	(2a2270 <_ZN11LevelObject14loadHighlightsEPKc+0x138>)
  2a217e:	4682      	mov	sl, r0
  2a2180:	2302      	movs	r3, #2
  2a2182:	18b1      	adds	r1, r6, r2
  2a2184:	9201      	str	r2, [sp, #4]
  2a2186:	22ac      	movs	r2, #172
  2a2188:	0080      	lsls	r0, r0, #2
  2a218a:	0052      	lsls	r2, r2, #1
  2a218c:	f7df f9c8 	bl	281520 <_Z11CustomAllocjPKcii>
  2a2190:	4b38      	ldr	r3, [pc, #224]	(2a2274 <_ZN11LevelObject14loadHighlightsEPKc+0x13c>)
  2a2192:	4651      	mov	r1, sl
  2a2194:	4699      	mov	r9, r3
  2a2196:	58f3      	ldr	r3, [r6, r3]
  2a2198:	6018      	str	r0, [r3, #0]
  2a219a:	2900      	cmp	r1, #0
  2a219c:	dd1b      	ble.n	2a21d6 <_ZN11LevelObject14loadHighlightsEPKc+0x9e>
  2a219e:	2400      	movs	r4, #0
  2a21a0:	1c37      	adds	r7, r6, #0
  2a21a2:	4640      	mov	r0, r8
  2a21a4:	f0c7 fb96 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  2a21a8:	464b      	mov	r3, r9
  2a21aa:	58fa      	ldr	r2, [r7, r3]
  2a21ac:	1c05      	adds	r5, r0, #0
  2a21ae:	00a3      	lsls	r3, r4, #2
  2a21b0:	6816      	ldr	r6, [r2, #0]
  2a21b2:	18f6      	adds	r6, r6, r3
  2a21b4:	f011 fbb8 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  2a21b8:	1c29      	adds	r1, r5, #0
  2a21ba:	2206      	movs	r2, #6
  2a21bc:	2300      	movs	r3, #0
  2a21be:	f012 f84b 	bl	2b4258 <_ZN16SceneNodeManager16findOrCreatePoolEPKciPN6glitch7collada15CColladaFactoryE>
  2a21c2:	6030      	str	r0, [r6, #0]
  2a21c4:	2d00      	cmp	r5, #0
  2a21c6:	d002      	beq.n	2a21ce <_ZN11LevelObject14loadHighlightsEPKc+0x96>
  2a21c8:	1c28      	adds	r0, r5, #0
  2a21ca:	f7df f925 	bl	281418 <_ZdaPv>
  2a21ce:	3401      	adds	r4, #1
  2a21d0:	45a2      	cmp	sl, r4
  2a21d2:	dce6      	bgt.n	2a21a2 <_ZN11LevelObject14loadHighlightsEPKc+0x6a>
  2a21d4:	1c3e      	adds	r6, r7, #0
  2a21d6:	4640      	mov	r0, r8
  2a21d8:	f0c7 fa44 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2a21dc:	9a01      	ldr	r2, [sp, #4]
  2a21de:	2302      	movs	r3, #2
  2a21e0:	1c07      	adds	r7, r0, #0
  2a21e2:	18b1      	adds	r1, r6, r2
  2a21e4:	0080      	lsls	r0, r0, #2
  2a21e6:	4a24      	ldr	r2, [pc, #144]	(2a2278 <_ZN11LevelObject14loadHighlightsEPKc+0x140>)
  2a21e8:	f7df f99a 	bl	281520 <_Z11CustomAllocjPKcii>
  2a21ec:	4b23      	ldr	r3, [pc, #140]	(2a227c <_ZN11LevelObject14loadHighlightsEPKc+0x144>)
  2a21ee:	1c05      	adds	r5, r0, #0
  2a21f0:	469a      	mov	sl, r3
  2a21f2:	58f3      	ldr	r3, [r6, r3]
  2a21f4:	6018      	str	r0, [r3, #0]
  2a21f6:	2f00      	cmp	r7, #0
  2a21f8:	dd12      	ble.n	2a2220 <_ZN11LevelObject14loadHighlightsEPKc+0xe8>
  2a21fa:	4643      	mov	r3, r8
  2a21fc:	2400      	movs	r4, #0
  2a21fe:	46b8      	mov	r8, r7
  2a2200:	1c37      	adds	r7, r6, #0
  2a2202:	1c1e      	adds	r6, r3, #0
  2a2204:	e002      	b.n	2a220c <_ZN11LevelObject14loadHighlightsEPKc+0xd4>
  2a2206:	4651      	mov	r1, sl
  2a2208:	587b      	ldr	r3, [r7, r1]
  2a220a:	681d      	ldr	r5, [r3, #0]
  2a220c:	1c30      	adds	r0, r6, #0
  2a220e:	f0c7 fa29 	bl	369664 <_ZN10DataStream7ReadIntEv>
  2a2212:	00a3      	lsls	r3, r4, #2
  2a2214:	3401      	adds	r4, #1
  2a2216:	5158      	str	r0, [r3, r5]
  2a2218:	45a0      	cmp	r8, r4
  2a221a:	dcf4      	bgt.n	2a2206 <_ZN11LevelObject14loadHighlightsEPKc+0xce>
  2a221c:	46b0      	mov	r8, r6
  2a221e:	1c3e      	adds	r6, r7, #0
  2a2220:	4640      	mov	r0, r8
  2a2222:	f0c7 ff1d 	bl	36a060 <_ZN6Stream5CloseEv>
  2a2226:	4658      	mov	r0, fp
  2a2228:	f0c6 ff4e 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  2a222c:	4b14      	ldr	r3, [pc, #80]	(2a2280 <_ZN11LevelObject14loadHighlightsEPKc+0x148>)
  2a222e:	4658      	mov	r0, fp
  2a2230:	58f3      	ldr	r3, [r6, r3]
  2a2232:	3308      	adds	r3, #8
  2a2234:	9303      	str	r3, [sp, #12]
  2a2236:	f0c7 fec3 	bl	369fc0 <_ZN9ResStreamD1Ev>
  2a223a:	9a00      	ldr	r2, [sp, #0]
  2a223c:	490b      	ldr	r1, [pc, #44]	(2a226c <_ZN11LevelObject14loadHighlightsEPKc+0x134>)
  2a223e:	58b3      	ldr	r3, [r6, r2]
  2a2240:	4469      	add	r1, sp
  2a2242:	680a      	ldr	r2, [r1, #0]
  2a2244:	681b      	ldr	r3, [r3, #0]
  2a2246:	429a      	cmp	r2, r3
  2a2248:	d107      	bne.n	2a225a <_ZN11LevelObject14loadHighlightsEPKc+0x122>
  2a224a:	4b0e      	ldr	r3, [pc, #56]	(2a2284 <_ZN11LevelObject14loadHighlightsEPKc+0x14c>)
  2a224c:	449d      	add	sp, r3
  2a224e:	bc3c      	pop	{r2, r3, r4, r5}
  2a2250:	4690      	mov	r8, r2
  2a2252:	4699      	mov	r9, r3
  2a2254:	46a2      	mov	sl, r4
  2a2256:	46ab      	mov	fp, r5
  2a2258:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a225a:	f7dc eafa 	blx	27e850 <_stack+0x1fe850>
  2a225e:	46c0      	nop			(mov r8, r8)
  2a2260:	003d1a3a 	.word	0x003d1a3a
  2a2264:	00002ec8 	.word	0x00002ec8
  2a2268:	fffffbbc 	.word	0xfffffbbc
  2a226c:	0000043c 	.word	0x0000043c
  2a2270:	fff45860 	.word	0xfff45860
  2a2274:	000030b4 	.word	0x000030b4
  2a2278:	00000161 	.word	0x00000161
  2a227c:	00000ecc 	.word	0x00000ecc
  2a2280:	00002348 	.word	0x00002348
  2a2284:	00000444 	.word	0x00000444
