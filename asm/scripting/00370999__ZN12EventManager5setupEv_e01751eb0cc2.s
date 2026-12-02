/* _ZN12EventManager5setupEv
 * EventManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62636
 * Address: 0x00370999  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:EventManager
 * Source file candidate: EventManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62636
 * Status: analysis listing
 */

00370998 <_ZN12EventManager5setupEv>:
  370998:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  37099a:	4c0f      	ldr	r4, [pc, #60]	(3709d8 <_ZN12EventManager5setupEv+0x40>)
  37099c:	4d0f      	ldr	r5, [pc, #60]	(3709dc <_ZN12EventManager5setupEv+0x44>)
  37099e:	447c      	add	r4, pc
  3709a0:	1966      	adds	r6, r4, r5
  3709a2:	6833      	ldr	r3, [r6, #0]
  3709a4:	07da      	lsls	r2, r3, #31
  3709a6:	d502      	bpl.n	3709ae <_ZN12EventManager5setupEv+0x16>
  3709a8:	1964      	adds	r4, r4, r5
  3709aa:	1d20      	adds	r0, r4, #4
  3709ac:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  3709ae:	1c30      	adds	r0, r6, #0
  3709b0:	f70e e92e 	blx	27ec10 <_stack+0x1fec10>
  3709b4:	2800      	cmp	r0, #0
  3709b6:	d0f7      	beq.n	3709a8 <_ZN12EventManager5setupEv+0x10>
  3709b8:	1d37      	adds	r7, r6, #4
  3709ba:	1c38      	adds	r0, r7, #0
  3709bc:	f7ff ff98 	bl	3708f0 <_ZN12EventManagerC1Ev>
  3709c0:	1c30      	adds	r0, r6, #0
  3709c2:	f70e ea46 	blx	27ee50 <_stack+0x1fee50>
  3709c6:	4b06      	ldr	r3, [pc, #24]	(3709e0 <_ZN12EventManager5setupEv+0x48>)
  3709c8:	1c38      	adds	r0, r7, #0
  3709ca:	58e1      	ldr	r1, [r4, r3]
  3709cc:	4b05      	ldr	r3, [pc, #20]	(3709e4 <_ZN12EventManager5setupEv+0x4c>)
  3709ce:	58e2      	ldr	r2, [r4, r3]
  3709d0:	f70d ef38 	blx	27e844 <_stack+0x1fe844>
  3709d4:	e7e8      	b.n	3709a8 <_ZN12EventManager5setupEv+0x10>
  3709d6:	46c0      	nop			(mov r8, r8)
  3709d8:	003031e6 	.word	0x003031e6
  3709dc:	00437458 	.word	0x00437458
  3709e0:	00002a24 	.word	0x00002a24
  3709e4:	00001220 	.word	0x00001220
