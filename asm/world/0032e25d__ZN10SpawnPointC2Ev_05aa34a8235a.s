/* _ZN10SpawnPointC2Ev
 * SpawnPoint::SpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53586
 * Address: 0x0032e25d  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53586
 * Status: analysis listing
 */

0032e25c <_ZN10SpawnPointC2Ev>:
  32e25c:	b510      	push	{r4, lr}
  32e25e:	4b14      	ldr	r3, [pc, #80]	(32e2b0 <_ZN10SpawnPointC2Ev+0x54>)
  32e260:	4a14      	ldr	r2, [pc, #80]	(32e2b4 <_ZN10SpawnPointC2Ev+0x58>)
  32e262:	b084      	sub	sp, #16
  32e264:	447b      	add	r3, pc
  32e266:	589a      	ldr	r2, [r3, r2]
  32e268:	1c04      	adds	r4, r0, #0
  32e26a:	3208      	adds	r2, #8
  32e26c:	6002      	str	r2, [r0, #0]
  32e26e:	2200      	movs	r2, #0
  32e270:	6042      	str	r2, [r0, #4]
  32e272:	6082      	str	r2, [r0, #8]
  32e274:	60c2      	str	r2, [r0, #12]
  32e276:	6102      	str	r2, [r0, #16]
  32e278:	6142      	str	r2, [r0, #20]
  32e27a:	6182      	str	r2, [r0, #24]
  32e27c:	22fe      	movs	r2, #254
  32e27e:	0592      	lsls	r2, r2, #22
  32e280:	61c2      	str	r2, [r0, #28]
  32e282:	4a0d      	ldr	r2, [pc, #52]	(32e2b8 <_ZN10SpawnPointC2Ev+0x5c>)
  32e284:	9002      	str	r0, [sp, #8]
  32e286:	5898      	ldr	r0, [r3, r2]
  32e288:	6841      	ldr	r1, [r0, #4]
  32e28a:	6883      	ldr	r3, [r0, #8]
  32e28c:	4299      	cmp	r1, r3
  32e28e:	d006      	beq.n	32e29e <_ZN10SpawnPointC2Ev+0x42>
  32e290:	600c      	str	r4, [r1, #0]
  32e292:	6843      	ldr	r3, [r0, #4]
  32e294:	3304      	adds	r3, #4
  32e296:	6043      	str	r3, [r0, #4]
  32e298:	b004      	add	sp, #16
  32e29a:	1c20      	adds	r0, r4, #0
  32e29c:	bd10      	pop	{r4, pc}
  32e29e:	2301      	movs	r3, #1
  32e2a0:	9300      	str	r3, [sp, #0]
  32e2a2:	9301      	str	r3, [sp, #4]
  32e2a4:	aa02      	add	r2, sp, #8
  32e2a6:	ab03      	add	r3, sp, #12
  32e2a8:	f7ff ff84 	bl	32e1b4 <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  32e2ac:	e7f4      	b.n	32e298 <_ZN10SpawnPointC2Ev+0x3c>
  32e2ae:	46c0      	nop			(mov r8, r8)
  32e2b0:	00345920 	.word	0x00345920
  32e2b4:	00002344 	.word	0x00002344
  32e2b8:	00002018 	.word	0x00002018
