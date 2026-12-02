/* _ZN8MemBlock4FreeEPv
 * MemBlock::Free(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62846
 * Address: 0x00281471  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemBlock
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62846
 * Status: analysis listing
 */

00281470 <_ZN8MemBlock4FreeEPv>:
  281470:	b570      	push	{r4, r5, r6, lr}
  281472:	4b0a      	ldr	r3, [pc, #40]	(28149c <_ZN8MemBlock4FreeEPv+0x2c>)
  281474:	6802      	ldr	r2, [r0, #0]
  281476:	1c04      	adds	r4, r0, #0
  281478:	447b      	add	r3, pc
  28147a:	4291      	cmp	r1, r2
  28147c:	d303      	bcc.n	281486 <_ZN8MemBlock4FreeEPv+0x16>
  28147e:	6840      	ldr	r0, [r0, #4]
  281480:	1812      	adds	r2, r2, r0
  281482:	4291      	cmp	r1, r2
  281484:	d908      	bls.n	281498 <_ZN8MemBlock4FreeEPv+0x28>
  281486:	4a06      	ldr	r2, [pc, #24]	(2814a0 <_ZN8MemBlock4FreeEPv+0x30>)
  281488:	1c08      	adds	r0, r1, #0
  28148a:	2100      	movs	r1, #0
  28148c:	589d      	ldr	r5, [r3, r2]
  28148e:	2300      	movs	r3, #0
  281490:	602b      	str	r3, [r5, #0]
  281492:	f7ff ff91 	bl	2813b8 <_Z10CustomFreePvi>
  281496:	602c      	str	r4, [r5, #0]
  281498:	bd70      	pop	{r4, r5, r6, pc}
  28149a:	46c0      	nop			(mov r8, r8)
  28149c:	003f270c 	.word	0x003f270c
  2814a0:	00000540 	.word	0x00000540
