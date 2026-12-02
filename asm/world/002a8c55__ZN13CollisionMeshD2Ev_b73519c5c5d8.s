/* _ZN13CollisionMeshD2Ev
 * CollisionMesh::~CollisionMesh()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51767
 * Address: 0x002a8c55  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51767
 * Status: analysis listing
 */

002a8c54 <_ZN13CollisionMeshD2Ev>:
  2a8c54:	b510      	push	{r4, lr}
  2a8c56:	1c04      	adds	r4, r0, #0
  2a8c58:	69c3      	ldr	r3, [r0, #28]
  2a8c5a:	6980      	ldr	r0, [r0, #24]
  2a8c5c:	4283      	cmp	r3, r0
  2a8c5e:	d00c      	beq.n	2a8c7a <_ZN13CollisionMeshD2Ev+0x26>
  2a8c60:	1c19      	adds	r1, r3, #0
  2a8c62:	4a1f      	ldr	r2, [pc, #124]	(2a8ce0 <_ZN13CollisionMeshD2Ev+0x8c>)
  2a8c64:	390c      	subs	r1, #12
  2a8c66:	1a09      	subs	r1, r1, r0
  2a8c68:	0889      	lsrs	r1, r1, #2
  2a8c6a:	4351      	muls	r1, r2
  2a8c6c:	4a1d      	ldr	r2, [pc, #116]	(2a8ce4 <_ZN13CollisionMeshD2Ev+0x90>)
  2a8c6e:	4011      	ands	r1, r2
  2a8c70:	220c      	movs	r2, #12
  2a8c72:	4252      	negs	r2, r2
  2a8c74:	434a      	muls	r2, r1
  2a8c76:	3a0c      	subs	r2, #12
  2a8c78:	189b      	adds	r3, r3, r2
  2a8c7a:	2b00      	cmp	r3, #0
  2a8c7c:	d002      	beq.n	2a8c84 <_ZN13CollisionMeshD2Ev+0x30>
  2a8c7e:	2100      	movs	r1, #0
  2a8c80:	f7d8 fb9a 	bl	2813b8 <_Z10CustomFreePvi>
  2a8c84:	6923      	ldr	r3, [r4, #16]
  2a8c86:	68e0      	ldr	r0, [r4, #12]
  2a8c88:	4283      	cmp	r3, r0
  2a8c8a:	d00c      	beq.n	2a8ca6 <_ZN13CollisionMeshD2Ev+0x52>
  2a8c8c:	1c19      	adds	r1, r3, #0
  2a8c8e:	4a14      	ldr	r2, [pc, #80]	(2a8ce0 <_ZN13CollisionMeshD2Ev+0x8c>)
  2a8c90:	390c      	subs	r1, #12
  2a8c92:	1a09      	subs	r1, r1, r0
  2a8c94:	0889      	lsrs	r1, r1, #2
  2a8c96:	4351      	muls	r1, r2
  2a8c98:	4a12      	ldr	r2, [pc, #72]	(2a8ce4 <_ZN13CollisionMeshD2Ev+0x90>)
  2a8c9a:	4011      	ands	r1, r2
  2a8c9c:	220c      	movs	r2, #12
  2a8c9e:	4252      	negs	r2, r2
  2a8ca0:	434a      	muls	r2, r1
  2a8ca2:	3a0c      	subs	r2, #12
  2a8ca4:	189b      	adds	r3, r3, r2
  2a8ca6:	2b00      	cmp	r3, #0
  2a8ca8:	d002      	beq.n	2a8cb0 <_ZN13CollisionMeshD2Ev+0x5c>
  2a8caa:	2100      	movs	r1, #0
  2a8cac:	f7d8 fb84 	bl	2813b8 <_Z10CustomFreePvi>
  2a8cb0:	6863      	ldr	r3, [r4, #4]
  2a8cb2:	6820      	ldr	r0, [r4, #0]
  2a8cb4:	4283      	cmp	r3, r0
  2a8cb6:	d00c      	beq.n	2a8cd2 <_ZN13CollisionMeshD2Ev+0x7e>
  2a8cb8:	1c19      	adds	r1, r3, #0
  2a8cba:	4a09      	ldr	r2, [pc, #36]	(2a8ce0 <_ZN13CollisionMeshD2Ev+0x8c>)
  2a8cbc:	390c      	subs	r1, #12
  2a8cbe:	1a09      	subs	r1, r1, r0
  2a8cc0:	0889      	lsrs	r1, r1, #2
  2a8cc2:	4351      	muls	r1, r2
  2a8cc4:	4a07      	ldr	r2, [pc, #28]	(2a8ce4 <_ZN13CollisionMeshD2Ev+0x90>)
  2a8cc6:	4011      	ands	r1, r2
  2a8cc8:	220c      	movs	r2, #12
  2a8cca:	4252      	negs	r2, r2
  2a8ccc:	434a      	muls	r2, r1
  2a8cce:	3a0c      	subs	r2, #12
  2a8cd0:	189b      	adds	r3, r3, r2
  2a8cd2:	2b00      	cmp	r3, #0
  2a8cd4:	d002      	beq.n	2a8cdc <_ZN13CollisionMeshD2Ev+0x88>
  2a8cd6:	2100      	movs	r1, #0
  2a8cd8:	f7d8 fb6e 	bl	2813b8 <_Z10CustomFreePvi>
  2a8cdc:	1c20      	adds	r0, r4, #0
  2a8cde:	bd10      	pop	{r4, pc}
  2a8ce0:	2aaaaaab 	.word	0x2aaaaaab
  2a8ce4:	3fffffff 	.word	0x3fffffff
