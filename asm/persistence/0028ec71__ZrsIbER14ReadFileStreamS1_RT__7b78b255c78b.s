/* _ZrsIbER14ReadFileStreamS1_RT_
 * ReadFileStream& operator>><bool>(ReadFileStream&, bool&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70229
 * Address: 0x0028ec71  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70229
 * Status: analysis listing
 */

0028ec70 <_ZrsIbER14ReadFileStreamS1_RT_>:
  28ec70:	b570      	push	{r4, r5, r6, lr}
  28ec72:	1c04      	adds	r4, r0, #0
  28ec74:	6800      	ldr	r0, [r0, #0]
  28ec76:	b082      	sub	sp, #8
  28ec78:	466d      	mov	r5, sp
  28ec7a:	6803      	ldr	r3, [r0, #0]
  28ec7c:	3507      	adds	r5, #7
  28ec7e:	1c0e      	adds	r6, r1, #0
  28ec80:	2201      	movs	r2, #1
  28ec82:	1c29      	adds	r1, r5, #0
  28ec84:	68db      	ldr	r3, [r3, #12]
  28ec86:	4798      	blx	r3
  28ec88:	782b      	ldrb	r3, [r5, #0]
  28ec8a:	b002      	add	sp, #8
  28ec8c:	1c20      	adds	r0, r4, #0
  28ec8e:	1e5a      	subs	r2, r3, #1
  28ec90:	4193      	sbcs	r3, r2
  28ec92:	7033      	strb	r3, [r6, #0]
  28ec94:	bd70      	pop	{r4, r5, r6, pc}
