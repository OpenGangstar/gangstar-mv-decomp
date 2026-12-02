/* _Z11CustomAllocjPKcii
 * CustomAlloc(unsigned int, char const*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58167
 * Address: 0x00281521  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:CustomAlloc
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58167
 * Status: analysis listing
 */

00281520 <_Z11CustomAllocjPKcii>:
  281520:	b5f0      	push	{r4, r5, r6, r7, lr}
  281522:	4f0f      	ldr	r7, [pc, #60]	(281560 <_Z11CustomAllocjPKcii+0x40>)
  281524:	1c04      	adds	r4, r0, #0
  281526:	b083      	sub	sp, #12
  281528:	447f      	add	r7, pc
  28152a:	1c0e      	adds	r6, r1, #0
  28152c:	1c15      	adds	r5, r2, #0
  28152e:	2000      	movs	r0, #0
  281530:	2c00      	cmp	r4, #0
  281532:	d00a      	beq.n	28154a <_Z11CustomAllocjPKcii+0x2a>
  281534:	4a0b      	ldr	r2, [pc, #44]	(281564 <_Z11CustomAllocjPKcii+0x44>)
  281536:	58ba      	ldr	r2, [r7, r2]
  281538:	6810      	ldr	r0, [r2, #0]
  28153a:	2800      	cmp	r0, #0
  28153c:	d007      	beq.n	28154e <_Z11CustomAllocjPKcii+0x2e>
  28153e:	9300      	str	r3, [sp, #0]
  281540:	1c21      	adds	r1, r4, #0
  281542:	1c32      	adds	r2, r6, #0
  281544:	1c2b      	adds	r3, r5, #0
  281546:	f000 f80f 	bl	281568 <_ZN8MemBlock5AllocEjPKcii>
  28154a:	b003      	add	sp, #12
  28154c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  28154e:	f7ff fe85 	bl	28125c <_Z9GetMemMgrv>
  281552:	1c21      	adds	r1, r4, #0
  281554:	1c32      	adds	r2, r6, #0
  281556:	1c2b      	adds	r3, r5, #0
  281558:	f7ff fda0 	bl	28109c <_ZN6MemMgr5AllocEjPKci>
  28155c:	e7f5      	b.n	28154a <_Z11CustomAllocjPKcii+0x2a>
  28155e:	46c0      	nop			(mov r8, r8)
  281560:	003f265c 	.word	0x003f265c
  281564:	00000540 	.word	0x00000540
