/* _ZlsIjER15WriteFileStreamS1_RKT_
 * WriteFileStream& operator<< <unsigned int>(WriteFileStream&, unsigned int const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52354
 * Address: 0x0028ee81  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52354
 * Status: analysis listing
 */

0028ee80 <_ZlsIjER15WriteFileStreamS1_RKT_>:
  28ee80:	b510      	push	{r4, lr}
  28ee82:	680b      	ldr	r3, [r1, #0]
  28ee84:	b082      	sub	sp, #8
  28ee86:	1c04      	adds	r4, r0, #0
  28ee88:	9301      	str	r3, [sp, #4]
  28ee8a:	7903      	ldrb	r3, [r0, #4]
  28ee8c:	a901      	add	r1, sp, #4
  28ee8e:	2b00      	cmp	r3, #0
  28ee90:	d00a      	beq.n	28eea8 <_ZlsIjER15WriteFileStreamS1_RKT_+0x28>
  28ee92:	78ca      	ldrb	r2, [r1, #3]
  28ee94:	466b      	mov	r3, sp
  28ee96:	701a      	strb	r2, [r3, #0]
  28ee98:	788a      	ldrb	r2, [r1, #2]
  28ee9a:	705a      	strb	r2, [r3, #1]
  28ee9c:	784a      	ldrb	r2, [r1, #1]
  28ee9e:	709a      	strb	r2, [r3, #2]
  28eea0:	780a      	ldrb	r2, [r1, #0]
  28eea2:	70da      	strb	r2, [r3, #3]
  28eea4:	9b00      	ldr	r3, [sp, #0]
  28eea6:	9301      	str	r3, [sp, #4]
  28eea8:	6820      	ldr	r0, [r4, #0]
  28eeaa:	2204      	movs	r2, #4
  28eeac:	6803      	ldr	r3, [r0, #0]
  28eeae:	68db      	ldr	r3, [r3, #12]
  28eeb0:	4798      	blx	r3
  28eeb2:	b002      	add	sp, #8
  28eeb4:	1c20      	adds	r0, r4, #0
  28eeb6:	bd10      	pop	{r4, pc}
