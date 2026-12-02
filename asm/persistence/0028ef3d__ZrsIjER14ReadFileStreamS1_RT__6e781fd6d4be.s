/* _ZrsIjER14ReadFileStreamS1_RT_
 * ReadFileStream& operator>><unsigned int>(ReadFileStream&, unsigned int&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50314
 * Address: 0x0028ef3d  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50314
 * Status: analysis listing
 */

0028ef3c <_ZrsIjER14ReadFileStreamS1_RT_>:
  28ef3c:	b530      	push	{r4, r5, lr}
  28ef3e:	1c05      	adds	r5, r0, #0
  28ef40:	6800      	ldr	r0, [r0, #0]
  28ef42:	b083      	sub	sp, #12
  28ef44:	2204      	movs	r2, #4
  28ef46:	6803      	ldr	r3, [r0, #0]
  28ef48:	1c0c      	adds	r4, r1, #0
  28ef4a:	68db      	ldr	r3, [r3, #12]
  28ef4c:	4798      	blx	r3
  28ef4e:	792b      	ldrb	r3, [r5, #4]
  28ef50:	2b00      	cmp	r3, #0
  28ef52:	d00a      	beq.n	28ef6a <_ZrsIjER14ReadFileStreamS1_RT_+0x2e>
  28ef54:	78e2      	ldrb	r2, [r4, #3]
  28ef56:	ab01      	add	r3, sp, #4
  28ef58:	701a      	strb	r2, [r3, #0]
  28ef5a:	78a2      	ldrb	r2, [r4, #2]
  28ef5c:	705a      	strb	r2, [r3, #1]
  28ef5e:	7862      	ldrb	r2, [r4, #1]
  28ef60:	709a      	strb	r2, [r3, #2]
  28ef62:	7822      	ldrb	r2, [r4, #0]
  28ef64:	70da      	strb	r2, [r3, #3]
  28ef66:	9b01      	ldr	r3, [sp, #4]
  28ef68:	6023      	str	r3, [r4, #0]
  28ef6a:	b003      	add	sp, #12
  28ef6c:	1c28      	adds	r0, r5, #0
  28ef6e:	bd30      	pop	{r4, r5, pc}
