/* _ZN5TrailC2Ev
 * Trail::Trail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48027
 * Address: 0x002e1c4d  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48027
 * Status: analysis listing
 */

002e1c4c <_ZN5TrailC2Ev>:
  2e1c4c:	b570      	push	{r4, r5, r6, lr}
  2e1c4e:	4b15      	ldr	r3, [pc, #84]	(2e1ca4 <_ZN5TrailC2Ev+0x58>)
  2e1c50:	4a15      	ldr	r2, [pc, #84]	(2e1ca8 <_ZN5TrailC2Ev+0x5c>)
  2e1c52:	2500      	movs	r5, #0
  2e1c54:	447b      	add	r3, pc
  2e1c56:	589a      	ldr	r2, [r3, r2]
  2e1c58:	2300      	movs	r3, #0
  2e1c5a:	6303      	str	r3, [r0, #48]
  2e1c5c:	6343      	str	r3, [r0, #52]
  2e1c5e:	6383      	str	r3, [r0, #56]
  2e1c60:	2396      	movs	r3, #150
  2e1c62:	3208      	adds	r2, #8
  2e1c64:	009b      	lsls	r3, r3, #2
  2e1c66:	6485      	str	r5, [r0, #72]
  2e1c68:	64c5      	str	r5, [r0, #76]
  2e1c6a:	6505      	str	r5, [r0, #80]
  2e1c6c:	6002      	str	r2, [r0, #0]
  2e1c6e:	6043      	str	r3, [r0, #4]
  2e1c70:	490e      	ldr	r1, [pc, #56]	(2e1cac <_ZN5TrailC2Ev+0x60>)
  2e1c72:	1c04      	adds	r4, r0, #0
  2e1c74:	f7ff ffb6 	bl	2e1be4 <_ZN5Trail15SetSegmentWidthEf>
  2e1c78:	2301      	movs	r3, #1
  2e1c7a:	425b      	negs	r3, r3
  2e1c7c:	2243      	movs	r2, #67
  2e1c7e:	54a3      	strb	r3, [r4, r2]
  2e1c80:	2242      	movs	r2, #66
  2e1c82:	54a3      	strb	r3, [r4, r2]
  2e1c84:	2241      	movs	r2, #65
  2e1c86:	54a3      	strb	r3, [r4, r2]
  2e1c88:	2240      	movs	r2, #64
  2e1c8a:	54a3      	strb	r3, [r4, r2]
  2e1c8c:	2344      	movs	r3, #68
  2e1c8e:	6125      	str	r5, [r4, #16]
  2e1c90:	6165      	str	r5, [r4, #20]
  2e1c92:	61a5      	str	r5, [r4, #24]
  2e1c94:	61e5      	str	r5, [r4, #28]
  2e1c96:	6225      	str	r5, [r4, #32]
  2e1c98:	6265      	str	r5, [r4, #36]
  2e1c9a:	62a5      	str	r5, [r4, #40]
  2e1c9c:	62e5      	str	r5, [r4, #44]
  2e1c9e:	54e5      	strb	r5, [r4, r3]
  2e1ca0:	1c20      	adds	r0, r4, #0
  2e1ca2:	bd70      	pop	{r4, r5, r6, pc}
  2e1ca4:	00391f30 	.word	0x00391f30
  2e1ca8:	00001680 	.word	0x00001680
  2e1cac:	41c80000 	.word	0x41c80000
