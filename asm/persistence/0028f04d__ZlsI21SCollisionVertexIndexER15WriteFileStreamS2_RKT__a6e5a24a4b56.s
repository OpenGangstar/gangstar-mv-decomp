/* _ZlsI21SCollisionVertexIndexER15WriteFileStreamS2_RKT_
 * WriteFileStream& operator<< <SCollisionVertexIndex>(WriteFileStream&, SCollisionVertexIndex const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53831
 * Address: 0x0028f04d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53831
 * Status: analysis listing
 */

0028f04c <_ZlsI21SCollisionVertexIndexER15WriteFileStreamS2_RKT_>:
  28f04c:	b570      	push	{r4, r5, r6, lr}
  28f04e:	1c0c      	adds	r4, r1, #0
  28f050:	1c05      	adds	r5, r0, #0
  28f052:	f7ff ffe1 	bl	28f018 <_ZlsItER15WriteFileStreamS1_RKT_>
  28f056:	1ca1      	adds	r1, r4, #2
  28f058:	f7ff ffde 	bl	28f018 <_ZlsItER15WriteFileStreamS1_RKT_>
  28f05c:	1d21      	adds	r1, r4, #4
  28f05e:	f7ff ffdb 	bl	28f018 <_ZlsItER15WriteFileStreamS1_RKT_>
  28f062:	1da1      	adds	r1, r4, #6
  28f064:	f7ff ffd8 	bl	28f018 <_ZlsItER15WriteFileStreamS1_RKT_>
  28f068:	1c21      	adds	r1, r4, #0
  28f06a:	3108      	adds	r1, #8
  28f06c:	f7ff fe14 	bl	28ec98 <_ZlsIbER15WriteFileStreamS1_RKT_>
  28f070:	1c28      	adds	r0, r5, #0
  28f072:	bd70      	pop	{r4, r5, r6, pc}
