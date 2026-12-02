/* _ZN19CCustomSceneManagerD1Ev
 * CCustomSceneManager::~CCustomSceneManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64732
 * Address: 0x002d7195  Size: 0x78
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomSceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64732
 * Status: analysis listing
 */

002d7194 <_ZN19CCustomSceneManagerD1Ev>:
  2d7194:	b570      	push	{r4, r5, r6, lr}
  2d7196:	4d19      	ldr	r5, [pc, #100]	(2d71fc <_ZN19CCustomSceneManagerD1Ev+0x68>)
  2d7198:	4b19      	ldr	r3, [pc, #100]	(2d7200 <_ZN19CCustomSceneManagerD1Ev+0x6c>)
  2d719a:	26a3      	movs	r6, #163
  2d719c:	447d      	add	r5, pc
  2d719e:	58eb      	ldr	r3, [r5, r3]
  2d71a0:	00b6      	lsls	r6, r6, #2
  2d71a2:	1c04      	adds	r4, r0, #0
  2d71a4:	1c1a      	adds	r2, r3, #0
  2d71a6:	321c      	adds	r2, #28
  2d71a8:	6002      	str	r2, [r0, #0]
  2d71aa:	22a9      	movs	r2, #169
  2d71ac:	33b4      	adds	r3, #180
  2d71ae:	0092      	lsls	r2, r2, #2
  2d71b0:	5083      	str	r3, [r0, r2]
  2d71b2:	5983      	ldr	r3, [r0, r6]
  2d71b4:	2b00      	cmp	r3, #0
  2d71b6:	d00c      	beq.n	2d71d2 <_ZN19CCustomSceneManagerD1Ev+0x3e>
  2d71b8:	6858      	ldr	r0, [r3, #4]
  2d71ba:	6803      	ldr	r3, [r0, #0]
  2d71bc:	6e5b      	ldr	r3, [r3, #100]
  2d71be:	4798      	blx	r3
  2d71c0:	59a3      	ldr	r3, [r4, r6]
  2d71c2:	681a      	ldr	r2, [r3, #0]
  2d71c4:	3a0c      	subs	r2, #12
  2d71c6:	6810      	ldr	r0, [r2, #0]
  2d71c8:	1818      	adds	r0, r3, r0
  2d71ca:	f7aa ff8f 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d71ce:	2300      	movs	r3, #0
  2d71d0:	51a3      	str	r3, [r4, r6]
  2d71d2:	4e0c      	ldr	r6, [pc, #48]	(2d7204 <_ZN19CCustomSceneManagerD1Ev+0x70>)
  2d71d4:	1c20      	adds	r0, r4, #0
  2d71d6:	59ae      	ldr	r6, [r5, r6]
  2d71d8:	1d31      	adds	r1, r6, #4
  2d71da:	f106 ff7d 	bl	3de0d8 <_ZN6glitch5scene13CSceneManagerD2Ev>
  2d71de:	69b3      	ldr	r3, [r6, #24]
  2d71e0:	69f2      	ldr	r2, [r6, #28]
  2d71e2:	1c20      	adds	r0, r4, #0
  2d71e4:	6023      	str	r3, [r4, #0]
  2d71e6:	3b0c      	subs	r3, #12
  2d71e8:	681b      	ldr	r3, [r3, #0]
  2d71ea:	50e2      	str	r2, [r4, r3]
  2d71ec:	4a06      	ldr	r2, [pc, #24]	(2d7208 <_ZN19CCustomSceneManagerD1Ev+0x74>)
  2d71ee:	23a9      	movs	r3, #169
  2d71f0:	009b      	lsls	r3, r3, #2
  2d71f2:	58aa      	ldr	r2, [r5, r2]
  2d71f4:	3208      	adds	r2, #8
  2d71f6:	50e2      	str	r2, [r4, r3]
  2d71f8:	bd70      	pop	{r4, r5, r6, pc}
  2d71fa:	46c0      	nop			(mov r8, r8)
  2d71fc:	0039c9e8 	.word	0x0039c9e8
  2d7200:	00002cf8 	.word	0x00002cf8
  2d7204:	00002804 	.word	0x00002804
  2d7208:	00001f2c 	.word	0x00001f2c
