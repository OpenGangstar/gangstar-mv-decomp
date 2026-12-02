/* _ZN7Mission23setMissionInMissionMaskEiii
 * Mission::setMissionInMissionMask(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48734
 * Address: 0x002e529d  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Mission
 * Source file candidate: Mission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48734
 * Status: analysis listing
 */

002e529c <_ZN7Mission23setMissionInMissionMaskEiii>:
  2e529c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e529e:	4647      	mov	r7, r8
  2e52a0:	b480      	push	{r7}
  2e52a2:	4c16      	ldr	r4, [pc, #88]	(2e52fc <_ZN7Mission23setMissionInMissionMaskEiii+0x60>)
  2e52a4:	1c1e      	adds	r6, r3, #0
  2e52a6:	4b16      	ldr	r3, [pc, #88]	(2e5300 <_ZN7Mission23setMissionInMissionMaskEiii+0x64>)
  2e52a8:	46a4      	mov	ip, r4
  2e52aa:	44fc      	add	ip, pc
  2e52ac:	4698      	mov	r8, r3
  2e52ae:	44e0      	add	r8, ip
  2e52b0:	1c17      	adds	r7, r2, #0
  2e52b2:	4642      	mov	r2, r8
  2e52b4:	7b13      	ldrb	r3, [r2, #12]
  2e52b6:	1c04      	adds	r4, r0, #0
  2e52b8:	1c0d      	adds	r5, r1, #0
  2e52ba:	2b00      	cmp	r3, #0
  2e52bc:	d102      	bne.n	2e52c4 <_ZN7Mission23setMissionInMissionMaskEiii+0x28>
  2e52be:	1e4b      	subs	r3, r1, #1
  2e52c0:	2b07      	cmp	r3, #7
  2e52c2:	d80f      	bhi.n	2e52e4 <_ZN7Mission23setMissionInMissionMaskEiii+0x48>
  2e52c4:	3f01      	subs	r7, #1
  2e52c6:	00bb      	lsls	r3, r7, #2
  2e52c8:	3523      	adds	r5, #35
  2e52ca:	00ad      	lsls	r5, r5, #2
  2e52cc:	3e01      	subs	r6, #1
  2e52ce:	19df      	adds	r7, r3, r7
  2e52d0:	19f7      	adds	r7, r6, r7
  2e52d2:	592b      	ldr	r3, [r5, r4]
  2e52d4:	2601      	movs	r6, #1
  2e52d6:	40be      	lsls	r6, r7
  2e52d8:	1c37      	adds	r7, r6, #0
  2e52da:	431f      	orrs	r7, r3
  2e52dc:	512f      	str	r7, [r5, r4]
  2e52de:	bc04      	pop	{r2}
  2e52e0:	4690      	mov	r8, r2
  2e52e2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e52e4:	4807      	ldr	r0, [pc, #28]	(2e5304 <_ZN7Mission23setMissionInMissionMaskEiii+0x68>)
  2e52e6:	4a08      	ldr	r2, [pc, #32]	(2e5308 <_ZN7Mission23setMissionInMissionMaskEiii+0x6c>)
  2e52e8:	21ca      	movs	r1, #202
  2e52ea:	4460      	add	r0, ip
  2e52ec:	4462      	add	r2, ip
  2e52ee:	f230 fbd5 	bl	515a9c <_ZN3glf6AssertEPKciS1_z>
  2e52f2:	2801      	cmp	r0, #1
  2e52f4:	d1e6      	bne.n	2e52c4 <_ZN7Mission23setMissionInMissionMaskEiii+0x28>
  2e52f6:	4643      	mov	r3, r8
  2e52f8:	7318      	strb	r0, [r3, #12]
  2e52fa:	e7e3      	b.n	2e52c4 <_ZN7Mission23setMissionInMissionMaskEiii+0x28>
  2e52fc:	0038e8da 	.word	0x0038e8da
  2e5300:	00431d0c 	.word	0x00431d0c
  2e5304:	fff48048 	.word	0xfff48048
  2e5308:	fff48084 	.word	0xfff48084
