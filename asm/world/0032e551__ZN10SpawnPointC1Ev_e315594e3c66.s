/* _ZN10SpawnPointC1Ev
 * SpawnPoint::SpawnPoint()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68913
 * Address: 0x0032e551  Size: 0x60
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:SpawnPoint
 * Source file candidate: SpawnPoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68913
 * Status: analysis listing
 */

0032e550 <_ZN10SpawnPointC1Ev>:
  32e550:	b510      	push	{r4, lr}
  32e552:	4b14      	ldr	r3, [pc, #80]	(32e5a4 <_ZN10SpawnPointC1Ev+0x54>)
  32e554:	4a14      	ldr	r2, [pc, #80]	(32e5a8 <_ZN10SpawnPointC1Ev+0x58>)
  32e556:	b084      	sub	sp, #16
  32e558:	447b      	add	r3, pc
  32e55a:	589a      	ldr	r2, [r3, r2]
  32e55c:	1c04      	adds	r4, r0, #0
  32e55e:	3208      	adds	r2, #8
  32e560:	6002      	str	r2, [r0, #0]
  32e562:	2200      	movs	r2, #0
  32e564:	6042      	str	r2, [r0, #4]
  32e566:	6082      	str	r2, [r0, #8]
  32e568:	60c2      	str	r2, [r0, #12]
  32e56a:	6102      	str	r2, [r0, #16]
  32e56c:	6142      	str	r2, [r0, #20]
  32e56e:	6182      	str	r2, [r0, #24]
  32e570:	22fe      	movs	r2, #254
  32e572:	0592      	lsls	r2, r2, #22
  32e574:	61c2      	str	r2, [r0, #28]
  32e576:	4a0d      	ldr	r2, [pc, #52]	(32e5ac <_ZN10SpawnPointC1Ev+0x5c>)
  32e578:	9002      	str	r0, [sp, #8]
  32e57a:	5898      	ldr	r0, [r3, r2]
  32e57c:	6841      	ldr	r1, [r0, #4]
  32e57e:	6883      	ldr	r3, [r0, #8]
  32e580:	4299      	cmp	r1, r3
  32e582:	d006      	beq.n	32e592 <_ZN10SpawnPointC1Ev+0x42>
  32e584:	600c      	str	r4, [r1, #0]
  32e586:	6843      	ldr	r3, [r0, #4]
  32e588:	3304      	adds	r3, #4
  32e58a:	6043      	str	r3, [r0, #4]
  32e58c:	b004      	add	sp, #16
  32e58e:	1c20      	adds	r0, r4, #0
  32e590:	bd10      	pop	{r4, pc}
  32e592:	2301      	movs	r3, #1
  32e594:	9300      	str	r3, [sp, #0]
  32e596:	9301      	str	r3, [sp, #4]
  32e598:	aa02      	add	r2, sp, #8
  32e59a:	ab03      	add	r3, sp, #12
  32e59c:	f7ff fe0a 	bl	32e1b4 <_ZNSt6vectorIP10SpawnPoint13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  32e5a0:	e7f4      	b.n	32e58c <_ZN10SpawnPointC1Ev+0x3c>
  32e5a2:	46c0      	nop			(mov r8, r8)
  32e5a4:	0034562c 	.word	0x0034562c
  32e5a8:	00002344 	.word	0x00002344
  32e5ac:	00002018 	.word	0x00002018
