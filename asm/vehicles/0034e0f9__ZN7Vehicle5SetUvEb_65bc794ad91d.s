/* _ZN7Vehicle5SetUvEb
 * Vehicle::SetUv(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59337
 * Address: 0x0034e0f9  Size: 0x1cc
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59337
 * Status: analysis listing
 */

0034e0f8 <_ZN7Vehicle5SetUvEb>:
  34e0f8:	b5f0      	push	{r4, r5, r6, r7, lr}
  34e0fa:	465f      	mov	r7, fp
  34e0fc:	4656      	mov	r6, sl
  34e0fe:	464d      	mov	r5, r9
  34e100:	4644      	mov	r4, r8
  34e102:	b4f0      	push	{r4, r5, r6, r7}
  34e104:	4b6b      	ldr	r3, [pc, #428]	(34e2b4 <_ZN7Vehicle5SetUvEb+0x1bc>)
  34e106:	1c05      	adds	r5, r0, #0
  34e108:	486b      	ldr	r0, [pc, #428]	(34e2b8 <_ZN7Vehicle5SetUvEb+0x1c0>)
  34e10a:	b08b      	sub	sp, #44
  34e10c:	447b      	add	r3, pc
  34e10e:	aa05      	add	r2, sp, #20
  34e110:	1818      	adds	r0, r3, r0
  34e112:	6050      	str	r0, [r2, #4]
  34e114:	9103      	str	r1, [sp, #12]
  34e116:	4869      	ldr	r0, [pc, #420]	(34e2bc <_ZN7Vehicle5SetUvEb+0x1c4>)
  34e118:	4969      	ldr	r1, [pc, #420]	(34e2c0 <_ZN7Vehicle5SetUvEb+0x1c8>)
  34e11a:	ac06      	add	r4, sp, #24
  34e11c:	1859      	adds	r1, r3, r1
  34e11e:	181b      	adds	r3, r3, r0
  34e120:	6093      	str	r3, [r2, #8]
  34e122:	9105      	str	r1, [sp, #20]
  34e124:	aa08      	add	r2, sp, #32
  34e126:	6928      	ldr	r0, [r5, #16]
  34e128:	1c16      	adds	r6, r2, #0
  34e12a:	f09c fae3 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34e12e:	2800      	cmp	r0, #0
  34e130:	d108      	bne.n	34e144 <_ZN7Vehicle5SetUvEb+0x4c>
  34e132:	42a6      	cmp	r6, r4
  34e134:	d100      	bne.n	34e138 <_ZN7Vehicle5SetUvEb+0x40>
  34e136:	e08f      	b.n	34e258 <_ZN7Vehicle5SetUvEb+0x160>
  34e138:	cc02      	ldmia	r4!, {r1}
  34e13a:	6928      	ldr	r0, [r5, #16]
  34e13c:	f09c fada 	bl	3ea6f4 <_ZN6glitch5scene10ISceneNode19getSceneNodeFromUIDEPKc>
  34e140:	2800      	cmp	r0, #0
  34e142:	d0f6      	beq.n	34e132 <_ZN7Vehicle5SetUvEb+0x3a>
  34e144:	6802      	ldr	r2, [r0, #0]
  34e146:	ab09      	add	r3, sp, #36
  34e148:	469a      	mov	sl, r3
  34e14a:	23f8      	movs	r3, #248
  34e14c:	1c01      	adds	r1, r0, #0
  34e14e:	58d3      	ldr	r3, [r2, r3]
  34e150:	4650      	mov	r0, sl
  34e152:	4798      	blx	r3
  34e154:	9809      	ldr	r0, [sp, #36]
  34e156:	271f      	movs	r7, #31
  34e158:	46bb      	mov	fp, r7
  34e15a:	6803      	ldr	r3, [r0, #0]
  34e15c:	1c37      	adds	r7, r6, #0
  34e15e:	691b      	ldr	r3, [r3, #16]
  34e160:	4798      	blx	r3
  34e162:	4681      	mov	r9, r0
  34e164:	464a      	mov	r2, r9
  34e166:	3a01      	subs	r2, #1
  34e168:	4691      	mov	r9, r2
  34e16a:	d470      	bmi.n	34e24e <_ZN7Vehicle5SetUvEb+0x156>
  34e16c:	4652      	mov	r2, sl
  34e16e:	6811      	ldr	r1, [r2, #0]
  34e170:	1c38      	adds	r0, r7, #0
  34e172:	464a      	mov	r2, r9
  34e174:	680b      	ldr	r3, [r1, #0]
  34e176:	695b      	ldr	r3, [r3, #20]
  34e178:	4798      	blx	r3
  34e17a:	683b      	ldr	r3, [r7, #0]
  34e17c:	689e      	ldr	r6, [r3, #8]
  34e17e:	4698      	mov	r8, r3
  34e180:	7b34      	ldrb	r4, [r6, #12]
  34e182:	68b5      	ldr	r5, [r6, #8]
  34e184:	2c01      	cmp	r4, #1
  34e186:	d958      	bls.n	34e23a <_ZN7Vehicle5SetUvEb+0x142>
  34e188:	9903      	ldr	r1, [sp, #12]
  34e18a:	2320      	movs	r3, #32
  34e18c:	2900      	cmp	r1, #0
  34e18e:	d000      	beq.n	34e192 <_ZN7Vehicle5SetUvEb+0x9a>
  34e190:	e072      	b.n	34e278 <_ZN7Vehicle5SetUvEb+0x180>
  34e192:	1c34      	adds	r4, r6, #0
  34e194:	3414      	adds	r4, #20
  34e196:	18e4      	adds	r4, r4, r3
  34e198:	2103      	movs	r1, #3
  34e19a:	6820      	ldr	r0, [r4, #0]
  34e19c:	f0dd f9c8 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  34e1a0:	6863      	ldr	r3, [r4, #4]
  34e1a2:	4641      	mov	r1, r8
  34e1a4:	18c6      	adds	r6, r0, r3
  34e1a6:	688b      	ldr	r3, [r1, #8]
  34e1a8:	2000      	movs	r0, #0
  34e1aa:	6a5a      	ldr	r2, [r3, #36]
  34e1ac:	4690      	mov	r8, r2
  34e1ae:	2a00      	cmp	r2, #0
  34e1b0:	d004      	beq.n	34e1bc <_ZN7Vehicle5SetUvEb+0xc4>
  34e1b2:	1c11      	adds	r1, r2, #0
  34e1b4:	6852      	ldr	r2, [r2, #4]
  34e1b6:	3201      	adds	r2, #1
  34e1b8:	604a      	str	r2, [r1, #4]
  34e1ba:	6a58      	ldr	r0, [r3, #36]
  34e1bc:	2104      	movs	r1, #4
  34e1be:	f0dd f9b7 	bl	42b530 <_ZN6glitch5video7IBuffer3mapENS0_19E_BUFFER_MAP_ACCESSE>
  34e1c2:	2d00      	cmp	r5, #0
  34e1c4:	d016      	beq.n	34e1f4 <_ZN7Vehicle5SetUvEb+0xfc>
  34e1c6:	89e2      	ldrh	r2, [r4, #14]
  34e1c8:	2300      	movs	r3, #0
  34e1ca:	9701      	str	r7, [sp, #4]
  34e1cc:	4694      	mov	ip, r2
  34e1ce:	2200      	movs	r2, #0
  34e1d0:	e001      	b.n	34e1d6 <_ZN7Vehicle5SetUvEb+0xde>
  34e1d2:	89e1      	ldrh	r1, [r4, #14]
  34e1d4:	468c      	mov	ip, r1
  34e1d6:	1c17      	adds	r7, r2, #0
  34e1d8:	00d1      	lsls	r1, r2, #3
  34e1da:	4662      	mov	r2, ip
  34e1dc:	437a      	muls	r2, r7
  34e1de:	1841      	adds	r1, r0, r1
  34e1e0:	18b2      	adds	r2, r6, r2
  34e1e2:	6817      	ldr	r7, [r2, #0]
  34e1e4:	6852      	ldr	r2, [r2, #4]
  34e1e6:	3301      	adds	r3, #1
  34e1e8:	600f      	str	r7, [r1, #0]
  34e1ea:	604a      	str	r2, [r1, #4]
  34e1ec:	1c1a      	adds	r2, r3, #0
  34e1ee:	42ab      	cmp	r3, r5
  34e1f0:	d1ef      	bne.n	34e1d2 <_ZN7Vehicle5SetUvEb+0xda>
  34e1f2:	9f01      	ldr	r7, [sp, #4]
  34e1f4:	2800      	cmp	r0, #0
  34e1f6:	d00b      	beq.n	34e210 <_ZN7Vehicle5SetUvEb+0x118>
  34e1f8:	4642      	mov	r2, r8
  34e1fa:	7dd3      	ldrb	r3, [r2, #23]
  34e1fc:	465a      	mov	r2, fp
  34e1fe:	401a      	ands	r2, r3
  34e200:	2a01      	cmp	r2, #1
  34e202:	d944      	bls.n	34e28e <_ZN7Vehicle5SetUvEb+0x196>
  34e204:	4659      	mov	r1, fp
  34e206:	3a01      	subs	r2, #1
  34e208:	438b      	bics	r3, r1
  34e20a:	4313      	orrs	r3, r2
  34e20c:	4642      	mov	r2, r8
  34e20e:	75d3      	strb	r3, [r2, #23]
  34e210:	4642      	mov	r2, r8
  34e212:	2a00      	cmp	r2, #0
  34e214:	d002      	beq.n	34e21c <_ZN7Vehicle5SetUvEb+0x124>
  34e216:	4640      	mov	r0, r8
  34e218:	f733 ff68 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34e21c:	2e00      	cmp	r6, #0
  34e21e:	d028      	beq.n	34e272 <_ZN7Vehicle5SetUvEb+0x17a>
  34e220:	6824      	ldr	r4, [r4, #0]
  34e222:	465a      	mov	r2, fp
  34e224:	7de3      	ldrb	r3, [r4, #23]
  34e226:	401a      	ands	r2, r3
  34e228:	2a01      	cmp	r2, #1
  34e22a:	d91c      	bls.n	34e266 <_ZN7Vehicle5SetUvEb+0x16e>
  34e22c:	4659      	mov	r1, fp
  34e22e:	3a01      	subs	r2, #1
  34e230:	438b      	bics	r3, r1
  34e232:	4313      	orrs	r3, r2
  34e234:	75e3      	strb	r3, [r4, #23]
  34e236:	683a      	ldr	r2, [r7, #0]
  34e238:	4690      	mov	r8, r2
  34e23a:	4641      	mov	r1, r8
  34e23c:	2900      	cmp	r1, #0
  34e23e:	d091      	beq.n	34e164 <_ZN7Vehicle5SetUvEb+0x6c>
  34e240:	4640      	mov	r0, r8
  34e242:	f733 ff53 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34e246:	464a      	mov	r2, r9
  34e248:	3a01      	subs	r2, #1
  34e24a:	4691      	mov	r9, r2
  34e24c:	d58e      	bpl.n	34e16c <_ZN7Vehicle5SetUvEb+0x74>
  34e24e:	9809      	ldr	r0, [sp, #36]
  34e250:	2800      	cmp	r0, #0
  34e252:	d001      	beq.n	34e258 <_ZN7Vehicle5SetUvEb+0x160>
  34e254:	f733 ff4a 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  34e258:	b00b      	add	sp, #44
  34e25a:	bc3c      	pop	{r2, r3, r4, r5}
  34e25c:	4690      	mov	r8, r2
  34e25e:	4699      	mov	r9, r3
  34e260:	46a2      	mov	sl, r4
  34e262:	46ab      	mov	fp, r5
  34e264:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34e266:	7da3      	ldrb	r3, [r4, #22]
  34e268:	2120      	movs	r1, #32
  34e26a:	420b      	tst	r3, r1
  34e26c:	d11d      	bne.n	34e2aa <_ZN7Vehicle5SetUvEb+0x1b2>
  34e26e:	2200      	movs	r2, #0
  34e270:	75e2      	strb	r2, [r4, #23]
  34e272:	683b      	ldr	r3, [r7, #0]
  34e274:	4698      	mov	r8, r3
  34e276:	e7e0      	b.n	34e23a <_ZN7Vehicle5SetUvEb+0x142>
  34e278:	f730 efa6 	blx	27f1c8 <_stack+0x1ff1c8>
  34e27c:	4642      	mov	r2, r8
  34e27e:	1e61      	subs	r1, r4, #1
  34e280:	6896      	ldr	r6, [r2, #8]
  34e282:	f730 ee64 	blx	27ef4c <_stack+0x1fef4c>
  34e286:	1c8b      	adds	r3, r1, #2
  34e288:	061b      	lsls	r3, r3, #24
  34e28a:	0d1b      	lsrs	r3, r3, #20
  34e28c:	e781      	b.n	34e192 <_ZN7Vehicle5SetUvEb+0x9a>
  34e28e:	4641      	mov	r1, r8
  34e290:	7d8b      	ldrb	r3, [r1, #22]
  34e292:	2220      	movs	r2, #32
  34e294:	4213      	tst	r3, r2
  34e296:	d103      	bne.n	34e2a0 <_ZN7Vehicle5SetUvEb+0x1a8>
  34e298:	2100      	movs	r1, #0
  34e29a:	4643      	mov	r3, r8
  34e29c:	75d9      	strb	r1, [r3, #23]
  34e29e:	e7b7      	b.n	34e210 <_ZN7Vehicle5SetUvEb+0x118>
  34e2a0:	680b      	ldr	r3, [r1, #0]
  34e2a2:	4640      	mov	r0, r8
  34e2a4:	6a5b      	ldr	r3, [r3, #36]
  34e2a6:	4798      	blx	r3
  34e2a8:	e7f6      	b.n	34e298 <_ZN7Vehicle5SetUvEb+0x1a0>
  34e2aa:	6823      	ldr	r3, [r4, #0]
  34e2ac:	1c20      	adds	r0, r4, #0
  34e2ae:	6a5b      	ldr	r3, [r3, #36]
  34e2b0:	4798      	blx	r3
  34e2b2:	e7dc      	b.n	34e26e <_ZN7Vehicle5SetUvEb+0x176>
  34e2b4:	00325a78 	.word	0x00325a78
  34e2b8:	fff4dfbc 	.word	0xfff4dfbc
  34e2bc:	fff4eeb8 	.word	0xfff4eeb8
  34e2c0:	fff4e33c 	.word	0xfff4e33c
