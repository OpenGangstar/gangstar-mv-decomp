/* _ZN4Lock6updateEv
 * Lock::update()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69148
 * Address: 0x00323235  Size: 0xc4
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock
 * Source file candidate: Lock.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69148
 * Status: analysis listing
 */

00323234 <_ZN4Lock6updateEv>:
  323234:	b570      	push	{r4, r5, r6, lr}
  323236:	4c2c      	ldr	r4, [pc, #176]	(3232e8 <_ZN4Lock6updateEv+0xb4>)
  323238:	1c05      	adds	r5, r0, #0
  32323a:	447c      	add	r4, pc
  32323c:	f7e5 fda4 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  323240:	f7e3 fd8a 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  323244:	2800      	cmp	r0, #0
  323246:	d13a      	bne.n	3232be <_ZN4Lock6updateEv+0x8a>
  323248:	6868      	ldr	r0, [r5, #4]
  32324a:	2800      	cmp	r0, #0
  32324c:	d02b      	beq.n	3232a6 <_ZN4Lock6updateEv+0x72>
  32324e:	6802      	ldr	r2, [r0, #0]
  323250:	2384      	movs	r3, #132
  323252:	58d3      	ldr	r3, [r2, r3]
  323254:	4798      	blx	r3
  323256:	2800      	cmp	r0, #0
  323258:	dd36      	ble.n	3232c8 <_ZN4Lock6updateEv+0x94>
  32325a:	f75f f8d5 	bl	282408 <_ZN11Application11GetInstanceEv>
  32325e:	4b23      	ldr	r3, [pc, #140]	(3232ec <_ZN4Lock6updateEv+0xb8>)
  323260:	58c6      	ldr	r6, [r0, r3]
  323262:	6a30      	ldr	r0, [r6, #32]
  323264:	6803      	ldr	r3, [r0, #0]
  323266:	68db      	ldr	r3, [r3, #12]
  323268:	4798      	blx	r3
  32326a:	682b      	ldr	r3, [r5, #0]
  32326c:	4920      	ldr	r1, [pc, #128]	(3232f0 <_ZN4Lock6updateEv+0xbc>)
  32326e:	185a      	adds	r2, r3, r1
  323270:	4290      	cmp	r0, r2
  323272:	d219      	bcs.n	3232a8 <_ZN4Lock6updateEv+0x74>
  323274:	21fa      	movs	r1, #250
  323276:	0089      	lsls	r1, r1, #2
  323278:	185b      	adds	r3, r3, r1
  32327a:	4298      	cmp	r0, r3
  32327c:	d219      	bcs.n	3232b2 <_ZN4Lock6updateEv+0x7e>
  32327e:	1c28      	adds	r0, r5, #0
  323280:	2100      	movs	r1, #0
  323282:	f7ff fee9 	bl	323058 <_ZN4Lock8setColorEb>
  323286:	68ad      	ldr	r5, [r5, #8]
  323288:	682b      	ldr	r3, [r5, #0]
  32328a:	6c9e      	ldr	r6, [r3, #72]
  32328c:	4b19      	ldr	r3, [pc, #100]	(3232f4 <_ZN4Lock6updateEv+0xc0>)
  32328e:	58e3      	ldr	r3, [r4, r3]
  323290:	6818      	ldr	r0, [r3, #0]
  323292:	6803      	ldr	r3, [r0, #0]
  323294:	695b      	ldr	r3, [r3, #20]
  323296:	4798      	blx	r3
  323298:	2301      	movs	r3, #1
  32329a:	1c01      	adds	r1, r0, #0
  32329c:	4059      	eors	r1, r3
  32329e:	0609      	lsls	r1, r1, #24
  3232a0:	0e09      	lsrs	r1, r1, #24
  3232a2:	1c28      	adds	r0, r5, #0
  3232a4:	47b0      	blx	r6
  3232a6:	bd70      	pop	{r4, r5, r6, pc}
  3232a8:	22fa      	movs	r2, #250
  3232aa:	0092      	lsls	r2, r2, #2
  3232ac:	189b      	adds	r3, r3, r2
  3232ae:	4298      	cmp	r0, r3
  3232b0:	d314      	bcc.n	3232dc <_ZN4Lock6updateEv+0xa8>
  3232b2:	6a30      	ldr	r0, [r6, #32]
  3232b4:	6803      	ldr	r3, [r0, #0]
  3232b6:	68db      	ldr	r3, [r3, #12]
  3232b8:	4798      	blx	r3
  3232ba:	6028      	str	r0, [r5, #0]
  3232bc:	e7e3      	b.n	323286 <_ZN4Lock6updateEv+0x52>
  3232be:	1c28      	adds	r0, r5, #0
  3232c0:	2100      	movs	r1, #0
  3232c2:	f7ff ff3b 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  3232c6:	e7bf      	b.n	323248 <_ZN4Lock6updateEv+0x14>
  3232c8:	1c28      	adds	r0, r5, #0
  3232ca:	2100      	movs	r1, #0
  3232cc:	f7ff ff36 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  3232d0:	68a8      	ldr	r0, [r5, #8]
  3232d2:	2100      	movs	r1, #0
  3232d4:	6803      	ldr	r3, [r0, #0]
  3232d6:	6c9b      	ldr	r3, [r3, #72]
  3232d8:	4798      	blx	r3
  3232da:	e7e4      	b.n	3232a6 <_ZN4Lock6updateEv+0x72>
  3232dc:	1c28      	adds	r0, r5, #0
  3232de:	2101      	movs	r1, #1
  3232e0:	f7ff feba 	bl	323058 <_ZN4Lock8setColorEb>
  3232e4:	e7cf      	b.n	323286 <_ZN4Lock6updateEv+0x52>
  3232e6:	46c0      	nop			(mov r8, r8)
  3232e8:	0035094a 	.word	0x0035094a
  3232ec:	000179bc 	.word	0x000179bc
  3232f0:	000002ee 	.word	0x000002ee
  3232f4:	00002844 	.word	0x00002844
