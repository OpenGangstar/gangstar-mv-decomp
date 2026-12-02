/* _ZN7Vehicle18openDoorFromInsideEb
 * Vehicle::openDoorFromInside(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52896
 * Address: 0x0034c419  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52896
 * Status: analysis listing
 */

0034c418 <_ZN7Vehicle18openDoorFromInsideEb>:
  34c418:	b5f0      	push	{r4, r5, r6, r7, lr}
  34c41a:	4d20      	ldr	r5, [pc, #128]	(34c49c <_ZN7Vehicle18openDoorFromInsideEb+0x84>)
  34c41c:	b087      	sub	sp, #28
  34c41e:	1c04      	adds	r4, r0, #0
  34c420:	447d      	add	r5, pc
  34c422:	1e0e      	subs	r6, r1, #0
  34c424:	d022      	beq.n	34c46c <_ZN7Vehicle18openDoorFromInsideEb+0x54>
  34c426:	23fd      	movs	r3, #253
  34c428:	009b      	lsls	r3, r3, #2
  34c42a:	2200      	movs	r2, #0
  34c42c:	54c2      	strb	r2, [r0, r3]
  34c42e:	1c20      	adds	r0, r4, #0
  34c430:	2101      	movs	r1, #1
  34c432:	f7f9 fec7 	bl	3461c4 <_ZN7Vehicle14toggleInteriorEb>
  34c436:	1c20      	adds	r0, r4, #0
  34c438:	2101      	movs	r1, #1
  34c43a:	f7fb ffa9 	bl	348390 <_ZN7Vehicle14enableSkinningEb>
  34c43e:	4918      	ldr	r1, [pc, #96]	(34c4a0 <_ZN7Vehicle18openDoorFromInsideEb+0x88>)
  34c440:	1c20      	adds	r0, r4, #0
  34c442:	1c32      	adds	r2, r6, #0
  34c444:	1869      	adds	r1, r5, r1
  34c446:	f7f9 ffad 	bl	3463a4 <_ZN7Vehicle11setDoorAnimEPKcb>
  34c44a:	236c      	movs	r3, #108
  34c44c:	5ce3      	ldrb	r3, [r4, r3]
  34c44e:	2b00      	cmp	r3, #0
  34c450:	d10f      	bne.n	34c472 <_ZN7Vehicle18openDoorFromInsideEb+0x5a>
  34c452:	6822      	ldr	r2, [r4, #0]
  34c454:	239a      	movs	r3, #154
  34c456:	005b      	lsls	r3, r3, #1
  34c458:	58d3      	ldr	r3, [r2, r3]
  34c45a:	1c20      	adds	r0, r4, #0
  34c45c:	4798      	blx	r3
  34c45e:	2800      	cmp	r0, #0
  34c460:	d002      	beq.n	34c468 <_ZN7Vehicle18openDoorFromInsideEb+0x50>
  34c462:	1c20      	adds	r0, r4, #0
  34c464:	f7f9 feba 	bl	3461dc <_ZN7Vehicle13showOccupantsEv>
  34c468:	b007      	add	sp, #28
  34c46a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  34c46c:	4b0d      	ldr	r3, [pc, #52]	(34c4a4 <_ZN7Vehicle18openDoorFromInsideEb+0x8c>)
  34c46e:	54c6      	strb	r6, [r0, r3]
  34c470:	e7dd      	b.n	34c42e <_ZN7Vehicle18openDoorFromInsideEb+0x16>
  34c472:	f738 fd93 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  34c476:	1e73      	subs	r3, r6, #1
  34c478:	419e      	sbcs	r6, r3
  34c47a:	af03      	add	r7, sp, #12
  34c47c:	2202      	movs	r2, #2
  34c47e:	1c05      	adds	r5, r0, #0
  34c480:	1b92      	subs	r2, r2, r6
  34c482:	1c38      	adds	r0, r7, #0
  34c484:	1c21      	adds	r1, r4, #0
  34c486:	f7fa fbc7 	bl	346c18 <_ZNK7Vehicle15getDoorPositionEi>
  34c48a:	2300      	movs	r3, #0
  34c48c:	1c28      	adds	r0, r5, #0
  34c48e:	4906      	ldr	r1, [pc, #24]	(34c4a8 <_ZN7Vehicle18openDoorFromInsideEb+0x90>)
  34c490:	1c3a      	adds	r2, r7, #0
  34c492:	9300      	str	r3, [sp, #0]
  34c494:	f022 fa4a 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  34c498:	e7db      	b.n	34c452 <_ZN7Vehicle18openDoorFromInsideEb+0x3a>
  34c49a:	46c0      	nop			(mov r8, r8)
  34c49c:	00327764 	.word	0x00327764
  34c4a0:	fff4edf0 	.word	0xfff4edf0
  34c4a4:	000003f5 	.word	0x000003f5
  34c4a8:	0000011d 	.word	0x0000011d
