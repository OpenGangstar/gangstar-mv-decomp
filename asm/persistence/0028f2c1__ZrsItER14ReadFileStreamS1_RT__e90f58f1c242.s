/* _ZrsItER14ReadFileStreamS1_RT_
 * ReadFileStream& operator>><unsigned short>(ReadFileStream&, unsigned short&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55490
 * Address: 0x0028f2c1  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55490
 * Status: analysis listing
 */

0028f2c0 <_ZrsItER14ReadFileStreamS1_RT_>:
  28f2c0:	b530      	push	{r4, r5, lr}
  28f2c2:	1c04      	adds	r4, r0, #0
  28f2c4:	6800      	ldr	r0, [r0, #0]
  28f2c6:	b083      	sub	sp, #12
  28f2c8:	2202      	movs	r2, #2
  28f2ca:	6803      	ldr	r3, [r0, #0]
  28f2cc:	1c0d      	adds	r5, r1, #0
  28f2ce:	68db      	ldr	r3, [r3, #12]
  28f2d0:	4798      	blx	r3
  28f2d2:	7923      	ldrb	r3, [r4, #4]
  28f2d4:	2b00      	cmp	r3, #0
  28f2d6:	d006      	beq.n	28f2e6 <_ZrsItER14ReadFileStreamS1_RT_+0x26>
  28f2d8:	786a      	ldrb	r2, [r5, #1]
  28f2da:	ab01      	add	r3, sp, #4
  28f2dc:	701a      	strb	r2, [r3, #0]
  28f2de:	782a      	ldrb	r2, [r5, #0]
  28f2e0:	705a      	strb	r2, [r3, #1]
  28f2e2:	881b      	ldrh	r3, [r3, #0]
  28f2e4:	802b      	strh	r3, [r5, #0]
  28f2e6:	b003      	add	sp, #12
  28f2e8:	1c20      	adds	r0, r4, #0
  28f2ea:	bd30      	pop	{r4, r5, pc}
