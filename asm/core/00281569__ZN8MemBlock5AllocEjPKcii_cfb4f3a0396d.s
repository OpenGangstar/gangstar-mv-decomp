/* _ZN8MemBlock5AllocEjPKcii
 * MemBlock::Alloc(unsigned int, char const*, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68870
 * Address: 0x00281569  Size: 0x4c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:MemBlock
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68870
 * Status: analysis listing
 */

00281568 <_ZN8MemBlock5AllocEjPKcii>:
  281568:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  28156a:	1c04      	adds	r4, r0, #0
  28156c:	68a5      	ldr	r5, [r4, #8]
  28156e:	4e0f      	ldr	r6, [pc, #60]	(2815ac <_ZN8MemBlock5AllocEjPKcii+0x44>)
  281570:	1c08      	adds	r0, r1, #0
  281572:	194f      	adds	r7, r1, r5
  281574:	6861      	ldr	r1, [r4, #4]
  281576:	447e      	add	r6, pc
  281578:	428f      	cmp	r7, r1
  28157a:	d208      	bcs.n	28158e <_ZN8MemBlock5AllocEjPKcii+0x26>
  28157c:	2104      	movs	r1, #4
  28157e:	6826      	ldr	r6, [r4, #0]
  281580:	f7ff fe40 	bl	281204 <_ZN3glf7RoundUpIjEET_S1_j>
  281584:	1976      	adds	r6, r6, r5
  281586:	1945      	adds	r5, r0, r5
  281588:	60a5      	str	r5, [r4, #8]
  28158a:	1c30      	adds	r0, r6, #0
  28158c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  28158e:	68e1      	ldr	r1, [r4, #12]
  281590:	1809      	adds	r1, r1, r0
  281592:	60e1      	str	r1, [r4, #12]
  281594:	4906      	ldr	r1, [pc, #24]	(2815b0 <_ZN8MemBlock5AllocEjPKcii+0x48>)
  281596:	5875      	ldr	r5, [r6, r1]
  281598:	2100      	movs	r1, #0
  28159a:	6029      	str	r1, [r5, #0]
  28159c:	1c11      	adds	r1, r2, #0
  28159e:	1c1a      	adds	r2, r3, #0
  2815a0:	2300      	movs	r3, #0
  2815a2:	f7ff ffbd 	bl	281520 <_Z11CustomAllocjPKcii>
  2815a6:	602c      	str	r4, [r5, #0]
  2815a8:	1c06      	adds	r6, r0, #0
  2815aa:	e7ee      	b.n	28158a <_ZN8MemBlock5AllocEjPKcii+0x22>
  2815ac:	003f260e 	.word	0x003f260e
  2815b0:	00000540 	.word	0x00000540
