/* _ZN12SlideControl19processTouchReleaseEv
 * SlideControl::processTouchRelease()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49110
 * Address: 0x002be199  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:SlideControl
 * Source file candidate: SlideControl.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49110
 * Status: analysis listing
 */

002be198 <_ZN12SlideControl19processTouchReleaseEv>:
  2be198:	b570      	push	{r4, r5, r6, lr}
  2be19a:	4b20      	ldr	r3, [pc, #128]	(2be21c <_ZN12SlideControl19processTouchReleaseEv+0x84>)
  2be19c:	68c2      	ldr	r2, [r0, #12]
  2be19e:	b088      	sub	sp, #32
  2be1a0:	447b      	add	r3, pc
  2be1a2:	1c04      	adds	r4, r0, #0
  2be1a4:	07d1      	lsls	r1, r2, #31
  2be1a6:	d50d      	bpl.n	2be1c4 <_ZN12SlideControl19processTouchReleaseEv+0x2c>
  2be1a8:	0791      	lsls	r1, r2, #30
  2be1aa:	d40d      	bmi.n	2be1c8 <_ZN12SlideControl19processTouchReleaseEv+0x30>
  2be1ac:	2300      	movs	r3, #0
  2be1ae:	6723      	str	r3, [r4, #112]
  2be1b0:	6763      	str	r3, [r4, #116]
  2be1b2:	07d3      	lsls	r3, r2, #31
  2be1b4:	d506      	bpl.n	2be1c4 <_ZN12SlideControl19processTouchReleaseEv+0x2c>
  2be1b6:	2302      	movs	r3, #2
  2be1b8:	439a      	bics	r2, r3
  2be1ba:	2300      	movs	r3, #0
  2be1bc:	6423      	str	r3, [r4, #64]
  2be1be:	23ff      	movs	r3, #255
  2be1c0:	60e2      	str	r2, [r4, #12]
  2be1c2:	6563      	str	r3, [r4, #84]
  2be1c4:	b008      	add	sp, #32
  2be1c6:	bd70      	pop	{r4, r5, r6, pc}
  2be1c8:	6e82      	ldr	r2, [r0, #104]
  2be1ca:	2a00      	cmp	r2, #0
  2be1cc:	d112      	bne.n	2be1f4 <_ZN12SlideControl19processTouchReleaseEv+0x5c>
  2be1ce:	4a14      	ldr	r2, [pc, #80]	(2be220 <_ZN12SlideControl19processTouchReleaseEv+0x88>)
  2be1d0:	a904      	add	r1, sp, #16
  2be1d2:	6ee5      	ldr	r5, [r4, #108]
  2be1d4:	589a      	ldr	r2, [r3, r2]
  2be1d6:	6810      	ldr	r0, [r2, #0]
  2be1d8:	2281      	movs	r2, #129
  2be1da:	5ca6      	ldrb	r6, [r4, r2]
  2be1dc:	220a      	movs	r2, #10
  2be1de:	604a      	str	r2, [r1, #4]
  2be1e0:	4a10      	ldr	r2, [pc, #64]	(2be224 <_ZN12SlideControl19processTouchReleaseEv+0x8c>)
  2be1e2:	589a      	ldr	r2, [r3, r2]
  2be1e4:	3208      	adds	r2, #8
  2be1e6:	9204      	str	r2, [sp, #16]
  2be1e8:	720e      	strb	r6, [r1, #8]
  2be1ea:	60cd      	str	r5, [r1, #12]
  2be1ec:	f0b2 ff06 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2be1f0:	68e2      	ldr	r2, [r4, #12]
  2be1f2:	e7db      	b.n	2be1ac <_ZN12SlideControl19processTouchReleaseEv+0x14>
  2be1f4:	4a0a      	ldr	r2, [pc, #40]	(2be220 <_ZN12SlideControl19processTouchReleaseEv+0x88>)
  2be1f6:	6ee5      	ldr	r5, [r4, #108]
  2be1f8:	4669      	mov	r1, sp
  2be1fa:	589a      	ldr	r2, [r3, r2]
  2be1fc:	6810      	ldr	r0, [r2, #0]
  2be1fe:	2280      	movs	r2, #128
  2be200:	5ca6      	ldrb	r6, [r4, r2]
  2be202:	220c      	movs	r2, #12
  2be204:	9201      	str	r2, [sp, #4]
  2be206:	4a08      	ldr	r2, [pc, #32]	(2be228 <_ZN12SlideControl19processTouchReleaseEv+0x90>)
  2be208:	589a      	ldr	r2, [r3, r2]
  2be20a:	3208      	adds	r2, #8
  2be20c:	9200      	str	r2, [sp, #0]
  2be20e:	720e      	strb	r6, [r1, #8]
  2be210:	60cd      	str	r5, [r1, #12]
  2be212:	f0b2 fef3 	bl	370ffc <_ZN12EventManager5raiseERK6IEvent>
  2be216:	68e2      	ldr	r2, [r4, #12]
  2be218:	e7c8      	b.n	2be1ac <_ZN12SlideControl19processTouchReleaseEv+0x14>
  2be21a:	46c0      	nop			(mov r8, r8)
  2be21c:	003b59e4 	.word	0x003b59e4
  2be220:	00000504 	.word	0x00000504
  2be224:	00001ad8 	.word	0x00001ad8
  2be228:	00001834 	.word	0x00001834
