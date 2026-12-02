/* _Z32CreateCollisionCallbackWithSleepiPvS_
 * CreateCollisionCallbackWithSleep(int, void*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70355
 * Address: 0x002d65f5  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CreateCollisionCallbackWithSleep; source-marker subsystem differs:rendering
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70355
 * Status: analysis listing
 */

002d65f4 <_Z32CreateCollisionCallbackWithSleepiPvS_>:
  2d65f4:	b510      	push	{r4, lr}
  2d65f6:	4c16      	ldr	r4, [pc, #88]	(2d6650 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x5c>)
  2d65f8:	4b16      	ldr	r3, [pc, #88]	(2d6654 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x60>)
  2d65fa:	b082      	sub	sp, #8
  2d65fc:	447c      	add	r4, pc
  2d65fe:	58e3      	ldr	r3, [r4, r3]
  2d6600:	9101      	str	r1, [sp, #4]
  2d6602:	781b      	ldrb	r3, [r3, #0]
  2d6604:	2b00      	cmp	r3, #0
  2d6606:	d113      	bne.n	2d6630 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x3c>
  2d6608:	4b13      	ldr	r3, [pc, #76]	(2d6658 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x64>)
  2d660a:	18e3      	adds	r3, r4, r3
  2d660c:	695a      	ldr	r2, [r3, #20]
  2d660e:	3201      	adds	r2, #1
  2d6610:	615a      	str	r2, [r3, #20]
  2d6612:	2a02      	cmp	r2, #2
  2d6614:	dd04      	ble.n	2d6620 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x2c>
  2d6616:	4a11      	ldr	r2, [pc, #68]	(2d665c <_Z32CreateCollisionCallbackWithSleepiPvS_+0x68>)
  2d6618:	58a2      	ldr	r2, [r4, r2]
  2d661a:	7812      	ldrb	r2, [r2, #0]
  2d661c:	2a00      	cmp	r2, #0
  2d661e:	d101      	bne.n	2d6624 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x30>
  2d6620:	b002      	add	sp, #8
  2d6622:	bd10      	pop	{r4, pc}
  2d6624:	2200      	movs	r2, #0
  2d6626:	615a      	str	r2, [r3, #20]
  2d6628:	2005      	movs	r0, #5
  2d662a:	f239 ffe5 	bl	5105f8 <_ZN3glf6Thread5SleepEj>
  2d662e:	e7f7      	b.n	2d6620 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x2c>
  2d6630:	4b0b      	ldr	r3, [pc, #44]	(2d6660 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x6c>)
  2d6632:	58e0      	ldr	r0, [r4, r3]
  2d6634:	6982      	ldr	r2, [r0, #24]
  2d6636:	6903      	ldr	r3, [r0, #16]
  2d6638:	3a04      	subs	r2, #4
  2d663a:	4293      	cmp	r3, r2
  2d663c:	d004      	beq.n	2d6648 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x54>
  2d663e:	6019      	str	r1, [r3, #0]
  2d6640:	6903      	ldr	r3, [r0, #16]
  2d6642:	3304      	adds	r3, #4
  2d6644:	6103      	str	r3, [r0, #16]
  2d6646:	e7df      	b.n	2d6608 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x14>
  2d6648:	a901      	add	r1, sp, #4
  2d664a:	f7fe fdf9 	bl	2d5240 <_ZNSt5dequeIPvSaIS0_EE18_M_push_back_aux_vERKS0_>
  2d664e:	e7db      	b.n	2d6608 <_Z32CreateCollisionCallbackWithSleepiPvS_+0x14>
  2d6650:	0039d588 	.word	0x0039d588
  2d6654:	00001e90 	.word	0x00001e90
  2d6658:	00431964 	.word	0x00431964
  2d665c:	00002a08 	.word	0x00002a08
  2d6660:	0000293c 	.word	0x0000293c
