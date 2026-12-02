/* _ZlsItER15WriteFileStreamS1_RKT_
 * WriteFileStream& operator<< <unsigned short>(WriteFileStream&, unsigned short const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47208
 * Address: 0x0028f019  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47208
 * Status: analysis listing
 */

0028f018 <_ZlsItER15WriteFileStreamS1_RKT_>:
  28f018:	b510      	push	{r4, lr}
  28f01a:	880b      	ldrh	r3, [r1, #0]
  28f01c:	b082      	sub	sp, #8
  28f01e:	466a      	mov	r2, sp
  28f020:	3206      	adds	r2, #6
  28f022:	8013      	strh	r3, [r2, #0]
  28f024:	7903      	ldrb	r3, [r0, #4]
  28f026:	1c04      	adds	r4, r0, #0
  28f028:	2b00      	cmp	r3, #0
  28f02a:	d006      	beq.n	28f03a <_ZlsItER15WriteFileStreamS1_RKT_+0x22>
  28f02c:	7851      	ldrb	r1, [r2, #1]
  28f02e:	ab01      	add	r3, sp, #4
  28f030:	7019      	strb	r1, [r3, #0]
  28f032:	7811      	ldrb	r1, [r2, #0]
  28f034:	7059      	strb	r1, [r3, #1]
  28f036:	881b      	ldrh	r3, [r3, #0]
  28f038:	8013      	strh	r3, [r2, #0]
  28f03a:	6820      	ldr	r0, [r4, #0]
  28f03c:	1c11      	adds	r1, r2, #0
  28f03e:	2202      	movs	r2, #2
  28f040:	6803      	ldr	r3, [r0, #0]
  28f042:	68db      	ldr	r3, [r3, #12]
  28f044:	4798      	blx	r3
  28f046:	b002      	add	sp, #8
  28f048:	1c20      	adds	r0, r4, #0
  28f04a:	bd10      	pop	{r4, pc}
