/* _ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE
 * CollisionMesh::setMesh(boost::intrusive_ptr<glitch::scene::IMesh>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58120
 * Address: 0x002a5b6d  Size: 0x2c0
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58120
 * Status: analysis listing
 */

002a5b6c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE>:
  2a5b6c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a5b6e:	465f      	mov	r7, fp
  2a5b70:	4656      	mov	r6, sl
  2a5b72:	464d      	mov	r5, r9
  2a5b74:	4644      	mov	r4, r8
  2a5b76:	b4f0      	push	{r4, r5, r6, r7}
  2a5b78:	b0a5      	sub	sp, #148
  2a5b7a:	910c      	str	r1, [sp, #48]
  2a5b7c:	1c04      	adds	r4, r0, #0
  2a5b7e:	6808      	ldr	r0, [r1, #0]
  2a5b80:	6803      	ldr	r3, [r0, #0]
  2a5b82:	691b      	ldr	r3, [r3, #16]
  2a5b84:	4798      	blx	r3
  2a5b86:	900e      	str	r0, [sp, #56]
  2a5b88:	2800      	cmp	r0, #0
  2a5b8a:	dc00      	bgt.n	2a5b8e <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x22>
  2a5b8c:	e122      	b.n	2a5dd4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x268>
  2a5b8e:	1c20      	adds	r0, r4, #0
  2a5b90:	1c21      	adds	r1, r4, #0
  2a5b92:	300c      	adds	r0, #12
  2a5b94:	3118      	adds	r1, #24
  2a5b96:	2200      	movs	r2, #0
  2a5b98:	900b      	str	r0, [sp, #44]
  2a5b9a:	910d      	str	r1, [sp, #52]
  2a5b9c:	9206      	str	r2, [sp, #24]
  2a5b9e:	466b      	mov	r3, sp
  2a5ba0:	4668      	mov	r0, sp
  2a5ba2:	4669      	mov	r1, sp
  2a5ba4:	466a      	mov	r2, sp
  2a5ba6:	3380      	adds	r3, #128
  2a5ba8:	3078      	adds	r0, #120
  2a5baa:	316c      	adds	r1, #108
  2a5bac:	3260      	adds	r2, #96
  2a5bae:	9309      	str	r3, [sp, #36]
  2a5bb0:	9007      	str	r0, [sp, #28]
  2a5bb2:	9105      	str	r1, [sp, #20]
  2a5bb4:	9204      	str	r2, [sp, #16]
  2a5bb6:	3b04      	subs	r3, #4
  2a5bb8:	3014      	adds	r0, #20
  2a5bba:	311c      	adds	r1, #28
  2a5bbc:	3224      	adds	r2, #36
  2a5bbe:	9308      	str	r3, [sp, #32]
  2a5bc0:	900f      	str	r0, [sp, #60]
  2a5bc2:	9110      	str	r1, [sp, #64]
  2a5bc4:	9211      	str	r2, [sp, #68]
  2a5bc6:	9b0c      	ldr	r3, [sp, #48]
  2a5bc8:	9809      	ldr	r0, [sp, #36]
  2a5bca:	9a06      	ldr	r2, [sp, #24]
  2a5bcc:	6819      	ldr	r1, [r3, #0]
  2a5bce:	680b      	ldr	r3, [r1, #0]
  2a5bd0:	695b      	ldr	r3, [r3, #20]
  2a5bd2:	4798      	blx	r3
  2a5bd4:	9809      	ldr	r0, [sp, #36]
  2a5bd6:	6800      	ldr	r0, [r0, #0]
  2a5bd8:	4683      	mov	fp, r0
  2a5bda:	2800      	cmp	r0, #0
  2a5bdc:	d008      	beq.n	2a5bf0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x84>
  2a5bde:	6843      	ldr	r3, [r0, #4]
  2a5be0:	3301      	adds	r3, #1
  2a5be2:	6043      	str	r3, [r0, #4]
  2a5be4:	9909      	ldr	r1, [sp, #36]
  2a5be6:	6808      	ldr	r0, [r1, #0]
  2a5be8:	2800      	cmp	r0, #0
  2a5bea:	d001      	beq.n	2a5bf0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x84>
  2a5bec:	f7dc fa7e 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a5bf0:	465a      	mov	r2, fp
  2a5bf2:	6893      	ldr	r3, [r2, #8]
  2a5bf4:	9807      	ldr	r0, [sp, #28]
  2a5bf6:	6955      	ldr	r5, [r2, #20]
  2a5bf8:	2200      	movs	r2, #0
  2a5bfa:	6003      	str	r3, [r0, #0]
  2a5bfc:	2b00      	cmp	r3, #0
  2a5bfe:	d004      	beq.n	2a5c0a <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x9e>
  2a5c00:	681a      	ldr	r2, [r3, #0]
  2a5c02:	3201      	adds	r2, #1
  2a5c04:	601a      	str	r2, [r3, #0]
  2a5c06:	9907      	ldr	r1, [sp, #28]
  2a5c08:	680a      	ldr	r2, [r1, #0]
  2a5c0a:	6892      	ldr	r2, [r2, #8]
  2a5c0c:	9807      	ldr	r0, [sp, #28]
  2a5c0e:	9203      	str	r2, [sp, #12]
  2a5c10:	f7e9 ffec 	bl	28fbec <_ZN5boost13intrusive_ptrIKN6glitch5video14CVertexStreamsEED1Ev>
  2a5c14:	465a      	mov	r2, fp
  2a5c16:	8c53      	ldrh	r3, [r2, #34]
  2a5c18:	2000      	movs	r0, #0
  2a5c1a:	9002      	str	r0, [sp, #8]
  2a5c1c:	2b06      	cmp	r3, #6
  2a5c1e:	d104      	bne.n	2a5c2a <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xbe>
  2a5c20:	1c28      	adds	r0, r5, #0
  2a5c22:	2103      	movs	r1, #3
  2a5c24:	f7d8 edea 	blx	27e7fc <_stack+0x1fe7fc>
  2a5c28:	9002      	str	r0, [sp, #8]
  2a5c2a:	9905      	ldr	r1, [sp, #20]
  2a5c2c:	2500      	movs	r5, #0
  2a5c2e:	1c20      	adds	r0, r4, #0
  2a5c30:	600d      	str	r5, [r1, #0]
  2a5c32:	604d      	str	r5, [r1, #4]
  2a5c34:	608d      	str	r5, [r1, #8]
  2a5c36:	9905      	ldr	r1, [sp, #20]
  2a5c38:	f7ff ff84 	bl	2a5b44 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE6resizeEjRKS3_.clone.3>
  2a5c3c:	9a04      	ldr	r2, [sp, #16]
  2a5c3e:	6015      	str	r5, [r2, #0]
  2a5c40:	6055      	str	r5, [r2, #4]
  2a5c42:	6095      	str	r5, [r2, #8]
  2a5c44:	980b      	ldr	r0, [sp, #44]
  2a5c46:	9904      	ldr	r1, [sp, #16]
  2a5c48:	f7ff ff7c 	bl	2a5b44 <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE6resizeEjRKS3_.clone.3>
  2a5c4c:	69e1      	ldr	r1, [r4, #28]
  2a5c4e:	69a3      	ldr	r3, [r4, #24]
  2a5c50:	4873      	ldr	r0, [pc, #460]	(2a5e20 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2b4>)
  2a5c52:	1aca      	subs	r2, r1, r3
  2a5c54:	1092      	asrs	r2, r2, #2
  2a5c56:	4342      	muls	r2, r0
  2a5c58:	2a00      	cmp	r2, #0
  2a5c5a:	d100      	bne.n	2a5c5e <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xf2>
  2a5c5c:	e0da      	b.n	2a5e14 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2a8>
  2a5c5e:	4299      	cmp	r1, r3
  2a5c60:	d000      	beq.n	2a5c64 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xf8>
  2a5c62:	61e3      	str	r3, [r4, #28]
  2a5c64:	4658      	mov	r0, fp
  2a5c66:	68c3      	ldr	r3, [r0, #12]
  2a5c68:	9908      	ldr	r1, [sp, #32]
  2a5c6a:	68da      	ldr	r2, [r3, #12]
  2a5c6c:	6903      	ldr	r3, [r0, #16]
  2a5c6e:	18d3      	adds	r3, r2, r3
  2a5c70:	930a      	str	r3, [sp, #40]
  2a5c72:	6882      	ldr	r2, [r0, #8]
  2a5c74:	2300      	movs	r3, #0
  2a5c76:	600a      	str	r2, [r1, #0]
  2a5c78:	2a00      	cmp	r2, #0
  2a5c7a:	d004      	beq.n	2a5c86 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x11a>
  2a5c7c:	6813      	ldr	r3, [r2, #0]
  2a5c7e:	3301      	adds	r3, #1
  2a5c80:	6013      	str	r3, [r2, #0]
  2a5c82:	9a08      	ldr	r2, [sp, #32]
  2a5c84:	6813      	ldr	r3, [r2, #0]
  2a5c86:	2014      	movs	r0, #20
  2a5c88:	18c0      	adds	r0, r0, r3
  2a5c8a:	695b      	ldr	r3, [r3, #20]
  2a5c8c:	4682      	mov	sl, r0
  2a5c8e:	68da      	ldr	r2, [r3, #12]
  2a5c90:	6843      	ldr	r3, [r0, #4]
  2a5c92:	9808      	ldr	r0, [sp, #32]
  2a5c94:	18d2      	adds	r2, r2, r3
  2a5c96:	4691      	mov	r9, r2
  2a5c98:	f7e9 ffa8 	bl	28fbec <_ZN5boost13intrusive_ptrIKN6glitch5video14CVertexStreamsEED1Ev>
  2a5c9c:	4b61      	ldr	r3, [pc, #388]	(2a5e24 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2b8>)
  2a5c9e:	9903      	ldr	r1, [sp, #12]
  2a5ca0:	6323      	str	r3, [r4, #48]
  2a5ca2:	6363      	str	r3, [r4, #52]
  2a5ca4:	63a3      	str	r3, [r4, #56]
  2a5ca6:	4b60      	ldr	r3, [pc, #384]	(2a5e28 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x2bc>)
  2a5ca8:	6263      	str	r3, [r4, #36]
  2a5caa:	62a3      	str	r3, [r4, #40]
  2a5cac:	62e3      	str	r3, [r4, #44]
  2a5cae:	2900      	cmp	r1, #0
  2a5cb0:	dd5f      	ble.n	2a5d72 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x206>
  2a5cb2:	4653      	mov	r3, sl
  2a5cb4:	89da      	ldrh	r2, [r3, #14]
  2a5cb6:	2500      	movs	r5, #0
  2a5cb8:	e001      	b.n	2a5cbe <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x152>
  2a5cba:	4650      	mov	r0, sl
  2a5cbc:	89c2      	ldrh	r2, [r0, #14]
  2a5cbe:	436a      	muls	r2, r5
  2a5cc0:	6861      	ldr	r1, [r4, #4]
  2a5cc2:	68a3      	ldr	r3, [r4, #8]
  2a5cc4:	444a      	add	r2, r9
  2a5cc6:	4299      	cmp	r1, r3
  2a5cc8:	d100      	bne.n	2a5ccc <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x160>
  2a5cca:	e09b      	b.n	2a5e04 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x298>
  2a5ccc:	6813      	ldr	r3, [r2, #0]
  2a5cce:	600b      	str	r3, [r1, #0]
  2a5cd0:	6853      	ldr	r3, [r2, #4]
  2a5cd2:	604b      	str	r3, [r1, #4]
  2a5cd4:	6893      	ldr	r3, [r2, #8]
  2a5cd6:	608b      	str	r3, [r1, #8]
  2a5cd8:	6863      	ldr	r3, [r4, #4]
  2a5cda:	330c      	adds	r3, #12
  2a5cdc:	6063      	str	r3, [r4, #4]
  2a5cde:	4651      	mov	r1, sl
  2a5ce0:	89ca      	ldrh	r2, [r1, #14]
  2a5ce2:	6963      	ldr	r3, [r4, #20]
  2a5ce4:	6921      	ldr	r1, [r4, #16]
  2a5ce6:	436a      	muls	r2, r5
  2a5ce8:	444a      	add	r2, r9
  2a5cea:	4299      	cmp	r1, r3
  2a5cec:	d100      	bne.n	2a5cf0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x184>
  2a5cee:	e081      	b.n	2a5df4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x288>
  2a5cf0:	6813      	ldr	r3, [r2, #0]
  2a5cf2:	600b      	str	r3, [r1, #0]
  2a5cf4:	6853      	ldr	r3, [r2, #4]
  2a5cf6:	604b      	str	r3, [r1, #4]
  2a5cf8:	6893      	ldr	r3, [r2, #8]
  2a5cfa:	608b      	str	r3, [r1, #8]
  2a5cfc:	6923      	ldr	r3, [r4, #16]
  2a5cfe:	330c      	adds	r3, #12
  2a5d00:	6123      	str	r3, [r4, #16]
  2a5d02:	4650      	mov	r0, sl
  2a5d04:	89c3      	ldrh	r3, [r0, #14]
  2a5d06:	6b21      	ldr	r1, [r4, #48]
  2a5d08:	436b      	muls	r3, r5
  2a5d0a:	444b      	add	r3, r9
  2a5d0c:	681e      	ldr	r6, [r3, #0]
  2a5d0e:	685f      	ldr	r7, [r3, #4]
  2a5d10:	689b      	ldr	r3, [r3, #8]
  2a5d12:	1c30      	adds	r0, r6, #0
  2a5d14:	4698      	mov	r8, r3
  2a5d16:	f7d8 ed90 	blx	27e838 <_stack+0x1fe838>
  2a5d1a:	2800      	cmp	r0, #0
  2a5d1c:	d000      	beq.n	2a5d20 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x1b4>
  2a5d1e:	6326      	str	r6, [r4, #48]
  2a5d20:	1c38      	adds	r0, r7, #0
  2a5d22:	6b61      	ldr	r1, [r4, #52]
  2a5d24:	f7d8 ed88 	blx	27e838 <_stack+0x1fe838>
  2a5d28:	2800      	cmp	r0, #0
  2a5d2a:	d000      	beq.n	2a5d2e <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x1c2>
  2a5d2c:	6367      	str	r7, [r4, #52]
  2a5d2e:	4640      	mov	r0, r8
  2a5d30:	6ba1      	ldr	r1, [r4, #56]
  2a5d32:	f7d8 ed82 	blx	27e838 <_stack+0x1fe838>
  2a5d36:	2800      	cmp	r0, #0
  2a5d38:	d001      	beq.n	2a5d3e <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x1d2>
  2a5d3a:	4641      	mov	r1, r8
  2a5d3c:	63a1      	str	r1, [r4, #56]
  2a5d3e:	1c30      	adds	r0, r6, #0
  2a5d40:	6a61      	ldr	r1, [r4, #36]
  2a5d42:	f7d8 ef4e 	blx	27ebe0 <_stack+0x1febe0>
  2a5d46:	2800      	cmp	r0, #0
  2a5d48:	d000      	beq.n	2a5d4c <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x1e0>
  2a5d4a:	6266      	str	r6, [r4, #36]
  2a5d4c:	1c38      	adds	r0, r7, #0
  2a5d4e:	6aa1      	ldr	r1, [r4, #40]
  2a5d50:	f7d8 ef46 	blx	27ebe0 <_stack+0x1febe0>
  2a5d54:	2800      	cmp	r0, #0
  2a5d56:	d000      	beq.n	2a5d5a <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x1ee>
  2a5d58:	62a7      	str	r7, [r4, #40]
  2a5d5a:	4640      	mov	r0, r8
  2a5d5c:	6ae1      	ldr	r1, [r4, #44]
  2a5d5e:	f7d8 ef40 	blx	27ebe0 <_stack+0x1febe0>
  2a5d62:	2800      	cmp	r0, #0
  2a5d64:	d001      	beq.n	2a5d6a <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x1fe>
  2a5d66:	4642      	mov	r2, r8
  2a5d68:	62e2      	str	r2, [r4, #44]
  2a5d6a:	9b03      	ldr	r3, [sp, #12]
  2a5d6c:	3501      	adds	r5, #1
  2a5d6e:	42ab      	cmp	r3, r5
  2a5d70:	dca3      	bgt.n	2a5cba <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x14e>
  2a5d72:	9902      	ldr	r1, [sp, #8]
  2a5d74:	2900      	cmp	r1, #0
  2a5d76:	dd23      	ble.n	2a5dc0 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x254>
  2a5d78:	9b0a      	ldr	r3, [sp, #40]
  2a5d7a:	2500      	movs	r5, #0
  2a5d7c:	aa14      	add	r2, sp, #80
  2a5d7e:	46aa      	mov	sl, r5
  2a5d80:	ae12      	add	r6, sp, #72
  2a5d82:	af13      	add	r7, sp, #76
  2a5d84:	4690      	mov	r8, r2
  2a5d86:	4699      	mov	r9, r3
  2a5d88:	4648      	mov	r0, r9
  2a5d8a:	1943      	adds	r3, r0, r5
  2a5d8c:	8859      	ldrh	r1, [r3, #2]
  2a5d8e:	5b42      	ldrh	r2, [r0, r5]
  2a5d90:	889b      	ldrh	r3, [r3, #4]
  2a5d92:	6071      	str	r1, [r6, #4]
  2a5d94:	6032      	str	r2, [r6, #0]
  2a5d96:	60b3      	str	r3, [r6, #8]
  2a5d98:	69e1      	ldr	r1, [r4, #28]
  2a5d9a:	6a23      	ldr	r3, [r4, #32]
  2a5d9c:	4299      	cmp	r1, r3
  2a5d9e:	d020      	beq.n	2a5de2 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x276>
  2a5da0:	1c0b      	adds	r3, r1, #0
  2a5da2:	c304      	stmia	r3!, {r2}
  2a5da4:	683a      	ldr	r2, [r7, #0]
  2a5da6:	604a      	str	r2, [r1, #4]
  2a5da8:	4641      	mov	r1, r8
  2a5daa:	680a      	ldr	r2, [r1, #0]
  2a5dac:	605a      	str	r2, [r3, #4]
  2a5dae:	69e3      	ldr	r3, [r4, #28]
  2a5db0:	330c      	adds	r3, #12
  2a5db2:	61e3      	str	r3, [r4, #28]
  2a5db4:	9802      	ldr	r0, [sp, #8]
  2a5db6:	2301      	movs	r3, #1
  2a5db8:	449a      	add	sl, r3
  2a5dba:	3506      	adds	r5, #6
  2a5dbc:	4550      	cmp	r0, sl
  2a5dbe:	dce3      	bgt.n	2a5d88 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x21c>
  2a5dc0:	4658      	mov	r0, fp
  2a5dc2:	f7dc f993 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a5dc6:	9906      	ldr	r1, [sp, #24]
  2a5dc8:	9a0e      	ldr	r2, [sp, #56]
  2a5dca:	3101      	adds	r1, #1
  2a5dcc:	9106      	str	r1, [sp, #24]
  2a5dce:	428a      	cmp	r2, r1
  2a5dd0:	dd00      	ble.n	2a5dd4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x268>
  2a5dd2:	e6f8      	b.n	2a5bc6 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x5a>
  2a5dd4:	b025      	add	sp, #148
  2a5dd6:	bc3c      	pop	{r2, r3, r4, r5}
  2a5dd8:	4690      	mov	r8, r2
  2a5dda:	4699      	mov	r9, r3
  2a5ddc:	46a2      	mov	sl, r4
  2a5dde:	46ab      	mov	fp, r5
  2a5de0:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a5de2:	2201      	movs	r2, #1
  2a5de4:	9200      	str	r2, [sp, #0]
  2a5de6:	9201      	str	r2, [sp, #4]
  2a5de8:	980d      	ldr	r0, [sp, #52]
  2a5dea:	1c32      	adds	r2, r6, #0
  2a5dec:	9b11      	ldr	r3, [sp, #68]
  2a5dee:	f7ff f835 	bl	2a4e5c <_ZNSt6vectorIN13CollisionMesh8TriangleE13GameAllocatorIS1_EE22_M_insert_overflow_auxEPS1_RKS1_RKSt12__false_typejb>
  2a5df2:	e7df      	b.n	2a5db4 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x248>
  2a5df4:	2301      	movs	r3, #1
  2a5df6:	9300      	str	r3, [sp, #0]
  2a5df8:	9301      	str	r3, [sp, #4]
  2a5dfa:	980b      	ldr	r0, [sp, #44]
  2a5dfc:	9b10      	ldr	r3, [sp, #64]
  2a5dfe:	f7fe ff75 	bl	2a4cec <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2a5e02:	e77e      	b.n	2a5d02 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x196>
  2a5e04:	2001      	movs	r0, #1
  2a5e06:	9000      	str	r0, [sp, #0]
  2a5e08:	9001      	str	r0, [sp, #4]
  2a5e0a:	9b0f      	ldr	r3, [sp, #60]
  2a5e0c:	1c20      	adds	r0, r4, #0
  2a5e0e:	f7fe ff6d 	bl	2a4cec <_ZNSt6vectorIN6glitch4core8vector3dIfEE13GameAllocatorIS3_EE22_M_insert_overflow_auxEPS3_RKS3_RKSt12__false_typejb>
  2a5e12:	e764      	b.n	2a5cde <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0x172>
  2a5e14:	980d      	ldr	r0, [sp, #52]
  2a5e16:	2200      	movs	r2, #0
  2a5e18:	ab15      	add	r3, sp, #84
  2a5e1a:	f7ff f8df 	bl	2a4fdc <_ZNSt6vectorIN13CollisionMesh8TriangleE13GameAllocatorIS1_EE14_M_fill_insertEPS1_jRKS1_>
  2a5e1e:	e721      	b.n	2a5c64 <_ZN13CollisionMesh7setMeshEN5boost13intrusive_ptrIN6glitch5scene5IMeshEEE+0xf8>
  2a5e20:	aaaaaaab 	.word	0xaaaaaaab
  2a5e24:	ff7fffff 	.word	0xff7fffff
  2a5e28:	7f7fffff 	.word	0x7f7fffff
