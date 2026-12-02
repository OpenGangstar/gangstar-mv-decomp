/* _ZN13StringManager17GetLanguagePackIdEPKc
 * StringManager::GetLanguagePackId(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56950
 * Address: 0x003663d9  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56950
 * Status: analysis listing
 */

003663d8 <_ZN13StringManager17GetLanguagePackIdEPKc>:
  3663d8:	b530      	push	{r4, r5, lr}
  3663da:	b083      	sub	sp, #12
  3663dc:	ac01      	add	r4, sp, #4
  3663de:	2300      	movs	r3, #0
  3663e0:	70a3      	strb	r3, [r4, #2]
  3663e2:	7803      	ldrb	r3, [r0, #0]
  3663e4:	4d23      	ldr	r5, [pc, #140]	(366474 <_ZN13StringManager17GetLanguagePackIdEPKc+0x9c>)
  3663e6:	1c21      	adds	r1, r4, #0
  3663e8:	7023      	strb	r3, [r4, #0]
  3663ea:	7843      	ldrb	r3, [r0, #1]
  3663ec:	4822      	ldr	r0, [pc, #136]	(366478 <_ZN13StringManager17GetLanguagePackIdEPKc+0xa0>)
  3663ee:	447d      	add	r5, pc
  3663f0:	7063      	strb	r3, [r4, #1]
  3663f2:	1828      	adds	r0, r5, r0
  3663f4:	f718 ea32 	blx	27e85c <_stack+0x1fe85c>
  3663f8:	2800      	cmp	r0, #0
  3663fa:	d037      	beq.n	36646c <_ZN13StringManager17GetLanguagePackIdEPKc+0x94>
  3663fc:	481f      	ldr	r0, [pc, #124]	(36647c <_ZN13StringManager17GetLanguagePackIdEPKc+0xa4>)
  3663fe:	1c21      	adds	r1, r4, #0
  366400:	1828      	adds	r0, r5, r0
  366402:	f718 ea2c 	blx	27e85c <_stack+0x1fe85c>
  366406:	2301      	movs	r3, #1
  366408:	2800      	cmp	r0, #0
  36640a:	d030      	beq.n	36646e <_ZN13StringManager17GetLanguagePackIdEPKc+0x96>
  36640c:	481c      	ldr	r0, [pc, #112]	(366480 <_ZN13StringManager17GetLanguagePackIdEPKc+0xa8>)
  36640e:	1c21      	adds	r1, r4, #0
  366410:	1828      	adds	r0, r5, r0
  366412:	f718 ea24 	blx	27e85c <_stack+0x1fe85c>
  366416:	2303      	movs	r3, #3
  366418:	2800      	cmp	r0, #0
  36641a:	d028      	beq.n	36646e <_ZN13StringManager17GetLanguagePackIdEPKc+0x96>
  36641c:	4819      	ldr	r0, [pc, #100]	(366484 <_ZN13StringManager17GetLanguagePackIdEPKc+0xac>)
  36641e:	1c21      	adds	r1, r4, #0
  366420:	1828      	adds	r0, r5, r0
  366422:	f718 ea1c 	blx	27e85c <_stack+0x1fe85c>
  366426:	2302      	movs	r3, #2
  366428:	2800      	cmp	r0, #0
  36642a:	d020      	beq.n	36646e <_ZN13StringManager17GetLanguagePackIdEPKc+0x96>
  36642c:	4816      	ldr	r0, [pc, #88]	(366488 <_ZN13StringManager17GetLanguagePackIdEPKc+0xb0>)
  36642e:	1c21      	adds	r1, r4, #0
  366430:	1828      	adds	r0, r5, r0
  366432:	f718 ea14 	blx	27e85c <_stack+0x1fe85c>
  366436:	2304      	movs	r3, #4
  366438:	2800      	cmp	r0, #0
  36643a:	d018      	beq.n	36646e <_ZN13StringManager17GetLanguagePackIdEPKc+0x96>
  36643c:	4813      	ldr	r0, [pc, #76]	(36648c <_ZN13StringManager17GetLanguagePackIdEPKc+0xb4>)
  36643e:	1c21      	adds	r1, r4, #0
  366440:	1828      	adds	r0, r5, r0
  366442:	f718 ea0c 	blx	27e85c <_stack+0x1fe85c>
  366446:	2305      	movs	r3, #5
  366448:	2800      	cmp	r0, #0
  36644a:	d010      	beq.n	36646e <_ZN13StringManager17GetLanguagePackIdEPKc+0x96>
  36644c:	4810      	ldr	r0, [pc, #64]	(366490 <_ZN13StringManager17GetLanguagePackIdEPKc+0xb8>)
  36644e:	1c21      	adds	r1, r4, #0
  366450:	1828      	adds	r0, r5, r0
  366452:	f718 ea04 	blx	27e85c <_stack+0x1fe85c>
  366456:	2307      	movs	r3, #7
  366458:	2800      	cmp	r0, #0
  36645a:	d008      	beq.n	36646e <_ZN13StringManager17GetLanguagePackIdEPKc+0x96>
  36645c:	480d      	ldr	r0, [pc, #52]	(366494 <_ZN13StringManager17GetLanguagePackIdEPKc+0xbc>)
  36645e:	1c21      	adds	r1, r4, #0
  366460:	1828      	adds	r0, r5, r0
  366462:	f718 e9fc 	blx	27e85c <_stack+0x1fe85c>
  366466:	2306      	movs	r3, #6
  366468:	2800      	cmp	r0, #0
  36646a:	d000      	beq.n	36646e <_ZN13StringManager17GetLanguagePackIdEPKc+0x96>
  36646c:	2300      	movs	r3, #0
  36646e:	b003      	add	sp, #12
  366470:	1c18      	adds	r0, r3, #0
  366472:	bd30      	pop	{r4, r5, pc}
  366474:	0030d796 	.word	0x0030d796
  366478:	fff66c4c 	.word	0xfff66c4c
  36647c:	fff5119c 	.word	0xfff5119c
  366480:	fff4401c 	.word	0xfff4401c
  366484:	fff55710 	.word	0xfff55710
  366488:	fff6c2c8 	.word	0xfff6c2c8
  36648c:	fff511a0 	.word	0xfff511a0
  366490:	fff511a4 	.word	0xfff511a4
  366494:	fff511a8 	.word	0xfff511a8
