/* _ZlsIfER15WriteFileStreamS1_RKT_
 * WriteFileStream& operator<< <float>(WriteFileStream&, float const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50830
 * Address: 0x0028ee49  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50830
 * Status: analysis listing
 */

0028ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>:
  28ee48:	b510      	push	{r4, lr}
  28ee4a:	680b      	ldr	r3, [r1, #0]
  28ee4c:	b082      	sub	sp, #8
  28ee4e:	1c04      	adds	r4, r0, #0
  28ee50:	9301      	str	r3, [sp, #4]
  28ee52:	7903      	ldrb	r3, [r0, #4]
  28ee54:	a901      	add	r1, sp, #4
  28ee56:	2b00      	cmp	r3, #0
  28ee58:	d00a      	beq.n	28ee70 <_ZlsIfER15WriteFileStreamS1_RKT_+0x28>
  28ee5a:	78ca      	ldrb	r2, [r1, #3]
  28ee5c:	466b      	mov	r3, sp
  28ee5e:	701a      	strb	r2, [r3, #0]
  28ee60:	788a      	ldrb	r2, [r1, #2]
  28ee62:	705a      	strb	r2, [r3, #1]
  28ee64:	784a      	ldrb	r2, [r1, #1]
  28ee66:	709a      	strb	r2, [r3, #2]
  28ee68:	780a      	ldrb	r2, [r1, #0]
  28ee6a:	70da      	strb	r2, [r3, #3]
  28ee6c:	9b00      	ldr	r3, [sp, #0]
  28ee6e:	9301      	str	r3, [sp, #4]
  28ee70:	6820      	ldr	r0, [r4, #0]
  28ee72:	2204      	movs	r2, #4
  28ee74:	6803      	ldr	r3, [r0, #0]
  28ee76:	68db      	ldr	r3, [r3, #12]
  28ee78:	4798      	blx	r3
  28ee7a:	b002      	add	sp, #8
  28ee7c:	1c20      	adds	r0, r4, #0
  28ee7e:	bd10      	pop	{r4, pc}
