/* _Z10StartBlockjPc
 * StartBlock(unsigned int, char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58147
 * Address: 0x00281735  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:StartBlock
 * Source file candidate: memory.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58147
 * Status: analysis listing
 */

00281734 <_Z10StartBlockjPc>:
  281734:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  281736:	465f      	mov	r7, fp
  281738:	4656      	mov	r6, sl
  28173a:	464d      	mov	r5, r9
  28173c:	4644      	mov	r4, r8
  28173e:	b4f0      	push	{r4, r5, r6, r7}
  281740:	4c1c      	ldr	r4, [pc, #112]	(2817b4 <_Z10StartBlockjPc+0x80>)
  281742:	4b1d      	ldr	r3, [pc, #116]	(2817b8 <_Z10StartBlockjPc+0x84>)
  281744:	4683      	mov	fp, r0
  281746:	447c      	add	r4, pc
  281748:	58e3      	ldr	r3, [r4, r3]
  28174a:	4f1c      	ldr	r7, [pc, #112]	(2817bc <_Z10StartBlockjPc+0x88>)
  28174c:	681d      	ldr	r5, [r3, #0]
  28174e:	00a8      	lsls	r0, r5, #2
  281750:	1942      	adds	r2, r0, r5
  281752:	0092      	lsls	r2, r2, #2
  281754:	4692      	mov	sl, r2
  281756:	59e2      	ldr	r2, [r4, r7]
  281758:	4680      	mov	r8, r0
  28175a:	1c16      	adds	r6, r2, #0
  28175c:	4691      	mov	r9, r2
  28175e:	1c6a      	adds	r2, r5, #1
  281760:	4456      	add	r6, sl
  281762:	601a      	str	r2, [r3, #0]
  281764:	2900      	cmp	r1, #0
  281766:	d019      	beq.n	28179c <_Z10StartBlockjPc+0x68>
  281768:	4653      	mov	r3, sl
  28176a:	444b      	add	r3, r9
  28176c:	6019      	str	r1, [r3, #0]
  28176e:	1c33      	adds	r3, r6, #0
  281770:	3310      	adds	r3, #16
  281772:	2200      	movs	r2, #0
  281774:	705a      	strb	r2, [r3, #1]
  281776:	59e3      	ldr	r3, [r4, r7]
  281778:	4445      	add	r5, r8
  28177a:	00ad      	lsls	r5, r5, #2
  28177c:	195d      	adds	r5, r3, r5
  28177e:	2300      	movs	r3, #0
  281780:	60ab      	str	r3, [r5, #8]
  281782:	60eb      	str	r3, [r5, #12]
  281784:	4b0e      	ldr	r3, [pc, #56]	(2817c0 <_Z10StartBlockjPc+0x8c>)
  281786:	4658      	mov	r0, fp
  281788:	6068      	str	r0, [r5, #4]
  28178a:	58e3      	ldr	r3, [r4, r3]
  28178c:	1c30      	adds	r0, r6, #0
  28178e:	601e      	str	r6, [r3, #0]
  281790:	bc3c      	pop	{r2, r3, r4, r5}
  281792:	4690      	mov	r8, r2
  281794:	4699      	mov	r9, r3
  281796:	46a2      	mov	sl, r4
  281798:	46ab      	mov	fp, r5
  28179a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  28179c:	4909      	ldr	r1, [pc, #36]	(2817c4 <_Z10StartBlockjPc+0x90>)
  28179e:	2300      	movs	r3, #0
  2817a0:	4658      	mov	r0, fp
  2817a2:	1861      	adds	r1, r4, r1
  2817a4:	2245      	movs	r2, #69
  2817a6:	f7ff febb 	bl	281520 <_Z11CustomAllocjPKcii>
  2817aa:	2301      	movs	r3, #1
  2817ac:	6030      	str	r0, [r6, #0]
  2817ae:	7473      	strb	r3, [r6, #17]
  2817b0:	e7e1      	b.n	281776 <_Z10StartBlockjPc+0x42>
  2817b2:	46c0      	nop			(mov r8, r8)
  2817b4:	003f243e 	.word	0x003f243e
  2817b8:	000034c4 	.word	0x000034c4
  2817bc:	000018a4 	.word	0x000018a4
  2817c0:	00000540 	.word	0x00000540
  2817c4:	fff4371c 	.word	0xfff4371c
