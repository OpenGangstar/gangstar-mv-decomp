/* _ZN7Vehicle14getBoundingBoxEv
 * Vehicle::getBoundingBox()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64411
 * Address: 0x00335dcd  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64411
 * Status: analysis listing
 */

00335dcc <_ZN7Vehicle14getBoundingBoxEv>:
  335dcc:	b510      	push	{r4, lr}
  335dce:	23d1      	movs	r3, #209
  335dd0:	009b      	lsls	r3, r3, #2
  335dd2:	58c3      	ldr	r3, [r0, r3]
  335dd4:	2b00      	cmp	r3, #0
  335dd6:	d005      	beq.n	335de4 <_ZN7Vehicle14getBoundingBoxEv+0x18>
  335dd8:	23d2      	movs	r3, #210
  335dda:	009b      	lsls	r3, r3, #2
  335ddc:	18c0      	adds	r0, r0, r3
  335dde:	f76d fe2f 	bl	2a3a40 <_ZNK13CollisionMesh7getAABBEv>
  335de2:	bd10      	pop	{r4, pc}
  335de4:	23b0      	movs	r3, #176
  335de6:	005b      	lsls	r3, r3, #1
  335de8:	58c2      	ldr	r2, [r0, r3]
  335dea:	2a00      	cmp	r2, #0
  335dec:	d004      	beq.n	335df8 <_ZN7Vehicle14getBoundingBoxEv+0x2c>
  335dee:	6813      	ldr	r3, [r2, #0]
  335df0:	1c10      	adds	r0, r2, #0
  335df2:	6b5b      	ldr	r3, [r3, #52]
  335df4:	4798      	blx	r3
  335df6:	e7f4      	b.n	335de2 <_ZN7Vehicle14getBoundingBoxEv+0x16>
  335df8:	239e      	movs	r3, #158
  335dfa:	009b      	lsls	r3, r3, #2
  335dfc:	58c0      	ldr	r0, [r0, r3]
  335dfe:	6803      	ldr	r3, [r0, #0]
  335e00:	6b5b      	ldr	r3, [r3, #52]
  335e02:	4798      	blx	r3
  335e04:	e7ed      	b.n	335de2 <_ZN7Vehicle14getBoundingBoxEv+0x16>
