/* _ZrsI13Box2DUserInfoER14ReadFileStreamS2_RT_
 * ReadFileStream& operator>><Box2DUserInfo>(ReadFileStream&, Box2DUserInfo&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50326
 * Address: 0x0028ef71  Size: 0x4e
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: stream operator with explicit file-stream type
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50326
 * Status: analysis listing
 */

0028ef70 <_ZrsI13Box2DUserInfoER14ReadFileStreamS2_RT_>:
  28ef70:	b530      	push	{r4, r5, lr}
  28ef72:	b083      	sub	sp, #12
  28ef74:	1c0c      	adds	r4, r1, #0
  28ef76:	3104      	adds	r1, #4
  28ef78:	1c05      	adds	r5, r0, #0
  28ef7a:	f7ff ffc5 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28ef7e:	1c21      	adds	r1, r4, #0
  28ef80:	3108      	adds	r1, #8
  28ef82:	f7ff ffc1 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28ef86:	1c21      	adds	r1, r4, #0
  28ef88:	310c      	adds	r1, #12
  28ef8a:	f7ff ffbd 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28ef8e:	1c21      	adds	r1, r4, #0
  28ef90:	3110      	adds	r1, #16
  28ef92:	f7ff ffb9 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28ef96:	1c21      	adds	r1, r4, #0
  28ef98:	3114      	adds	r1, #20
  28ef9a:	f7ff fe69 	bl	28ec70 <_ZrsIbER14ReadFileStreamS1_RT_>
  28ef9e:	a901      	add	r1, sp, #4
  28efa0:	f7ff ffcc 	bl	28ef3c <_ZrsIjER14ReadFileStreamS1_RT_>
  28efa4:	1c21      	adds	r1, r4, #0
  28efa6:	311c      	adds	r1, #28
  28efa8:	f7ff ffae 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28efac:	1c21      	adds	r1, r4, #0
  28efae:	3120      	adds	r1, #32
  28efb0:	f7ff ffaa 	bl	28ef08 <_ZrsIfER14ReadFileStreamS1_RT_>
  28efb4:	9b01      	ldr	r3, [sp, #4]
  28efb6:	b003      	add	sp, #12
  28efb8:	1c28      	adds	r0, r5, #0
  28efba:	61a3      	str	r3, [r4, #24]
  28efbc:	bd30      	pop	{r4, r5, pc}
