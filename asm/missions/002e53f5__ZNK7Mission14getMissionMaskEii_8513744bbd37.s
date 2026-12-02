/* _ZNK7Mission14getMissionMaskEii
 * Mission::getMissionMask(int, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67052
 * Address: 0x002e53f5  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67052
 * Status: analysis listing
 */

002e53f4 <_ZNK7Mission14getMissionMaskEii>:
  2e53f4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2e53f6:	4b11      	ldr	r3, [pc, #68]	(2e543c <_ZNK7Mission14getMissionMaskEii+0x48>)
  2e53f8:	4f11      	ldr	r7, [pc, #68]	(2e5440 <_ZNK7Mission14getMissionMaskEii+0x4c>)
  2e53fa:	1c16      	adds	r6, r2, #0
  2e53fc:	447b      	add	r3, pc
  2e53fe:	19df      	adds	r7, r3, r7
  2e5400:	7b7a      	ldrb	r2, [r7, #13]
  2e5402:	1c05      	adds	r5, r0, #0
  2e5404:	1c0c      	adds	r4, r1, #0
  2e5406:	2a00      	cmp	r2, #0
  2e5408:	d102      	bne.n	2e5410 <_ZNK7Mission14getMissionMaskEii+0x1c>
  2e540a:	1e4a      	subs	r2, r1, #1
  2e540c:	2a07      	cmp	r2, #7
  2e540e:	d809      	bhi.n	2e5424 <_ZNK7Mission14getMissionMaskEii+0x30>
  2e5410:	3e01      	subs	r6, #1
  2e5412:	3423      	adds	r4, #35
  2e5414:	00a4      	lsls	r4, r4, #2
  2e5416:	00b0      	lsls	r0, r6, #2
  2e5418:	1986      	adds	r6, r0, r6
  2e541a:	5960      	ldr	r0, [r4, r5]
  2e541c:	231f      	movs	r3, #31
  2e541e:	4130      	asrs	r0, r6
  2e5420:	4018      	ands	r0, r3
  2e5422:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2e5424:	4807      	ldr	r0, [pc, #28]	(2e5444 <_ZNK7Mission14getMissionMaskEii+0x50>)
  2e5426:	4a08      	ldr	r2, [pc, #32]	(2e5448 <_ZNK7Mission14getMissionMaskEii+0x54>)
  2e5428:	21c3      	movs	r1, #195
  2e542a:	1818      	adds	r0, r3, r0
  2e542c:	189a      	adds	r2, r3, r2
  2e542e:	f230 fb35 	bl	515a9c <_ZN3glf6AssertEPKciS1_z>
  2e5432:	2801      	cmp	r0, #1
  2e5434:	d1ec      	bne.n	2e5410 <_ZNK7Mission14getMissionMaskEii+0x1c>
  2e5436:	7378      	strb	r0, [r7, #13]
  2e5438:	e7ea      	b.n	2e5410 <_ZNK7Mission14getMissionMaskEii+0x1c>
  2e543a:	46c0      	nop			(mov r8, r8)
  2e543c:	0038e788 	.word	0x0038e788
  2e5440:	00431d0c 	.word	0x00431d0c
  2e5444:	fff48048 	.word	0xfff48048
  2e5448:	fff48084 	.word	0xfff48084
