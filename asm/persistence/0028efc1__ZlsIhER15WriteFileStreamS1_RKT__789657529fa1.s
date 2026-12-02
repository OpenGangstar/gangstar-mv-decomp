/* _ZlsIhER15WriteFileStreamS1_RKT_
 * WriteFileStream& operator<< <unsigned char>(WriteFileStream&, unsigned char const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47857
 * Address: 0x0028efc1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47857
 * Status: analysis listing
 */

0028efc0 <_ZlsIhER15WriteFileStreamS1_RKT_>:
  28efc0:	b510      	push	{r4, lr}
  28efc2:	780b      	ldrb	r3, [r1, #0]
  28efc4:	b082      	sub	sp, #8
  28efc6:	466a      	mov	r2, sp
  28efc8:	3207      	adds	r2, #7
  28efca:	7013      	strb	r3, [r2, #0]
  28efcc:	1c04      	adds	r4, r0, #0
  28efce:	6800      	ldr	r0, [r0, #0]
  28efd0:	1c11      	adds	r1, r2, #0
  28efd2:	2201      	movs	r2, #1
  28efd4:	6803      	ldr	r3, [r0, #0]
  28efd6:	68db      	ldr	r3, [r3, #12]
  28efd8:	4798      	blx	r3
  28efda:	b002      	add	sp, #8
  28efdc:	1c20      	adds	r0, r4, #0
  28efde:	bd10      	pop	{r4, pc}
