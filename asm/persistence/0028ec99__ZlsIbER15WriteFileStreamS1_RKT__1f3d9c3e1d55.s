/* _ZlsIbER15WriteFileStreamS1_RKT_
 * WriteFileStream& operator<< <bool>(WriteFileStream&, bool const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59214
 * Address: 0x0028ec99  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59214
 * Status: analysis listing
 */

0028ec98 <_ZlsIbER15WriteFileStreamS1_RKT_>:
  28ec98:	b510      	push	{r4, lr}
  28ec9a:	780b      	ldrb	r3, [r1, #0]
  28ec9c:	b082      	sub	sp, #8
  28ec9e:	4669      	mov	r1, sp
  28eca0:	1e5a      	subs	r2, r3, #1
  28eca2:	4193      	sbcs	r3, r2
  28eca4:	3107      	adds	r1, #7
  28eca6:	425b      	negs	r3, r3
  28eca8:	700b      	strb	r3, [r1, #0]
  28ecaa:	1c04      	adds	r4, r0, #0
  28ecac:	6800      	ldr	r0, [r0, #0]
  28ecae:	2201      	movs	r2, #1
  28ecb0:	6803      	ldr	r3, [r0, #0]
  28ecb2:	68db      	ldr	r3, [r3, #12]
  28ecb4:	4798      	blx	r3
  28ecb6:	b002      	add	sp, #8
  28ecb8:	1c20      	adds	r0, r4, #0
  28ecba:	bd10      	pop	{r4, pc}
