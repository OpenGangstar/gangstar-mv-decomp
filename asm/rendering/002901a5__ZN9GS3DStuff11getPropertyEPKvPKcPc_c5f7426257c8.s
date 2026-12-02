/* _ZN9GS3DStuff11getPropertyEPKvPKcPc
 * GS3DStuff::getProperty(void const*, char const*, char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70630
 * Address: 0x002901a5  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70630
 * Status: analysis listing
 */

002901a4 <_ZN9GS3DStuff11getPropertyEPKvPKcPc>:
  2901a4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2901a6:	1c16      	adds	r6, r2, #0
  2901a8:	2800      	cmp	r0, #0
  2901aa:	d01a      	beq.n	2901e2 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x3e>
  2901ac:	6807      	ldr	r7, [r0, #0]
  2901ae:	1c38      	adds	r0, r7, #0
  2901b0:	f7ee ef2c 	blx	27f00c <_stack+0x1ff00c>
  2901b4:	1e04      	subs	r4, r0, #0
  2901b6:	d014      	beq.n	2901e2 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x3e>
  2901b8:	1c20      	adds	r0, r4, #0
  2901ba:	213b      	movs	r1, #59
  2901bc:	f7ee ef38 	blx	27f030 <_stack+0x1ff030>
  2901c0:	1e05      	subs	r5, r0, #0
  2901c2:	d010      	beq.n	2901e6 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x42>
  2901c4:	213d      	movs	r1, #61
  2901c6:	1c20      	adds	r0, r4, #0
  2901c8:	f7ee ef32 	blx	27f030 <_stack+0x1ff030>
  2901cc:	1c41      	adds	r1, r0, #1
  2901ce:	1a6d      	subs	r5, r5, r1
  2901d0:	1c2a      	adds	r2, r5, #0
  2901d2:	1c30      	adds	r0, r6, #0
  2901d4:	f7ee ed6a 	blx	27ecac <_stack+0x1fecac>
  2901d8:	1975      	adds	r5, r6, r5
  2901da:	2300      	movs	r3, #0
  2901dc:	706b      	strb	r3, [r5, #1]
  2901de:	2001      	movs	r0, #1
  2901e0:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2901e2:	2000      	movs	r0, #0
  2901e4:	e7fc      	b.n	2901e0 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x3c>
  2901e6:	1c20      	adds	r0, r4, #0
  2901e8:	210a      	movs	r1, #10
  2901ea:	f7ee ef22 	blx	27f030 <_stack+0x1ff030>
  2901ee:	1e05      	subs	r5, r0, #0
  2901f0:	d1e8      	bne.n	2901c4 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x20>
  2901f2:	1c38      	adds	r0, r7, #0
  2901f4:	f7ee e94c 	blx	27e490 <_stack+0x1fe490>
  2901f8:	183d      	adds	r5, r7, r0
  2901fa:	e7e3      	b.n	2901c4 <_ZN9GS3DStuff11getPropertyEPKvPKcPc+0x20>
