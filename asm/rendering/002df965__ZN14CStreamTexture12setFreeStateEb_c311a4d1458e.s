/* _ZN14CStreamTexture12setFreeStateEb
 * CStreamTexture::setFreeState(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71100
 * Address: 0x002df965  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTexture
 * Source file candidate: CStreamTexture.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71100
 * Status: analysis listing
 */

002df964 <_ZN14CStreamTexture12setFreeStateEb>:
  2df964:	2240      	movs	r2, #64
  2df966:	5481      	strb	r1, [r0, r2]
  2df968:	1e4a      	subs	r2, r1, #1
  2df96a:	4191      	sbcs	r1, r2
  2df96c:	4b05      	ldr	r3, [pc, #20]	(2df984 <_ZN14CStreamTexture12setFreeStateEb+0x20>)
  2df96e:	2201      	movs	r2, #1
  2df970:	4249      	negs	r1, r1
  2df972:	4311      	orrs	r1, r2
  2df974:	4a04      	ldr	r2, [pc, #16]	(2df988 <_ZN14CStreamTexture12setFreeStateEb+0x24>)
  2df976:	447b      	add	r3, pc
  2df978:	589b      	ldr	r3, [r3, r2]
  2df97a:	681a      	ldr	r2, [r3, #0]
  2df97c:	1889      	adds	r1, r1, r2
  2df97e:	6019      	str	r1, [r3, #0]
  2df980:	4770      	bx	lr
  2df982:	46c0      	nop			(mov r8, r8)
  2df984:	0039420e 	.word	0x0039420e
  2df988:	00002108 	.word	0x00002108
