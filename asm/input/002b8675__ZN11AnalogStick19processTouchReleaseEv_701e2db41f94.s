/* _ZN11AnalogStick19processTouchReleaseEv
 * AnalogStick::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62526
 * Address: 0x002b8675  Size: 0xc0
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:AnalogStick
 * Source file candidate: AnalogStick.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62526
 * Status: analysis listing
 */

002b8674 <_ZN11AnalogStick19processTouchReleaseEv>:
  2b8674:	b570      	push	{r4, r5, r6, lr}
  2b8676:	4b2a      	ldr	r3, [pc, #168]	(2b8720 <_ZN11AnalogStick19processTouchReleaseEv+0xac>)
  2b8678:	68c2      	ldr	r2, [r0, #12]
  2b867a:	b08c      	sub	sp, #48
  2b867c:	447b      	add	r3, pc
  2b867e:	1c04      	adds	r4, r0, #0
  2b8680:	07d1      	lsls	r1, r2, #31
  2b8682:	d50d      	bpl.n	2b86a0 <_ZN11AnalogStick19processTouchReleaseEv+0x2c>
  2b8684:	0791      	lsls	r1, r2, #30
  2b8686:	d40d      	bmi.n	2b86a4 <_ZN11AnalogStick19processTouchReleaseEv+0x30>
  2b8688:	2300      	movs	r3, #0
  2b868a:	66e3      	str	r3, [r4, #108]
  2b868c:	6723      	str	r3, [r4, #112]
  2b868e:	07d3      	lsls	r3, r2, #31
  2b8690:	d506      	bpl.n	2b86a0 <_ZN11AnalogStick19processTouchReleaseEv+0x2c>
  2b8692:	2302      	movs	r3, #2
  2b8694:	439a      	bics	r2, r3
  2b8696:	2300      	movs	r3, #0
  2b8698:	6423      	str	r3, [r4, #64]
  2b869a:	23ff      	movs	r3, #255
  2b869c:	60e2      	str	r2, [r4, #12]
  2b869e:	6563      	str	r3, [r4, #84]
  2b86a0:	b00c      	add	sp, #48
  2b86a2:	bd70      	pop	{r4, r5, r6, pc}
  2b86a4:	2284      	movs	r2, #132
  2b86a6:	5882      	ldr	r2, [r0, r2]
  2b86a8:	2a00      	cmp	r2, #0
  2b86aa:	d013      	beq.n	2b86d4 <_ZN11AnalogStick19processTouchReleaseEv+0x60>
  2b86ac:	2a01      	cmp	r2, #1
  2b86ae:	d024      	beq.n	2b86fa <_ZN11AnalogStick19processTouchReleaseEv+0x86>
  2b86b0:	4a1c      	ldr	r2, [pc, #112]	(2b8724 <_ZN11AnalogStick19processTouchReleaseEv+0xb0>)
  2b86b2:	6e26      	ldr	r6, [r4, #96]
  2b86b4:	6ea5      	ldr	r5, [r4, #104]
  2b86b6:	589a      	ldr	r2, [r3, r2]
  2b86b8:	4669      	mov	r1, sp
  2b86ba:	608e      	str	r6, [r1, #8]
  2b86bc:	6810      	ldr	r0, [r2, #0]
  2b86be:	2208      	movs	r2, #8
  2b86c0:	9201      	str	r2, [sp, #4]
  2b86c2:	4a19      	ldr	r2, [pc, #100]	(2b8728 <_ZN11AnalogStick19processTouchReleaseEv+0xb4>)
  2b86c4:	589a      	ldr	r2, [r3, r2]
  2b86c6:	3208      	adds	r2, #8
  2b86c8:	9200      	str	r2, [sp, #0]
  2b86ca:	60cd      	str	r5, [r1, #12]
  2b86cc:	f0b8 fc96 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2b86d0:	68e2      	ldr	r2, [r4, #12]
  2b86d2:	e7d9      	b.n	2b8688 <_ZN11AnalogStick19processTouchReleaseEv+0x14>
  2b86d4:	4a13      	ldr	r2, [pc, #76]	(2b8724 <_ZN11AnalogStick19processTouchReleaseEv+0xb0>)
  2b86d6:	a908      	add	r1, sp, #32
  2b86d8:	6ea5      	ldr	r5, [r4, #104]
  2b86da:	589a      	ldr	r2, [r3, r2]
  2b86dc:	6810      	ldr	r0, [r2, #0]
  2b86de:	2264      	movs	r2, #100
  2b86e0:	5ca6      	ldrb	r6, [r4, r2]
  2b86e2:	220a      	movs	r2, #10
  2b86e4:	604a      	str	r2, [r1, #4]
  2b86e6:	4a11      	ldr	r2, [pc, #68]	(2b872c <_ZN11AnalogStick19processTouchReleaseEv+0xb8>)
  2b86e8:	589a      	ldr	r2, [r3, r2]
  2b86ea:	3208      	adds	r2, #8
  2b86ec:	9208      	str	r2, [sp, #32]
  2b86ee:	720e      	strb	r6, [r1, #8]
  2b86f0:	60cd      	str	r5, [r1, #12]
  2b86f2:	f0b8 fc83 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2b86f6:	68e2      	ldr	r2, [r4, #12]
  2b86f8:	e7c6      	b.n	2b8688 <_ZN11AnalogStick19processTouchReleaseEv+0x14>
  2b86fa:	4a0a      	ldr	r2, [pc, #40]	(2b8724 <_ZN11AnalogStick19processTouchReleaseEv+0xb0>)
  2b86fc:	a904      	add	r1, sp, #16
  2b86fe:	6ea5      	ldr	r5, [r4, #104]
  2b8700:	589a      	ldr	r2, [r3, r2]
  2b8702:	6810      	ldr	r0, [r2, #0]
  2b8704:	2265      	movs	r2, #101
  2b8706:	5ca6      	ldrb	r6, [r4, r2]
  2b8708:	220c      	movs	r2, #12
  2b870a:	604a      	str	r2, [r1, #4]
  2b870c:	4a08      	ldr	r2, [pc, #32]	(2b8730 <_ZN11AnalogStick19processTouchReleaseEv+0xbc>)
  2b870e:	589a      	ldr	r2, [r3, r2]
  2b8710:	3208      	adds	r2, #8
  2b8712:	9204      	str	r2, [sp, #16]
  2b8714:	720e      	strb	r6, [r1, #8]
  2b8716:	60cd      	str	r5, [r1, #12]
  2b8718:	f0b8 fc70 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2b871c:	68e2      	ldr	r2, [r4, #12]
  2b871e:	e7b3      	b.n	2b8688 <_ZN11AnalogStick19processTouchReleaseEv+0x14>
  2b8720:	003bb508 	.word	0x003bb508
  2b8724:	00000504 	.word	0x00000504
  2b8728:	00000d64 	.word	0x00000d64
  2b872c:	00001ad8 	.word	0x00001ad8
  2b8730:	00001834 	.word	0x00001834
