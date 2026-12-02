/* _ZN13CollisionMeshD1Ev
 * CollisionMesh::~CollisionMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59222
 * Address: 0x002a8bc1  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59222
 * Status: analysis listing
 */

002a8bc0 <_ZN13CollisionMeshD1Ev>:
  2a8bc0:	b510      	push	{r4, lr}
  2a8bc2:	1c04      	adds	r4, r0, #0
  2a8bc4:	69c3      	ldr	r3, [r0, #28]
  2a8bc6:	6980      	ldr	r0, [r0, #24]
  2a8bc8:	4283      	cmp	r3, r0
  2a8bca:	d00c      	beq.n	2a8be6 <_ZN13CollisionMeshD1Ev+0x26>
  2a8bcc:	1c19      	adds	r1, r3, #0
  2a8bce:	4a1f      	ldr	r2, [pc, #124]	(2a8c4c <_ZN13CollisionMeshD1Ev+0x8c>)
  2a8bd0:	390c      	subs	r1, #12
  2a8bd2:	1a09      	subs	r1, r1, r0
  2a8bd4:	0889      	lsrs	r1, r1, #2
  2a8bd6:	4351      	muls	r1, r2
  2a8bd8:	4a1d      	ldr	r2, [pc, #116]	(2a8c50 <_ZN13CollisionMeshD1Ev+0x90>)
  2a8bda:	4011      	ands	r1, r2
  2a8bdc:	220c      	movs	r2, #12
  2a8bde:	4252      	negs	r2, r2
  2a8be0:	434a      	muls	r2, r1
  2a8be2:	3a0c      	subs	r2, #12
  2a8be4:	189b      	adds	r3, r3, r2
  2a8be6:	2b00      	cmp	r3, #0
  2a8be8:	d002      	beq.n	2a8bf0 <_ZN13CollisionMeshD1Ev+0x30>
  2a8bea:	2100      	movs	r1, #0
  2a8bec:	f7d8 fbe4 	bl	2813b8 <_Z10CustomFreePvi>
  2a8bf0:	6923      	ldr	r3, [r4, #16]
  2a8bf2:	68e0      	ldr	r0, [r4, #12]
  2a8bf4:	4283      	cmp	r3, r0
  2a8bf6:	d00c      	beq.n	2a8c12 <_ZN13CollisionMeshD1Ev+0x52>
  2a8bf8:	1c19      	adds	r1, r3, #0
  2a8bfa:	4a14      	ldr	r2, [pc, #80]	(2a8c4c <_ZN13CollisionMeshD1Ev+0x8c>)
  2a8bfc:	390c      	subs	r1, #12
  2a8bfe:	1a09      	subs	r1, r1, r0
  2a8c00:	0889      	lsrs	r1, r1, #2
  2a8c02:	4351      	muls	r1, r2
  2a8c04:	4a12      	ldr	r2, [pc, #72]	(2a8c50 <_ZN13CollisionMeshD1Ev+0x90>)
  2a8c06:	4011      	ands	r1, r2
  2a8c08:	220c      	movs	r2, #12
  2a8c0a:	4252      	negs	r2, r2
  2a8c0c:	434a      	muls	r2, r1
  2a8c0e:	3a0c      	subs	r2, #12
  2a8c10:	189b      	adds	r3, r3, r2
  2a8c12:	2b00      	cmp	r3, #0
  2a8c14:	d002      	beq.n	2a8c1c <_ZN13CollisionMeshD1Ev+0x5c>
  2a8c16:	2100      	movs	r1, #0
  2a8c18:	f7d8 fbce 	bl	2813b8 <_Z10CustomFreePvi>
  2a8c1c:	6863      	ldr	r3, [r4, #4]
  2a8c1e:	6820      	ldr	r0, [r4, #0]
  2a8c20:	4283      	cmp	r3, r0
  2a8c22:	d00c      	beq.n	2a8c3e <_ZN13CollisionMeshD1Ev+0x7e>
  2a8c24:	1c19      	adds	r1, r3, #0
  2a8c26:	4a09      	ldr	r2, [pc, #36]	(2a8c4c <_ZN13CollisionMeshD1Ev+0x8c>)
  2a8c28:	390c      	subs	r1, #12
  2a8c2a:	1a09      	subs	r1, r1, r0
  2a8c2c:	0889      	lsrs	r1, r1, #2
  2a8c2e:	4351      	muls	r1, r2
  2a8c30:	4a07      	ldr	r2, [pc, #28]	(2a8c50 <_ZN13CollisionMeshD1Ev+0x90>)
  2a8c32:	4011      	ands	r1, r2
  2a8c34:	220c      	movs	r2, #12
  2a8c36:	4252      	negs	r2, r2
  2a8c38:	434a      	muls	r2, r1
  2a8c3a:	3a0c      	subs	r2, #12
  2a8c3c:	189b      	adds	r3, r3, r2
  2a8c3e:	2b00      	cmp	r3, #0
  2a8c40:	d002      	beq.n	2a8c48 <_ZN13CollisionMeshD1Ev+0x88>
  2a8c42:	2100      	movs	r1, #0
  2a8c44:	f7d8 fbb8 	bl	2813b8 <_Z10CustomFreePvi>
  2a8c48:	1c20      	adds	r0, r4, #0
  2a8c4a:	bd10      	pop	{r4, pc}
  2a8c4c:	2aaaaaab 	.word	0x2aaaaaab
  2a8c50:	3fffffff 	.word	0x3fffffff
