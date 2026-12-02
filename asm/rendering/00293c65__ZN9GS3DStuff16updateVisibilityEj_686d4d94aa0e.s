/* _ZN9GS3DStuff16updateVisibilityEj
 * GS3DStuff::updateVisibility(unsigned int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53592
 * Address: 0x00293c65  Size: 0x58
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53592
 * Status: analysis listing
 */

00293c64 <_ZN9GS3DStuff16updateVisibilityEj>:
  293c64:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  293c66:	4d13      	ldr	r5, [pc, #76]	(293cb4 <_ZN9GS3DStuff16updateVisibilityEj+0x50>)
  293c68:	4e13      	ldr	r6, [pc, #76]	(293cb8 <_ZN9GS3DStuff16updateVisibilityEj+0x54>)
  293c6a:	1c0f      	adds	r7, r1, #0
  293c6c:	447d      	add	r5, pc
  293c6e:	59ab      	ldr	r3, [r5, r6]
  293c70:	6859      	ldr	r1, [r3, #4]
  293c72:	681a      	ldr	r2, [r3, #0]
  293c74:	1a88      	subs	r0, r1, r2
  293c76:	1080      	asrs	r0, r0, #2
  293c78:	2800      	cmp	r0, #0
  293c7a:	d002      	beq.n	293c82 <_ZN9GS3DStuff16updateVisibilityEj+0x1e>
  293c7c:	4291      	cmp	r1, r2
  293c7e:	d000      	beq.n	293c82 <_ZN9GS3DStuff16updateVisibilityEj+0x1e>
  293c80:	605a      	str	r2, [r3, #4]
  293c82:	59ac      	ldr	r4, [r5, r6]
  293c84:	1c20      	adds	r0, r4, #0
  293c86:	f09a ffed 	bl	32ec64 <_ZN9SpawnZone20GetVisibleSpawnZonesERSt6vectorIPS_13GameAllocatorIS1_EE>
  293c8a:	6823      	ldr	r3, [r4, #0]
  293c8c:	6862      	ldr	r2, [r4, #4]
  293c8e:	1ad2      	subs	r2, r2, r3
  293c90:	1092      	asrs	r2, r2, #2
  293c92:	2a00      	cmp	r2, #0
  293c94:	d00d      	beq.n	293cb2 <_ZN9GS3DStuff16updateVisibilityEj+0x4e>
  293c96:	2400      	movs	r4, #0
  293c98:	00a2      	lsls	r2, r4, #2
  293c9a:	58d0      	ldr	r0, [r2, r3]
  293c9c:	1c39      	adds	r1, r7, #0
  293c9e:	f09b faaf 	bl	32f200 <_ZN9SpawnZone6UpdateEi>
  293ca2:	59aa      	ldr	r2, [r5, r6]
  293ca4:	3401      	adds	r4, #1
  293ca6:	6813      	ldr	r3, [r2, #0]
  293ca8:	6852      	ldr	r2, [r2, #4]
  293caa:	1ad2      	subs	r2, r2, r3
  293cac:	1092      	asrs	r2, r2, #2
  293cae:	4294      	cmp	r4, r2
  293cb0:	d3f2      	bcc.n	293c98 <_ZN9GS3DStuff16updateVisibilityEj+0x34>
  293cb2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  293cb4:	003dff18 	.word	0x003dff18
  293cb8:	000020b8 	.word	0x000020b8
