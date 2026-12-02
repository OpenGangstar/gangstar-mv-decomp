/* _ZN5TrailC1Ev
 * Trail::Trail()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53739
 * Address: 0x002e1be9  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Trail
 * Source file candidate: Trail.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53739
 * Status: analysis listing
 */

002e1be8 <_ZN5TrailC1Ev>:
  2e1be8:	b570      	push	{r4, r5, r6, lr}
  2e1bea:	4b15      	ldr	r3, [pc, #84]	(2e1c40 <_ZN5TrailC1Ev+0x58>)
  2e1bec:	4a15      	ldr	r2, [pc, #84]	(2e1c44 <_ZN5TrailC1Ev+0x5c>)
  2e1bee:	2500      	movs	r5, #0
  2e1bf0:	447b      	add	r3, pc
  2e1bf2:	589a      	ldr	r2, [r3, r2]
  2e1bf4:	2300      	movs	r3, #0
  2e1bf6:	6303      	str	r3, [r0, #48]
  2e1bf8:	6343      	str	r3, [r0, #52]
  2e1bfa:	6383      	str	r3, [r0, #56]
  2e1bfc:	2396      	movs	r3, #150
  2e1bfe:	3208      	adds	r2, #8
  2e1c00:	009b      	lsls	r3, r3, #2
  2e1c02:	6485      	str	r5, [r0, #72]
  2e1c04:	64c5      	str	r5, [r0, #76]
  2e1c06:	6505      	str	r5, [r0, #80]
  2e1c08:	6002      	str	r2, [r0, #0]
  2e1c0a:	6043      	str	r3, [r0, #4]
  2e1c0c:	490e      	ldr	r1, [pc, #56]	(2e1c48 <_ZN5TrailC1Ev+0x60>)
  2e1c0e:	1c04      	adds	r4, r0, #0
  2e1c10:	f7ff ffe8 	bl	2e1be4 <_ZN5Trail15SetSegmentWidthEf>
  2e1c14:	2301      	movs	r3, #1
  2e1c16:	425b      	negs	r3, r3
  2e1c18:	2243      	movs	r2, #67
  2e1c1a:	54a3      	strb	r3, [r4, r2]
  2e1c1c:	2242      	movs	r2, #66
  2e1c1e:	54a3      	strb	r3, [r4, r2]
  2e1c20:	2241      	movs	r2, #65
  2e1c22:	54a3      	strb	r3, [r4, r2]
  2e1c24:	2240      	movs	r2, #64
  2e1c26:	54a3      	strb	r3, [r4, r2]
  2e1c28:	2344      	movs	r3, #68
  2e1c2a:	6125      	str	r5, [r4, #16]
  2e1c2c:	6165      	str	r5, [r4, #20]
  2e1c2e:	61a5      	str	r5, [r4, #24]
  2e1c30:	61e5      	str	r5, [r4, #28]
  2e1c32:	6225      	str	r5, [r4, #32]
  2e1c34:	6265      	str	r5, [r4, #36]
  2e1c36:	62a5      	str	r5, [r4, #40]
  2e1c38:	62e5      	str	r5, [r4, #44]
  2e1c3a:	54e5      	strb	r5, [r4, r3]
  2e1c3c:	1c20      	adds	r0, r4, #0
  2e1c3e:	bd70      	pop	{r4, r5, r6, pc}
  2e1c40:	00391f94 	.word	0x00391f94
  2e1c44:	00001680 	.word	0x00001680
  2e1c48:	41c80000 	.word	0x41c80000
