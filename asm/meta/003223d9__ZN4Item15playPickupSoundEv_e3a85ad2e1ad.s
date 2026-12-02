/* _ZN4Item15playPickupSoundEv
 * Item::playPickupSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48367
 * Address: 0x003223d9  Size: 0x90
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48367
 * Status: analysis listing
 */

003223d8 <_ZN4Item15playPickupSoundEv>:
  3223d8:	b500      	push	{lr}
  3223da:	4b1e      	ldr	r3, [pc, #120]	(322454 <_ZN4Item15playPickupSoundEv+0x7c>)
  3223dc:	6d02      	ldr	r2, [r0, #80]
  3223de:	b083      	sub	sp, #12
  3223e0:	447b      	add	r3, pc
  3223e2:	2a0f      	cmp	r2, #15
  3223e4:	d80e      	bhi.n	322404 <_ZN4Item15playPickupSoundEv+0x2c>
  3223e6:	491c      	ldr	r1, [pc, #112]	(322458 <_ZN4Item15playPickupSoundEv+0x80>)
  3223e8:	0092      	lsls	r2, r2, #2
  3223ea:	185b      	adds	r3, r3, r1
  3223ec:	589a      	ldr	r2, [r3, r2]
  3223ee:	18d3      	adds	r3, r2, r3
  3223f0:	469f      	mov	pc, r3
  3223f2:	f762 fdd3 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3223f6:	2183      	movs	r1, #131
  3223f8:	2300      	movs	r3, #0
  3223fa:	0049      	lsls	r1, r1, #1
  3223fc:	2200      	movs	r2, #0
  3223fe:	9300      	str	r3, [sp, #0]
  322400:	f04c fa94 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  322404:	b003      	add	sp, #12
  322406:	bd00      	pop	{pc}
  322408:	f762 fdc8 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  32240c:	2300      	movs	r3, #0
  32240e:	4913      	ldr	r1, [pc, #76]	(32245c <_ZN4Item15playPickupSoundEv+0x84>)
  322410:	2200      	movs	r2, #0
  322412:	9300      	str	r3, [sp, #0]
  322414:	f04c fa8a 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  322418:	e7f4      	b.n	322404 <_ZN4Item15playPickupSoundEv+0x2c>
  32241a:	f762 fdbf 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  32241e:	2300      	movs	r3, #0
  322420:	490f      	ldr	r1, [pc, #60]	(322460 <_ZN4Item15playPickupSoundEv+0x88>)
  322422:	2200      	movs	r2, #0
  322424:	9300      	str	r3, [sp, #0]
  322426:	f04c fa81 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  32242a:	e7eb      	b.n	322404 <_ZN4Item15playPickupSoundEv+0x2c>
  32242c:	f762 fdb6 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  322430:	2300      	movs	r3, #0
  322432:	490c      	ldr	r1, [pc, #48]	(322464 <_ZN4Item15playPickupSoundEv+0x8c>)
  322434:	2200      	movs	r2, #0
  322436:	9300      	str	r3, [sp, #0]
  322438:	f04c fa78 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  32243c:	e7e2      	b.n	322404 <_ZN4Item15playPickupSoundEv+0x2c>
  32243e:	f762 fdad 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  322442:	2184      	movs	r1, #132
  322444:	2300      	movs	r3, #0
  322446:	0049      	lsls	r1, r1, #1
  322448:	2200      	movs	r2, #0
  32244a:	9300      	str	r3, [sp, #0]
  32244c:	f04c fa6e 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  322450:	e7d8      	b.n	322404 <_ZN4Item15playPickupSoundEv+0x2c>
  322452:	46c0      	nop			(mov r8, r8)
  322454:	003517a4 	.word	0x003517a4
  322458:	fff49ea8 	.word	0xfff49ea8
  32245c:	00000107 	.word	0x00000107
  322460:	00000109 	.word	0x00000109
  322464:	00000105 	.word	0x00000105
