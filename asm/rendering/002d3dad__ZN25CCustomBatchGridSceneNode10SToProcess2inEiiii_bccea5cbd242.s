/* _ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii
 * CCustomBatchGridSceneNode::SToProcess::in(int, int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65820
 * Address: 0x002d3dad  Size: 0x98
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65820
 * Status: analysis listing
 */

002d3dac <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii>:
  2d3dac:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d3dae:	4647      	mov	r7, r8
  2d3db0:	b480      	push	{r7}
  2d3db2:	b088      	sub	sp, #32
  2d3db4:	1c06      	adds	r6, r0, #0
  2d3db6:	1c0d      	adds	r5, r1, #0
  2d3db8:	1e14      	subs	r4, r2, #0
  2d3dba:	db04      	blt.n	2d3dc6 <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x1a>
  2d3dbc:	2900      	cmp	r1, #0
  2d3dbe:	db02      	blt.n	2d3dc6 <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x1a>
  2d3dc0:	9a0e      	ldr	r2, [sp, #56]
  2d3dc2:	4294      	cmp	r4, r2
  2d3dc4:	db03      	blt.n	2d3dce <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x22>
  2d3dc6:	b008      	add	sp, #32
  2d3dc8:	bc04      	pop	{r2}
  2d3dca:	4690      	mov	r8, r2
  2d3dcc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d3dce:	4299      	cmp	r1, r3
  2d3dd0:	daf9      	bge.n	2d3dc6 <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x1a>
  2d3dd2:	4363      	muls	r3, r4
  2d3dd4:	af05      	add	r7, sp, #20
  2d3dd6:	185b      	adds	r3, r3, r1
  2d3dd8:	1c1a      	adds	r2, r3, #0
  2d3dda:	6841      	ldr	r1, [r0, #4]
  2d3ddc:	1c38      	adds	r0, r7, #0
  2d3dde:	4698      	mov	r8, r3
  2d3de0:	f7fb fef8 	bl	2cfbd4 <_ZNSt6vectorIbSaIbEEixEj>
  2d3de4:	9b05      	ldr	r3, [sp, #20]
  2d3de6:	681a      	ldr	r2, [r3, #0]
  2d3de8:	687b      	ldr	r3, [r7, #4]
  2d3dea:	421a      	tst	r2, r3
  2d3dec:	d1eb      	bne.n	2d3dc6 <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x1a>
  2d3dee:	6873      	ldr	r3, [r6, #4]
  2d3df0:	685a      	ldr	r2, [r3, #4]
  2d3df2:	6818      	ldr	r0, [r3, #0]
  2d3df4:	4442      	add	r2, r8
  2d3df6:	17d1      	asrs	r1, r2, #31
  2d3df8:	0ec9      	lsrs	r1, r1, #27
  2d3dfa:	188a      	adds	r2, r1, r2
  2d3dfc:	1153      	asrs	r3, r2, #5
  2d3dfe:	009b      	lsls	r3, r3, #2
  2d3e00:	18c3      	adds	r3, r0, r3
  2d3e02:	201f      	movs	r0, #31
  2d3e04:	4002      	ands	r2, r0
  2d3e06:	1a52      	subs	r2, r2, r1
  2d3e08:	d501      	bpl.n	2d3e0e <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x62>
  2d3e0a:	3220      	adds	r2, #32
  2d3e0c:	3b04      	subs	r3, #4
  2d3e0e:	2701      	movs	r7, #1
  2d3e10:	1c39      	adds	r1, r7, #0
  2d3e12:	4091      	lsls	r1, r2
  2d3e14:	1c0a      	adds	r2, r1, #0
  2d3e16:	6819      	ldr	r1, [r3, #0]
  2d3e18:	430a      	orrs	r2, r1
  2d3e1a:	601a      	str	r2, [r3, #0]
  2d3e1c:	68b0      	ldr	r0, [r6, #8]
  2d3e1e:	aa03      	add	r2, sp, #12
  2d3e20:	9503      	str	r5, [sp, #12]
  2d3e22:	6054      	str	r4, [r2, #4]
  2d3e24:	6841      	ldr	r1, [r0, #4]
  2d3e26:	6883      	ldr	r3, [r0, #8]
  2d3e28:	4299      	cmp	r1, r3
  2d3e2a:	d005      	beq.n	2d3e38 <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x8c>
  2d3e2c:	600d      	str	r5, [r1, #0]
  2d3e2e:	604c      	str	r4, [r1, #4]
  2d3e30:	6843      	ldr	r3, [r0, #4]
  2d3e32:	3308      	adds	r3, #8
  2d3e34:	6043      	str	r3, [r0, #4]
  2d3e36:	e7c6      	b.n	2d3dc6 <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x1a>
  2d3e38:	ab07      	add	r3, sp, #28
  2d3e3a:	9700      	str	r7, [sp, #0]
  2d3e3c:	9701      	str	r7, [sp, #4]
  2d3e3e:	f7ff fee3 	bl	2d3c08 <_ZNSt6vectorIN6glitch4core8vector2dIiEESaIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2d3e42:	e7c0      	b.n	2d3dc6 <_ZN25CCustomBatchGridSceneNode10SToProcess2inEiiii+0x1a>
