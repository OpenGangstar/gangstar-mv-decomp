/* _ZlsIiER15WriteFileStreamS1_RKT_
 * WriteFileStream& operator<< <int>(WriteFileStream&, int const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66927
 * Address: 0x0028efe1  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66927
 * Status: analysis listing
 */

0028efe0 <_ZlsIiER15WriteFileStreamS1_RKT_>:
  28efe0:	b510      	push	{r4, lr}
  28efe2:	680b      	ldr	r3, [r1, #0]
  28efe4:	b082      	sub	sp, #8
  28efe6:	1c04      	adds	r4, r0, #0
  28efe8:	9301      	str	r3, [sp, #4]
  28efea:	7903      	ldrb	r3, [r0, #4]
  28efec:	a901      	add	r1, sp, #4
  28efee:	2b00      	cmp	r3, #0
  28eff0:	d00a      	beq.n	28f008 <_ZlsIiER15WriteFileStreamS1_RKT_+0x28>
  28eff2:	78ca      	ldrb	r2, [r1, #3]
  28eff4:	466b      	mov	r3, sp
  28eff6:	701a      	strb	r2, [r3, #0]
  28eff8:	788a      	ldrb	r2, [r1, #2]
  28effa:	705a      	strb	r2, [r3, #1]
  28effc:	784a      	ldrb	r2, [r1, #1]
  28effe:	709a      	strb	r2, [r3, #2]
  28f000:	780a      	ldrb	r2, [r1, #0]
  28f002:	70da      	strb	r2, [r3, #3]
  28f004:	9b00      	ldr	r3, [sp, #0]
  28f006:	9301      	str	r3, [sp, #4]
  28f008:	6820      	ldr	r0, [r4, #0]
  28f00a:	2204      	movs	r2, #4
  28f00c:	6803      	ldr	r3, [r0, #0]
  28f00e:	68db      	ldr	r3, [r3, #12]
  28f010:	4798      	blx	r3
  28f012:	b002      	add	sp, #8
  28f014:	1c20      	adds	r0, r4, #0
  28f016:	bd10      	pop	{r4, pc}
