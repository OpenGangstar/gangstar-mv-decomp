/* _ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE
 * CollisionMesh::intersectLine(glitch::core::line3d<float> const&, float&, glitch::core::vector3d<float>&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51955
 * Address: 0x002a9e79  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:CollisionMesh; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51955
 * Status: analysis listing
 */

002a9e78 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE>:
  2a9e78:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a9e7a:	465f      	mov	r7, fp
  2a9e7c:	4656      	mov	r6, sl
  2a9e7e:	464d      	mov	r5, r9
  2a9e80:	4644      	mov	r4, r8
  2a9e82:	b4f0      	push	{r4, r5, r6, r7}
  2a9e84:	b091      	sub	sp, #68
  2a9e86:	9304      	str	r3, [sp, #16]
  2a9e88:	4b37      	ldr	r3, [pc, #220]	(2a9f68 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0xf0>)
  2a9e8a:	9203      	str	r2, [sp, #12]
  2a9e8c:	1c05      	adds	r5, r0, #0
  2a9e8e:	930f      	str	r3, [sp, #60]
  2a9e90:	23fe      	movs	r3, #254
  2a9e92:	059b      	lsls	r3, r3, #22
  2a9e94:	6013      	str	r3, [r2, #0]
  2a9e96:	3024      	adds	r0, #36
  2a9e98:	aa0e      	add	r2, sp, #56
  2a9e9a:	ab0d      	add	r3, sp, #52
  2a9e9c:	1c0f      	adds	r7, r1, #0
  2a9e9e:	f7fa fbb9 	bl	2a4614 <_ZNK6glitch4core8aabbox3dIfE21intersectsWithSegmentERKNS0_6line3dIfEERfS7_>
  2a9ea2:	2800      	cmp	r0, #0
  2a9ea4:	d05c      	beq.n	2a9f60 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0xe8>
  2a9ea6:	6879      	ldr	r1, [r7, #4]
  2a9ea8:	6938      	ldr	r0, [r7, #16]
  2a9eaa:	f7d4 ecfc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9eae:	68b9      	ldr	r1, [r7, #8]
  2a9eb0:	1c04      	adds	r4, r0, #0
  2a9eb2:	6978      	ldr	r0, [r7, #20]
  2a9eb4:	f7d4 ecf6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9eb8:	aa0a      	add	r2, sp, #40
  2a9eba:	1c06      	adds	r6, r0, #0
  2a9ebc:	6839      	ldr	r1, [r7, #0]
  2a9ebe:	68f8      	ldr	r0, [r7, #12]
  2a9ec0:	4692      	mov	sl, r2
  2a9ec2:	f7d4 ecf0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a9ec6:	4653      	mov	r3, sl
  2a9ec8:	609e      	str	r6, [r3, #8]
  2a9eca:	605c      	str	r4, [r3, #4]
  2a9ecc:	ae07      	add	r6, sp, #28
  2a9ece:	2300      	movs	r3, #0
  2a9ed0:	6073      	str	r3, [r6, #4]
  2a9ed2:	60b3      	str	r3, [r6, #8]
  2a9ed4:	9307      	str	r3, [sp, #28]
  2a9ed6:	69ea      	ldr	r2, [r5, #28]
  2a9ed8:	69ab      	ldr	r3, [r5, #24]
  2a9eda:	900a      	str	r0, [sp, #40]
  2a9edc:	1ad2      	subs	r2, r2, r3
  2a9ede:	4b23      	ldr	r3, [pc, #140]	(2a9f6c <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0xf4>)
  2a9ee0:	1092      	asrs	r2, r2, #2
  2a9ee2:	435a      	muls	r2, r3
  2a9ee4:	2a00      	cmp	r2, #0
  2a9ee6:	d03b      	beq.n	2a9f60 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0xe8>
  2a9ee8:	2400      	movs	r4, #0
  2a9eea:	aa0f      	add	r2, sp, #60
  2a9eec:	9405      	str	r4, [sp, #20]
  2a9eee:	4691      	mov	r9, r2
  2a9ef0:	469b      	mov	fp, r3
  2a9ef2:	46b8      	mov	r8, r7
  2a9ef4:	464b      	mov	r3, r9
  2a9ef6:	9300      	str	r3, [sp, #0]
  2a9ef8:	1c28      	adds	r0, r5, #0
  2a9efa:	4641      	mov	r1, r8
  2a9efc:	4652      	mov	r2, sl
  2a9efe:	1c23      	adds	r3, r4, #0
  2a9f00:	9601      	str	r6, [sp, #4]
  2a9f02:	f7ff fda9 	bl	2a9a58 <_ZNK13CollisionMesh20intersectRayTriangleERKN6glitch4core8vector3dIfEES5_jRfRS3_>
  2a9f06:	2800      	cmp	r0, #0
  2a9f08:	d018      	beq.n	2a9f3c <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0xc4>
  2a9f0a:	9f0f      	ldr	r7, [sp, #60]
  2a9f0c:	2100      	movs	r1, #0
  2a9f0e:	1c38      	adds	r0, r7, #0
  2a9f10:	f7d4 ec92 	blx	27e838 <_stack+0x1fe838>
  2a9f14:	2800      	cmp	r0, #0
  2a9f16:	d011      	beq.n	2a9f3c <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0xc4>
  2a9f18:	9a03      	ldr	r2, [sp, #12]
  2a9f1a:	1c38      	adds	r0, r7, #0
  2a9f1c:	6811      	ldr	r1, [r2, #0]
  2a9f1e:	f7d4 ee60 	blx	27ebe0 <_stack+0x1febe0>
  2a9f22:	2800      	cmp	r0, #0
  2a9f24:	d00a      	beq.n	2a9f3c <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0xc4>
  2a9f26:	9b03      	ldr	r3, [sp, #12]
  2a9f28:	601f      	str	r7, [r3, #0]
  2a9f2a:	9a04      	ldr	r2, [sp, #16]
  2a9f2c:	6833      	ldr	r3, [r6, #0]
  2a9f2e:	6013      	str	r3, [r2, #0]
  2a9f30:	6873      	ldr	r3, [r6, #4]
  2a9f32:	6053      	str	r3, [r2, #4]
  2a9f34:	68b3      	ldr	r3, [r6, #8]
  2a9f36:	6093      	str	r3, [r2, #8]
  2a9f38:	2301      	movs	r3, #1
  2a9f3a:	9305      	str	r3, [sp, #20]
  2a9f3c:	69ea      	ldr	r2, [r5, #28]
  2a9f3e:	69ab      	ldr	r3, [r5, #24]
  2a9f40:	3401      	adds	r4, #1
  2a9f42:	1ad3      	subs	r3, r2, r3
  2a9f44:	109b      	asrs	r3, r3, #2
  2a9f46:	1c1a      	adds	r2, r3, #0
  2a9f48:	465b      	mov	r3, fp
  2a9f4a:	4353      	muls	r3, r2
  2a9f4c:	429c      	cmp	r4, r3
  2a9f4e:	d3d1      	bcc.n	2a9ef4 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0x7c>
  2a9f50:	9805      	ldr	r0, [sp, #20]
  2a9f52:	b011      	add	sp, #68
  2a9f54:	bc3c      	pop	{r2, r3, r4, r5}
  2a9f56:	4690      	mov	r8, r2
  2a9f58:	4699      	mov	r9, r3
  2a9f5a:	46a2      	mov	sl, r4
  2a9f5c:	46ab      	mov	fp, r5
  2a9f5e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a9f60:	2300      	movs	r3, #0
  2a9f62:	9305      	str	r3, [sp, #20]
  2a9f64:	e7f4      	b.n	2a9f50 <_ZNK13CollisionMesh13intersectLineERKN6glitch4core6line3dIfEERfRNS1_8vector3dIfEE+0xd8>
  2a9f66:	46c0      	nop			(mov r8, r8)
  2a9f68:	7f7fffff 	.word	0x7f7fffff
  2a9f6c:	aaaaaaab 	.word	0xaaaaaaab
