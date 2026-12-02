/* _ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii
 * CCustomBatchGridSceneNode::SToDelete::in(int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66019
 * Address: 0x002d3d29  Size: 0x82
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66019
 * Status: analysis listing
 */

002d3d28 <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii>:
  2d3d28:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d3d2a:	4647      	mov	r7, r8
  2d3d2c:	b480      	push	{r7}
  2d3d2e:	b08a      	sub	sp, #40
  2d3d30:	1c06      	adds	r6, r0, #0
  2d3d32:	1c0d      	adds	r5, r1, #0
  2d3d34:	1e14      	subs	r4, r2, #0
  2d3d36:	db04      	blt.n	2d3d42 <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii+0x1a>
  2d3d38:	2900      	cmp	r1, #0
  2d3d3a:	db02      	blt.n	2d3d42 <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii+0x1a>
  2d3d3c:	9a10      	ldr	r2, [sp, #64]
  2d3d3e:	4294      	cmp	r4, r2
  2d3d40:	db03      	blt.n	2d3d4a <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii+0x22>
  2d3d42:	b00a      	add	sp, #40
  2d3d44:	bc04      	pop	{r2}
  2d3d46:	4690      	mov	r8, r2
  2d3d48:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d3d4a:	4299      	cmp	r1, r3
  2d3d4c:	daf9      	bge.n	2d3d42 <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii+0x1a>
  2d3d4e:	4363      	muls	r3, r4
  2d3d50:	af07      	add	r7, sp, #28
  2d3d52:	185b      	adds	r3, r3, r1
  2d3d54:	1c1a      	adds	r2, r3, #0
  2d3d56:	6841      	ldr	r1, [r0, #4]
  2d3d58:	1c38      	adds	r0, r7, #0
  2d3d5a:	4698      	mov	r8, r3
  2d3d5c:	f7fb ff3a 	bl	2cfbd4 <_ZNSt6vectorIbSaIbEEixEj>
  2d3d60:	9b07      	ldr	r3, [sp, #28]
  2d3d62:	681a      	ldr	r2, [r3, #0]
  2d3d64:	687b      	ldr	r3, [r7, #4]
  2d3d66:	421a      	tst	r2, r3
  2d3d68:	d0eb      	beq.n	2d3d42 <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii+0x1a>
  2d3d6a:	af05      	add	r7, sp, #20
  2d3d6c:	6871      	ldr	r1, [r6, #4]
  2d3d6e:	1c38      	adds	r0, r7, #0
  2d3d70:	4642      	mov	r2, r8
  2d3d72:	f7fb ff2f 	bl	2cfbd4 <_ZNSt6vectorIbSaIbEEixEj>
  2d3d76:	9b05      	ldr	r3, [sp, #20]
  2d3d78:	6879      	ldr	r1, [r7, #4]
  2d3d7a:	681a      	ldr	r2, [r3, #0]
  2d3d7c:	438a      	bics	r2, r1
  2d3d7e:	601a      	str	r2, [r3, #0]
  2d3d80:	68b0      	ldr	r0, [r6, #8]
  2d3d82:	aa03      	add	r2, sp, #12
  2d3d84:	9503      	str	r5, [sp, #12]
  2d3d86:	6054      	str	r4, [r2, #4]
  2d3d88:	6841      	ldr	r1, [r0, #4]
  2d3d8a:	6883      	ldr	r3, [r0, #8]
  2d3d8c:	4299      	cmp	r1, r3
  2d3d8e:	d005      	beq.n	2d3d9c <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii+0x74>
  2d3d90:	600d      	str	r5, [r1, #0]
  2d3d92:	604c      	str	r4, [r1, #4]
  2d3d94:	6843      	ldr	r3, [r0, #4]
  2d3d96:	3308      	adds	r3, #8
  2d3d98:	6043      	str	r3, [r0, #4]
  2d3d9a:	e7d2      	b.n	2d3d42 <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii+0x1a>
  2d3d9c:	2301      	movs	r3, #1
  2d3d9e:	9300      	str	r3, [sp, #0]
  2d3da0:	9301      	str	r3, [sp, #4]
  2d3da2:	ab09      	add	r3, sp, #36
  2d3da4:	f7ff ff30 	bl	2d3c08 <_ZNSt6vectorIN6glitch4core8vector2dIiEESaIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2d3da8:	e7cb      	b.n	2d3d42 <_ZN25CCustomBatchGridSceneNode9SToDelete2inEiiii+0x1a>
