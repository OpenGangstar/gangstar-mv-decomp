/* _ZN12StoryManager5setupEv
 * StoryManager::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49567
 * Address: 0x002ce29d  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49567
 * Status: analysis listing
 */

002ce29c <_ZN12StoryManager5setupEv>:
  2ce29c:	b570      	push	{r4, r5, r6, lr}
  2ce29e:	4b0a      	ldr	r3, [pc, #40]	(2ce2c8 <_ZN12StoryManager5setupEv+0x2c>)
  2ce2a0:	4a0a      	ldr	r2, [pc, #40]	(2ce2cc <_ZN12StoryManager5setupEv+0x30>)
  2ce2a2:	447b      	add	r3, pc
  2ce2a4:	589c      	ldr	r4, [r3, r2]
  2ce2a6:	6822      	ldr	r2, [r4, #0]
  2ce2a8:	2a00      	cmp	r2, #0
  2ce2aa:	d000      	beq.n	2ce2ae <_ZN12StoryManager5setupEv+0x12>
  2ce2ac:	bd70      	pop	{r4, r5, r6, pc}
  2ce2ae:	4908      	ldr	r1, [pc, #32]	(2ce2d0 <_ZN12StoryManager5setupEv+0x34>)
  2ce2b0:	223c      	movs	r2, #60
  2ce2b2:	2038      	movs	r0, #56
  2ce2b4:	1859      	adds	r1, r3, r1
  2ce2b6:	2301      	movs	r3, #1
  2ce2b8:	f7b3 f932 	bl	281520 <_Z11CustomAllocjPKcii>
  2ce2bc:	1c05      	adds	r5, r0, #0
  2ce2be:	f7ff ffbb 	bl	2ce238 <_ZN12StoryManagerC1Ev>
  2ce2c2:	6025      	str	r5, [r4, #0]
  2ce2c4:	e7f2      	b.n	2ce2ac <_ZN12StoryManager5setupEv+0x10>
  2ce2c6:	46c0      	nop			(mov r8, r8)
  2ce2c8:	003a58e2 	.word	0x003a58e2
  2ce2cc:	00002908 	.word	0x00002908
  2ce2d0:	fff47388 	.word	0xfff47388
