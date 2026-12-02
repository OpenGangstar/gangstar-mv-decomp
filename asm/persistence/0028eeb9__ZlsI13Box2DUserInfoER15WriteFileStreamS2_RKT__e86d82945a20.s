/* _ZlsI13Box2DUserInfoER15WriteFileStreamS2_RKT_
 * WriteFileStream& operator<< <Box2DUserInfo>(WriteFileStream&, Box2DUserInfo const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46078
 * Address: 0x0028eeb9  Size: 0x4e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46078
 * Status: analysis listing
 */

0028eeb8 <_ZlsI13Box2DUserInfoER15WriteFileStreamS2_RKT_>:
  28eeb8:	b530      	push	{r4, r5, lr}
  28eeba:	698b      	ldr	r3, [r1, #24]
  28eebc:	b083      	sub	sp, #12
  28eebe:	1c0c      	adds	r4, r1, #0
  28eec0:	3104      	adds	r1, #4
  28eec2:	9301      	str	r3, [sp, #4]
  28eec4:	1c05      	adds	r5, r0, #0
  28eec6:	f7ff ffbf 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28eeca:	1c21      	adds	r1, r4, #0
  28eecc:	3108      	adds	r1, #8
  28eece:	f7ff ffbb 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28eed2:	1c21      	adds	r1, r4, #0
  28eed4:	310c      	adds	r1, #12
  28eed6:	f7ff ffb7 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28eeda:	1c21      	adds	r1, r4, #0
  28eedc:	3110      	adds	r1, #16
  28eede:	f7ff ffb3 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28eee2:	1c21      	adds	r1, r4, #0
  28eee4:	3114      	adds	r1, #20
  28eee6:	f7ff fed7 	bl	28ec98 <_ZlsIbER15WriteFileStreamS1_RKT_>
  28eeea:	a901      	add	r1, sp, #4
  28eeec:	f7ff ffc8 	bl	28ee80 <_ZlsIjER15WriteFileStreamS1_RKT_>
  28eef0:	1c21      	adds	r1, r4, #0
  28eef2:	311c      	adds	r1, #28
  28eef4:	f7ff ffa8 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28eef8:	1c21      	adds	r1, r4, #0
  28eefa:	3120      	adds	r1, #32
  28eefc:	f7ff ffa4 	bl	28ee48 <_ZlsIfER15WriteFileStreamS1_RKT_>
  28ef00:	b003      	add	sp, #12
  28ef02:	1c28      	adds	r0, r5, #0
  28ef04:	bd30      	pop	{r4, r5, pc}
