/* _ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_
 * CollisionMesh::intersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, unsigned int, float&, glitch::core::vector3d<float>&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53478
 * Address: 0x002a9a59  Size: 0x420
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53478
 * Status: analysis listing
 */

002a9a58 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_>:
  2a9a58:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a9a5a:	465f      	mov	r7, fp
  2a9a5c:	4656      	mov	r6, sl
  2a9a5e:	464d      	mov	r5, r9
  2a9a60:	4644      	mov	r4, r8
  2a9a62:	b4f0      	push	{r4, r5, r6, r7}
  2a9a64:	005d      	lsls	r5, r3, #1
  2a9a66:	18eb      	adds	r3, r5, r3
  2a9a68:	6985      	ldr	r5, [r0, #24]
  2a9a6a:	009b      	lsls	r3, r3, #2
  2a9a6c:	1c14      	adds	r4, r2, #0
  2a9a6e:	18ed      	adds	r5, r5, r3
  2a9a70:	68aa      	ldr	r2, [r5, #8]
  2a9a72:	4688      	mov	r8, r1
  2a9a74:	6869      	ldr	r1, [r5, #4]
  2a9a76:	4694      	mov	ip, r2
  2a9a78:	68c2      	ldr	r2, [r0, #12]
  2a9a7a:	6828      	ldr	r0, [r5, #0]
  2a9a7c:	b08d      	sub	sp, #52
  2a9a7e:	0045      	lsls	r5, r0, #1
  2a9a80:	1828      	adds	r0, r5, r0
  2a9a82:	0080      	lsls	r0, r0, #2
  2a9a84:	1810      	adds	r0, r2, r0
  2a9a86:	6806      	ldr	r6, [r0, #0]
  2a9a88:	6845      	ldr	r5, [r0, #4]
  2a9a8a:	6887      	ldr	r7, [r0, #8]
  2a9a8c:	0048      	lsls	r0, r1, #1
  2a9a8e:	1841      	adds	r1, r0, r1
  2a9a90:	0089      	lsls	r1, r1, #2
  2a9a92:	1851      	adds	r1, r2, r1
  2a9a94:	684b      	ldr	r3, [r1, #4]
  2a9a96:	6808      	ldr	r0, [r1, #0]
  2a9a98:	6889      	ldr	r1, [r1, #8]
  2a9a9a:	469a      	mov	sl, r3
  2a9a9c:	4663      	mov	r3, ip
  2a9a9e:	4689      	mov	r9, r1
  2a9aa0:	0059      	lsls	r1, r3, #1
  2a9aa2:	4461      	add	r1, ip
  2a9aa4:	008b      	lsls	r3, r1, #2
  2a9aa6:	18d3      	adds	r3, r2, r3
  2a9aa8:	681a      	ldr	r2, [r3, #0]
  2a9aaa:	1c31      	adds	r1, r6, #0
  2a9aac:	4693      	mov	fp, r2
  2a9aae:	685a      	ldr	r2, [r3, #4]
  2a9ab0:	9200      	str	r2, [sp, #0]
  2a9ab2:	689b      	ldr	r3, [r3, #8]
  2a9ab4:	9301      	str	r3, [sp, #4]
  2a9ab6:	f7d4 eef6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9aba:	1c29      	adds	r1, r5, #0
  2a9abc:	9007      	str	r0, [sp, #28]
  2a9abe:	4650      	mov	r0, sl
  2a9ac0:	f7d4 eef0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9ac4:	1c39      	adds	r1, r7, #0
  2a9ac6:	9008      	str	r0, [sp, #32]
  2a9ac8:	4648      	mov	r0, r9
  2a9aca:	f7d4 eeec 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9ace:	1c31      	adds	r1, r6, #0
  2a9ad0:	9009      	str	r0, [sp, #36]
  2a9ad2:	4658      	mov	r0, fp
  2a9ad4:	f7d4 eee6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9ad8:	1c29      	adds	r1, r5, #0
  2a9ada:	9004      	str	r0, [sp, #16]
  2a9adc:	9800      	ldr	r0, [sp, #0]
  2a9ade:	f7d4 eee2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9ae2:	1c39      	adds	r1, r7, #0
  2a9ae4:	9005      	str	r0, [sp, #20]
  2a9ae6:	9801      	ldr	r0, [sp, #4]
  2a9ae8:	f7d4 eedc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9aec:	6863      	ldr	r3, [r4, #4]
  2a9aee:	68a2      	ldr	r2, [r4, #8]
  2a9af0:	9001      	str	r0, [sp, #4]
  2a9af2:	4699      	mov	r9, r3
  2a9af4:	2380      	movs	r3, #128
  2a9af6:	061b      	lsls	r3, r3, #24
  2a9af8:	1c19      	adds	r1, r3, #0
  2a9afa:	4449      	add	r1, r9
  2a9afc:	4693      	mov	fp, r2
  2a9afe:	f7d5 eb46 	blx	27f18c <_stack+0x1ff18c>
  2a9b02:	4659      	mov	r1, fp
  2a9b04:	4682      	mov	sl, r0
  2a9b06:	9805      	ldr	r0, [sp, #20]
  2a9b08:	f7d5 eb40 	blx	27f18c <_stack+0x1ff18c>
  2a9b0c:	1c01      	adds	r1, r0, #0
  2a9b0e:	4650      	mov	r0, sl
  2a9b10:	f7d5 ea64 	blx	27efdc <_stack+0x1fefdc>
  2a9b14:	2380      	movs	r3, #128
  2a9b16:	061b      	lsls	r3, r3, #24
  2a9b18:	6822      	ldr	r2, [r4, #0]
  2a9b1a:	1c19      	adds	r1, r3, #0
  2a9b1c:	9002      	str	r0, [sp, #8]
  2a9b1e:	4459      	add	r1, fp
  2a9b20:	9804      	ldr	r0, [sp, #16]
  2a9b22:	4692      	mov	sl, r2
  2a9b24:	f7d5 eb32 	blx	27f18c <_stack+0x1ff18c>
  2a9b28:	4651      	mov	r1, sl
  2a9b2a:	9000      	str	r0, [sp, #0]
  2a9b2c:	9801      	ldr	r0, [sp, #4]
  2a9b2e:	f7d5 eb2e 	blx	27f18c <_stack+0x1ff18c>
  2a9b32:	1c01      	adds	r1, r0, #0
  2a9b34:	9800      	ldr	r0, [sp, #0]
  2a9b36:	f7d5 ea52 	blx	27efdc <_stack+0x1fefdc>
  2a9b3a:	2280      	movs	r2, #128
  2a9b3c:	0612      	lsls	r2, r2, #24
  2a9b3e:	1c11      	adds	r1, r2, #0
  2a9b40:	9003      	str	r0, [sp, #12]
  2a9b42:	4451      	add	r1, sl
  2a9b44:	9805      	ldr	r0, [sp, #20]
  2a9b46:	f7d5 eb22 	blx	27f18c <_stack+0x1ff18c>
  2a9b4a:	4649      	mov	r1, r9
  2a9b4c:	9000      	str	r0, [sp, #0]
  2a9b4e:	9804      	ldr	r0, [sp, #16]
  2a9b50:	f7d5 eb1c 	blx	27f18c <_stack+0x1ff18c>
  2a9b54:	1c01      	adds	r1, r0, #0
  2a9b56:	9800      	ldr	r0, [sp, #0]
  2a9b58:	f7d5 ea40 	blx	27efdc <_stack+0x1fefdc>
  2a9b5c:	9902      	ldr	r1, [sp, #8]
  2a9b5e:	9006      	str	r0, [sp, #24]
  2a9b60:	9807      	ldr	r0, [sp, #28]
  2a9b62:	f7d5 eb14 	blx	27f18c <_stack+0x1ff18c>
  2a9b66:	9903      	ldr	r1, [sp, #12]
  2a9b68:	9000      	str	r0, [sp, #0]
  2a9b6a:	9808      	ldr	r0, [sp, #32]
  2a9b6c:	f7d5 eb0e 	blx	27f18c <_stack+0x1ff18c>
  2a9b70:	1c01      	adds	r1, r0, #0
  2a9b72:	9800      	ldr	r0, [sp, #0]
  2a9b74:	f7d5 ea32 	blx	27efdc <_stack+0x1fefdc>
  2a9b78:	9906      	ldr	r1, [sp, #24]
  2a9b7a:	9000      	str	r0, [sp, #0]
  2a9b7c:	9809      	ldr	r0, [sp, #36]
  2a9b7e:	f7d5 eb06 	blx	27f18c <_stack+0x1ff18c>
  2a9b82:	1c01      	adds	r1, r0, #0
  2a9b84:	9800      	ldr	r0, [sp, #0]
  2a9b86:	f7d5 ea2a 	blx	27efdc <_stack+0x1fefdc>
  2a9b8a:	49b9      	ldr	r1, [pc, #740]	(2a9e70 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x418>)
  2a9b8c:	9000      	str	r0, [sp, #0]
  2a9b8e:	f7d4 ee54 	blx	27e838 <_stack+0x1fe838>
  2a9b92:	2800      	cmp	r0, #0
  2a9b94:	d03c      	beq.n	2a9c10 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1b8>
  2a9b96:	4643      	mov	r3, r8
  2a9b98:	6818      	ldr	r0, [r3, #0]
  2a9b9a:	1c31      	adds	r1, r6, #0
  2a9b9c:	f7d4 ee82 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9ba0:	4642      	mov	r2, r8
  2a9ba2:	900a      	str	r0, [sp, #40]
  2a9ba4:	6850      	ldr	r0, [r2, #4]
  2a9ba6:	1c29      	adds	r1, r5, #0
  2a9ba8:	f7d4 ee7c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9bac:	4643      	mov	r3, r8
  2a9bae:	900b      	str	r0, [sp, #44]
  2a9bb0:	6898      	ldr	r0, [r3, #8]
  2a9bb2:	1c39      	adds	r1, r7, #0
  2a9bb4:	f7d4 ee76 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9bb8:	9902      	ldr	r1, [sp, #8]
  2a9bba:	1c06      	adds	r6, r0, #0
  2a9bbc:	980a      	ldr	r0, [sp, #40]
  2a9bbe:	f7d5 eae6 	blx	27f18c <_stack+0x1ff18c>
  2a9bc2:	9903      	ldr	r1, [sp, #12]
  2a9bc4:	1c05      	adds	r5, r0, #0
  2a9bc6:	980b      	ldr	r0, [sp, #44]
  2a9bc8:	f7d5 eae0 	blx	27f18c <_stack+0x1ff18c>
  2a9bcc:	1c01      	adds	r1, r0, #0
  2a9bce:	1c28      	adds	r0, r5, #0
  2a9bd0:	f7d5 ea04 	blx	27efdc <_stack+0x1fefdc>
  2a9bd4:	9906      	ldr	r1, [sp, #24]
  2a9bd6:	1c05      	adds	r5, r0, #0
  2a9bd8:	1c30      	adds	r0, r6, #0
  2a9bda:	f7d5 ead8 	blx	27f18c <_stack+0x1ff18c>
  2a9bde:	1c01      	adds	r1, r0, #0
  2a9be0:	1c28      	adds	r0, r5, #0
  2a9be2:	f7d5 e9fc 	blx	27efdc <_stack+0x1fefdc>
  2a9be6:	2100      	movs	r1, #0
  2a9be8:	1c05      	adds	r5, r0, #0
  2a9bea:	f7d4 effa 	blx	27ebe0 <_stack+0x1febe0>
  2a9bee:	2800      	cmp	r0, #0
  2a9bf0:	d106      	bne.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9bf2:	9800      	ldr	r0, [sp, #0]
  2a9bf4:	1c29      	adds	r1, r5, #0
  2a9bf6:	f7d4 eff4 	blx	27ebe0 <_stack+0x1febe0>
  2a9bfa:	2800      	cmp	r0, #0
  2a9bfc:	d100      	bne.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9bfe:	e0dc      	b.n	2a9dba <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x362>
  2a9c00:	2000      	movs	r0, #0
  2a9c02:	b00d      	add	sp, #52
  2a9c04:	bc3c      	pop	{r2, r3, r4, r5}
  2a9c06:	4690      	mov	r8, r2
  2a9c08:	4699      	mov	r9, r3
  2a9c0a:	46a2      	mov	sl, r4
  2a9c0c:	46ab      	mov	fp, r5
  2a9c0e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a9c10:	9800      	ldr	r0, [sp, #0]
  2a9c12:	4998      	ldr	r1, [pc, #608]	(2a9e74 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x41c>)
  2a9c14:	f7d4 efe4 	blx	27ebe0 <_stack+0x1febe0>
  2a9c18:	2800      	cmp	r0, #0
  2a9c1a:	d0f1      	beq.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9c1c:	4643      	mov	r3, r8
  2a9c1e:	6818      	ldr	r0, [r3, #0]
  2a9c20:	1c31      	adds	r1, r6, #0
  2a9c22:	f7d4 ee40 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9c26:	4642      	mov	r2, r8
  2a9c28:	900a      	str	r0, [sp, #40]
  2a9c2a:	6850      	ldr	r0, [r2, #4]
  2a9c2c:	1c29      	adds	r1, r5, #0
  2a9c2e:	f7d4 ee3a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9c32:	4643      	mov	r3, r8
  2a9c34:	900b      	str	r0, [sp, #44]
  2a9c36:	6898      	ldr	r0, [r3, #8]
  2a9c38:	1c39      	adds	r1, r7, #0
  2a9c3a:	f7d4 ee34 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9c3e:	9902      	ldr	r1, [sp, #8]
  2a9c40:	1c06      	adds	r6, r0, #0
  2a9c42:	980a      	ldr	r0, [sp, #40]
  2a9c44:	f7d5 eaa2 	blx	27f18c <_stack+0x1ff18c>
  2a9c48:	9903      	ldr	r1, [sp, #12]
  2a9c4a:	1c05      	adds	r5, r0, #0
  2a9c4c:	980b      	ldr	r0, [sp, #44]
  2a9c4e:	f7d5 ea9e 	blx	27f18c <_stack+0x1ff18c>
  2a9c52:	1c01      	adds	r1, r0, #0
  2a9c54:	1c28      	adds	r0, r5, #0
  2a9c56:	f7d5 e9c2 	blx	27efdc <_stack+0x1fefdc>
  2a9c5a:	9906      	ldr	r1, [sp, #24]
  2a9c5c:	1c05      	adds	r5, r0, #0
  2a9c5e:	1c30      	adds	r0, r6, #0
  2a9c60:	f7d5 ea94 	blx	27f18c <_stack+0x1ff18c>
  2a9c64:	1c01      	adds	r1, r0, #0
  2a9c66:	1c28      	adds	r0, r5, #0
  2a9c68:	f7d5 e9b8 	blx	27efdc <_stack+0x1fefdc>
  2a9c6c:	2100      	movs	r1, #0
  2a9c6e:	1c05      	adds	r5, r0, #0
  2a9c70:	f7d4 ede2 	blx	27e838 <_stack+0x1fe838>
  2a9c74:	2800      	cmp	r0, #0
  2a9c76:	d1c3      	bne.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9c78:	9800      	ldr	r0, [sp, #0]
  2a9c7a:	1c29      	adds	r1, r5, #0
  2a9c7c:	f7d4 eddc 	blx	27e838 <_stack+0x1fe838>
  2a9c80:	2800      	cmp	r0, #0
  2a9c82:	d1bd      	bne.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9c84:	9a0b      	ldr	r2, [sp, #44]
  2a9c86:	2380      	movs	r3, #128
  2a9c88:	061b      	lsls	r3, r3, #24
  2a9c8a:	18d1      	adds	r1, r2, r3
  2a9c8c:	9809      	ldr	r0, [sp, #36]
  2a9c8e:	f7d5 ea7e 	blx	27f18c <_stack+0x1ff18c>
  2a9c92:	1c31      	adds	r1, r6, #0
  2a9c94:	1c07      	adds	r7, r0, #0
  2a9c96:	9808      	ldr	r0, [sp, #32]
  2a9c98:	f7d5 ea78 	blx	27f18c <_stack+0x1ff18c>
  2a9c9c:	1c01      	adds	r1, r0, #0
  2a9c9e:	1c38      	adds	r0, r7, #0
  2a9ca0:	f7d5 e99c 	blx	27efdc <_stack+0x1fefdc>
  2a9ca4:	2280      	movs	r2, #128
  2a9ca6:	0612      	lsls	r2, r2, #24
  2a9ca8:	18b1      	adds	r1, r6, r2
  2a9caa:	9002      	str	r0, [sp, #8]
  2a9cac:	9807      	ldr	r0, [sp, #28]
  2a9cae:	f7d5 ea6e 	blx	27f18c <_stack+0x1ff18c>
  2a9cb2:	990a      	ldr	r1, [sp, #40]
  2a9cb4:	1c06      	adds	r6, r0, #0
  2a9cb6:	9809      	ldr	r0, [sp, #36]
  2a9cb8:	f7d5 ea68 	blx	27f18c <_stack+0x1ff18c>
  2a9cbc:	1c01      	adds	r1, r0, #0
  2a9cbe:	1c30      	adds	r0, r6, #0
  2a9cc0:	f7d5 e98c 	blx	27efdc <_stack+0x1fefdc>
  2a9cc4:	9b0a      	ldr	r3, [sp, #40]
  2a9cc6:	2280      	movs	r2, #128
  2a9cc8:	0612      	lsls	r2, r2, #24
  2a9cca:	1899      	adds	r1, r3, r2
  2a9ccc:	9003      	str	r0, [sp, #12]
  2a9cce:	9808      	ldr	r0, [sp, #32]
  2a9cd0:	f7d5 ea5c 	blx	27f18c <_stack+0x1ff18c>
  2a9cd4:	990b      	ldr	r1, [sp, #44]
  2a9cd6:	1c06      	adds	r6, r0, #0
  2a9cd8:	9807      	ldr	r0, [sp, #28]
  2a9cda:	f7d5 ea58 	blx	27f18c <_stack+0x1ff18c>
  2a9cde:	1c01      	adds	r1, r0, #0
  2a9ce0:	1c30      	adds	r0, r6, #0
  2a9ce2:	f7d5 e97c 	blx	27efdc <_stack+0x1fefdc>
  2a9ce6:	9902      	ldr	r1, [sp, #8]
  2a9ce8:	1c06      	adds	r6, r0, #0
  2a9cea:	4650      	mov	r0, sl
  2a9cec:	f7d5 ea4e 	blx	27f18c <_stack+0x1ff18c>
  2a9cf0:	9903      	ldr	r1, [sp, #12]
  2a9cf2:	1c07      	adds	r7, r0, #0
  2a9cf4:	4648      	mov	r0, r9
  2a9cf6:	f7d5 ea4a 	blx	27f18c <_stack+0x1ff18c>
  2a9cfa:	1c01      	adds	r1, r0, #0
  2a9cfc:	1c38      	adds	r0, r7, #0
  2a9cfe:	f7d5 e96e 	blx	27efdc <_stack+0x1fefdc>
  2a9d02:	1c31      	adds	r1, r6, #0
  2a9d04:	1c07      	adds	r7, r0, #0
  2a9d06:	4658      	mov	r0, fp
  2a9d08:	f7d5 ea40 	blx	27f18c <_stack+0x1ff18c>
  2a9d0c:	1c01      	adds	r1, r0, #0
  2a9d0e:	1c38      	adds	r0, r7, #0
  2a9d10:	f7d5 e964 	blx	27efdc <_stack+0x1fefdc>
  2a9d14:	2100      	movs	r1, #0
  2a9d16:	1c07      	adds	r7, r0, #0
  2a9d18:	f7d4 ed8e 	blx	27e838 <_stack+0x1fe838>
  2a9d1c:	2800      	cmp	r0, #0
  2a9d1e:	d000      	beq.n	2a9d22 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x2ca>
  2a9d20:	e76e      	b.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9d22:	1c39      	adds	r1, r7, #0
  2a9d24:	1c28      	adds	r0, r5, #0
  2a9d26:	f7d5 e95a 	blx	27efdc <_stack+0x1fefdc>
  2a9d2a:	9900      	ldr	r1, [sp, #0]
  2a9d2c:	f7d4 ef58 	blx	27ebe0 <_stack+0x1febe0>
  2a9d30:	2800      	cmp	r0, #0
  2a9d32:	d000      	beq.n	2a9d36 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x2de>
  2a9d34:	e764      	b.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9d36:	20fe      	movs	r0, #254
  2a9d38:	9900      	ldr	r1, [sp, #0]
  2a9d3a:	0580      	lsls	r0, r0, #22
  2a9d3c:	f7d5 e9ba 	blx	27f0b4 <_stack+0x1ff0b4>
  2a9d40:	9904      	ldr	r1, [sp, #16]
  2a9d42:	1c07      	adds	r7, r0, #0
  2a9d44:	9802      	ldr	r0, [sp, #8]
  2a9d46:	f7d5 ea22 	blx	27f18c <_stack+0x1ff18c>
  2a9d4a:	9905      	ldr	r1, [sp, #20]
  2a9d4c:	1c05      	adds	r5, r0, #0
  2a9d4e:	9803      	ldr	r0, [sp, #12]
  2a9d50:	f7d5 ea1c 	blx	27f18c <_stack+0x1ff18c>
  2a9d54:	1c01      	adds	r1, r0, #0
  2a9d56:	1c28      	adds	r0, r5, #0
  2a9d58:	f7d5 e940 	blx	27efdc <_stack+0x1fefdc>
  2a9d5c:	9901      	ldr	r1, [sp, #4]
  2a9d5e:	1c05      	adds	r5, r0, #0
  2a9d60:	1c30      	adds	r0, r6, #0
  2a9d62:	f7d5 ea14 	blx	27f18c <_stack+0x1ff18c>
  2a9d66:	1c01      	adds	r1, r0, #0
  2a9d68:	1c28      	adds	r0, r5, #0
  2a9d6a:	f7d5 e938 	blx	27efdc <_stack+0x1fefdc>
  2a9d6e:	1c01      	adds	r1, r0, #0
  2a9d70:	1c38      	adds	r0, r7, #0
  2a9d72:	f7d5 ea0c 	blx	27f18c <_stack+0x1ff18c>
  2a9d76:	9b16      	ldr	r3, [sp, #88]
  2a9d78:	1c05      	adds	r5, r0, #0
  2a9d7a:	6018      	str	r0, [r3, #0]
  2a9d7c:	6861      	ldr	r1, [r4, #4]
  2a9d7e:	f7d5 ea06 	blx	27f18c <_stack+0x1ff18c>
  2a9d82:	4643      	mov	r3, r8
  2a9d84:	6859      	ldr	r1, [r3, #4]
  2a9d86:	f7d5 e92a 	blx	27efdc <_stack+0x1fefdc>
  2a9d8a:	68a1      	ldr	r1, [r4, #8]
  2a9d8c:	1c06      	adds	r6, r0, #0
  2a9d8e:	1c28      	adds	r0, r5, #0
  2a9d90:	f7d5 e9fc 	blx	27f18c <_stack+0x1ff18c>
  2a9d94:	4642      	mov	r2, r8
  2a9d96:	6891      	ldr	r1, [r2, #8]
  2a9d98:	f7d5 e920 	blx	27efdc <_stack+0x1fefdc>
  2a9d9c:	6821      	ldr	r1, [r4, #0]
  2a9d9e:	1c07      	adds	r7, r0, #0
  2a9da0:	1c28      	adds	r0, r5, #0
  2a9da2:	f7d5 e9f4 	blx	27f18c <_stack+0x1ff18c>
  2a9da6:	4643      	mov	r3, r8
  2a9da8:	6819      	ldr	r1, [r3, #0]
  2a9daa:	f7d5 e918 	blx	27efdc <_stack+0x1fefdc>
  2a9dae:	9a17      	ldr	r2, [sp, #92]
  2a9db0:	6010      	str	r0, [r2, #0]
  2a9db2:	6056      	str	r6, [r2, #4]
  2a9db4:	6097      	str	r7, [r2, #8]
  2a9db6:	2001      	movs	r0, #1
  2a9db8:	e723      	b.n	2a9c02 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1aa>
  2a9dba:	9a0b      	ldr	r2, [sp, #44]
  2a9dbc:	2380      	movs	r3, #128
  2a9dbe:	061b      	lsls	r3, r3, #24
  2a9dc0:	18d1      	adds	r1, r2, r3
  2a9dc2:	9809      	ldr	r0, [sp, #36]
  2a9dc4:	f7d5 e9e2 	blx	27f18c <_stack+0x1ff18c>
  2a9dc8:	1c31      	adds	r1, r6, #0
  2a9dca:	1c07      	adds	r7, r0, #0
  2a9dcc:	9808      	ldr	r0, [sp, #32]
  2a9dce:	f7d5 e9de 	blx	27f18c <_stack+0x1ff18c>
  2a9dd2:	1c01      	adds	r1, r0, #0
  2a9dd4:	1c38      	adds	r0, r7, #0
  2a9dd6:	f7d5 e902 	blx	27efdc <_stack+0x1fefdc>
  2a9dda:	2280      	movs	r2, #128
  2a9ddc:	0612      	lsls	r2, r2, #24
  2a9dde:	18b1      	adds	r1, r6, r2
  2a9de0:	9002      	str	r0, [sp, #8]
  2a9de2:	9807      	ldr	r0, [sp, #28]
  2a9de4:	f7d5 e9d2 	blx	27f18c <_stack+0x1ff18c>
  2a9de8:	990a      	ldr	r1, [sp, #40]
  2a9dea:	1c06      	adds	r6, r0, #0
  2a9dec:	9809      	ldr	r0, [sp, #36]
  2a9dee:	f7d5 e9ce 	blx	27f18c <_stack+0x1ff18c>
  2a9df2:	1c01      	adds	r1, r0, #0
  2a9df4:	1c30      	adds	r0, r6, #0
  2a9df6:	f7d5 e8f2 	blx	27efdc <_stack+0x1fefdc>
  2a9dfa:	9b0a      	ldr	r3, [sp, #40]
  2a9dfc:	2280      	movs	r2, #128
  2a9dfe:	0612      	lsls	r2, r2, #24
  2a9e00:	1899      	adds	r1, r3, r2
  2a9e02:	9003      	str	r0, [sp, #12]
  2a9e04:	9808      	ldr	r0, [sp, #32]
  2a9e06:	f7d5 e9c2 	blx	27f18c <_stack+0x1ff18c>
  2a9e0a:	990b      	ldr	r1, [sp, #44]
  2a9e0c:	1c06      	adds	r6, r0, #0
  2a9e0e:	9807      	ldr	r0, [sp, #28]
  2a9e10:	f7d5 e9bc 	blx	27f18c <_stack+0x1ff18c>
  2a9e14:	1c01      	adds	r1, r0, #0
  2a9e16:	1c30      	adds	r0, r6, #0
  2a9e18:	f7d5 e8e0 	blx	27efdc <_stack+0x1fefdc>
  2a9e1c:	9902      	ldr	r1, [sp, #8]
  2a9e1e:	1c06      	adds	r6, r0, #0
  2a9e20:	4650      	mov	r0, sl
  2a9e22:	f7d5 e9b4 	blx	27f18c <_stack+0x1ff18c>
  2a9e26:	9903      	ldr	r1, [sp, #12]
  2a9e28:	1c07      	adds	r7, r0, #0
  2a9e2a:	4648      	mov	r0, r9
  2a9e2c:	f7d5 e9ae 	blx	27f18c <_stack+0x1ff18c>
  2a9e30:	1c01      	adds	r1, r0, #0
  2a9e32:	1c38      	adds	r0, r7, #0
  2a9e34:	f7d5 e8d2 	blx	27efdc <_stack+0x1fefdc>
  2a9e38:	1c31      	adds	r1, r6, #0
  2a9e3a:	1c07      	adds	r7, r0, #0
  2a9e3c:	4658      	mov	r0, fp
  2a9e3e:	f7d5 e9a6 	blx	27f18c <_stack+0x1ff18c>
  2a9e42:	1c01      	adds	r1, r0, #0
  2a9e44:	1c38      	adds	r0, r7, #0
  2a9e46:	f7d5 e8ca 	blx	27efdc <_stack+0x1fefdc>
  2a9e4a:	2100      	movs	r1, #0
  2a9e4c:	1c07      	adds	r7, r0, #0
  2a9e4e:	f7d4 eec8 	blx	27ebe0 <_stack+0x1febe0>
  2a9e52:	2800      	cmp	r0, #0
  2a9e54:	d000      	beq.n	2a9e58 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x400>
  2a9e56:	e6d3      	b.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9e58:	1c39      	adds	r1, r7, #0
  2a9e5a:	1c28      	adds	r0, r5, #0
  2a9e5c:	f7d5 e8be 	blx	27efdc <_stack+0x1fefdc>
  2a9e60:	9900      	ldr	r1, [sp, #0]
  2a9e62:	f7d4 ecea 	blx	27e838 <_stack+0x1fe838>
  2a9e66:	2800      	cmp	r0, #0
  2a9e68:	d100      	bne.n	2a9e6c <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x414>
  2a9e6a:	e764      	b.n	2a9d36 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x2de>
  2a9e6c:	e6c8      	b.n	2a9c00 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_+0x1a8>
  2a9e6e:	46c0      	nop			(mov r8, r8)
  2a9e70:	358637bd 	.word	0x358637bd
  2a9e74:	b58637bd 	.word	0xb58637bd
