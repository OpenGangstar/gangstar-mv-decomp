/* _ZrsIfER14ReadFileStreamS1_RT_
 * ReadFileStream& operator>><float>(ReadFileStream&, float&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48628
 * Address: 0x0028ef09  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48628
 * Status: analysis listing
 */

0028ef08 <_ZrsIfER14ReadFileStreamS1_RT_>:
  28ef08:	b530      	push	{r4, r5, lr}
  28ef0a:	1c05      	adds	r5, r0, #0
  28ef0c:	6800      	ldr	r0, [r0, #0]
  28ef0e:	b083      	sub	sp, #12
  28ef10:	2204      	movs	r2, #4
  28ef12:	6803      	ldr	r3, [r0, #0]
  28ef14:	1c0c      	adds	r4, r1, #0
  28ef16:	68db      	ldr	r3, [r3, #12]
  28ef18:	4798      	blx	r3
  28ef1a:	792b      	ldrb	r3, [r5, #4]
  28ef1c:	2b00      	cmp	r3, #0
  28ef1e:	d00a      	beq.n	28ef36 <_ZrsIfER14ReadFileStreamS1_RT_+0x2e>
  28ef20:	78e2      	ldrb	r2, [r4, #3]
  28ef22:	ab01      	add	r3, sp, #4
  28ef24:	701a      	strb	r2, [r3, #0]
  28ef26:	78a2      	ldrb	r2, [r4, #2]
  28ef28:	705a      	strb	r2, [r3, #1]
  28ef2a:	7862      	ldrb	r2, [r4, #1]
  28ef2c:	709a      	strb	r2, [r3, #2]
  28ef2e:	7822      	ldrb	r2, [r4, #0]
  28ef30:	70da      	strb	r2, [r3, #3]
  28ef32:	9b01      	ldr	r3, [sp, #4]
  28ef34:	6023      	str	r3, [r4, #0]
  28ef36:	b003      	add	sp, #12
  28ef38:	1c28      	adds	r0, r5, #0
  28ef3a:	bd30      	pop	{r4, r5, pc}
