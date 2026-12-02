/* _ZrsI21SCollisionVertexIndexER14ReadFileStreamS2_RT_
 * ReadFileStream& operator>><SCollisionVertexIndex>(ReadFileStream&, SCollisionVertexIndex&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62101
 * Address: 0x0028f2ed  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62101
 * Status: analysis listing
 */

0028f2ec <_ZrsI21SCollisionVertexIndexER14ReadFileStreamS2_RT_>:
  28f2ec:	b570      	push	{r4, r5, r6, lr}
  28f2ee:	1c0c      	adds	r4, r1, #0
  28f2f0:	1c05      	adds	r5, r0, #0
  28f2f2:	f7ff ffe5 	bl	28f2c0 <_ZrsItER14ReadFileStreamS1_RT_>
  28f2f6:	1ca1      	adds	r1, r4, #2
  28f2f8:	f7ff ffe2 	bl	28f2c0 <_ZrsItER14ReadFileStreamS1_RT_>
  28f2fc:	1d21      	adds	r1, r4, #4
  28f2fe:	f7ff ffdf 	bl	28f2c0 <_ZrsItER14ReadFileStreamS1_RT_>
  28f302:	1da1      	adds	r1, r4, #6
  28f304:	f7ff ffdc 	bl	28f2c0 <_ZrsItER14ReadFileStreamS1_RT_>
  28f308:	1c21      	adds	r1, r4, #0
  28f30a:	3108      	adds	r1, #8
  28f30c:	f7ff fcb0 	bl	28ec70 <_ZrsIbER14ReadFileStreamS1_RT_>
  28f310:	1c28      	adds	r0, r5, #0
  28f312:	bd70      	pop	{r4, r5, r6, pc}
