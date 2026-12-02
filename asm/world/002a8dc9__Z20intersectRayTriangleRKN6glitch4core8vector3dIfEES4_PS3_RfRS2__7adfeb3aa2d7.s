/* _Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_
 * intersectRayTriangle(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const*, float&, glitch::core::vector3d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71328
 * Address: 0x002a8dc9  Size: 0x3fc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:intersectRayTriangle; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71328
 * Status: analysis listing
 */

002a8dc8 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_>:
  2a8dc8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a8dca:	465f      	mov	r7, fp
  2a8dcc:	4656      	mov	r6, sl
  2a8dce:	464d      	mov	r5, r9
  2a8dd0:	4644      	mov	r4, r8
  2a8dd2:	b4f0      	push	{r4, r5, r6, r7}
  2a8dd4:	b08f      	sub	sp, #60
  2a8dd6:	930d      	str	r3, [sp, #52]
  2a8dd8:	1c13      	adds	r3, r2, #0
  2a8dda:	330c      	adds	r3, #12
  2a8ddc:	1c0c      	adds	r4, r1, #0
  2a8dde:	6859      	ldr	r1, [r3, #4]
  2a8de0:	689b      	ldr	r3, [r3, #8]
  2a8de2:	6816      	ldr	r6, [r2, #0]
  2a8de4:	6855      	ldr	r5, [r2, #4]
  2a8de6:	6897      	ldr	r7, [r2, #8]
  2a8de8:	4699      	mov	r9, r3
  2a8dea:	4680      	mov	r8, r0
  2a8dec:	1c13      	adds	r3, r2, #0
  2a8dee:	68d0      	ldr	r0, [r2, #12]
  2a8df0:	6992      	ldr	r2, [r2, #24]
  2a8df2:	3318      	adds	r3, #24
  2a8df4:	468a      	mov	sl, r1
  2a8df6:	4693      	mov	fp, r2
  2a8df8:	685a      	ldr	r2, [r3, #4]
  2a8dfa:	1c31      	adds	r1, r6, #0
  2a8dfc:	9201      	str	r2, [sp, #4]
  2a8dfe:	689b      	ldr	r3, [r3, #8]
  2a8e00:	9302      	str	r3, [sp, #8]
  2a8e02:	f7d5 ed50 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8e06:	1c29      	adds	r1, r5, #0
  2a8e08:	9008      	str	r0, [sp, #32]
  2a8e0a:	4650      	mov	r0, sl
  2a8e0c:	f7d5 ed4a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8e10:	1c39      	adds	r1, r7, #0
  2a8e12:	9009      	str	r0, [sp, #36]
  2a8e14:	4648      	mov	r0, r9
  2a8e16:	f7d5 ed46 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8e1a:	1c31      	adds	r1, r6, #0
  2a8e1c:	900a      	str	r0, [sp, #40]
  2a8e1e:	4658      	mov	r0, fp
  2a8e20:	f7d5 ed40 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8e24:	1c29      	adds	r1, r5, #0
  2a8e26:	9005      	str	r0, [sp, #20]
  2a8e28:	9801      	ldr	r0, [sp, #4]
  2a8e2a:	f7d5 ed3c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8e2e:	1c39      	adds	r1, r7, #0
  2a8e30:	9006      	str	r0, [sp, #24]
  2a8e32:	9802      	ldr	r0, [sp, #8]
  2a8e34:	f7d5 ed36 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8e38:	6863      	ldr	r3, [r4, #4]
  2a8e3a:	68a1      	ldr	r1, [r4, #8]
  2a8e3c:	2280      	movs	r2, #128
  2a8e3e:	0612      	lsls	r2, r2, #24
  2a8e40:	4699      	mov	r9, r3
  2a8e42:	468b      	mov	fp, r1
  2a8e44:	1c11      	adds	r1, r2, #0
  2a8e46:	4449      	add	r1, r9
  2a8e48:	9002      	str	r0, [sp, #8]
  2a8e4a:	f7d6 e9a0 	blx	27f18c <_stack+0x1ff18c>
  2a8e4e:	4659      	mov	r1, fp
  2a8e50:	4682      	mov	sl, r0
  2a8e52:	9806      	ldr	r0, [sp, #24]
  2a8e54:	f7d6 e99a 	blx	27f18c <_stack+0x1ff18c>
  2a8e58:	1c01      	adds	r1, r0, #0
  2a8e5a:	4650      	mov	r0, sl
  2a8e5c:	f7d6 e8be 	blx	27efdc <_stack+0x1fefdc>
  2a8e60:	2280      	movs	r2, #128
  2a8e62:	0612      	lsls	r2, r2, #24
  2a8e64:	6823      	ldr	r3, [r4, #0]
  2a8e66:	1c11      	adds	r1, r2, #0
  2a8e68:	9003      	str	r0, [sp, #12]
  2a8e6a:	4459      	add	r1, fp
  2a8e6c:	9805      	ldr	r0, [sp, #20]
  2a8e6e:	469a      	mov	sl, r3
  2a8e70:	f7d6 e98c 	blx	27f18c <_stack+0x1ff18c>
  2a8e74:	4651      	mov	r1, sl
  2a8e76:	9001      	str	r0, [sp, #4]
  2a8e78:	9802      	ldr	r0, [sp, #8]
  2a8e7a:	f7d6 e988 	blx	27f18c <_stack+0x1ff18c>
  2a8e7e:	1c01      	adds	r1, r0, #0
  2a8e80:	9801      	ldr	r0, [sp, #4]
  2a8e82:	f7d6 e8ac 	blx	27efdc <_stack+0x1fefdc>
  2a8e86:	2380      	movs	r3, #128
  2a8e88:	061b      	lsls	r3, r3, #24
  2a8e8a:	1c19      	adds	r1, r3, #0
  2a8e8c:	9004      	str	r0, [sp, #16]
  2a8e8e:	4451      	add	r1, sl
  2a8e90:	9806      	ldr	r0, [sp, #24]
  2a8e92:	f7d6 e97c 	blx	27f18c <_stack+0x1ff18c>
  2a8e96:	4649      	mov	r1, r9
  2a8e98:	9001      	str	r0, [sp, #4]
  2a8e9a:	9805      	ldr	r0, [sp, #20]
  2a8e9c:	f7d6 e976 	blx	27f18c <_stack+0x1ff18c>
  2a8ea0:	1c01      	adds	r1, r0, #0
  2a8ea2:	9801      	ldr	r0, [sp, #4]
  2a8ea4:	f7d6 e89a 	blx	27efdc <_stack+0x1fefdc>
  2a8ea8:	9007      	str	r0, [sp, #28]
  2a8eaa:	9903      	ldr	r1, [sp, #12]
  2a8eac:	9808      	ldr	r0, [sp, #32]
  2a8eae:	f7d6 e96e 	blx	27f18c <_stack+0x1ff18c>
  2a8eb2:	9904      	ldr	r1, [sp, #16]
  2a8eb4:	9001      	str	r0, [sp, #4]
  2a8eb6:	9809      	ldr	r0, [sp, #36]
  2a8eb8:	f7d6 e968 	blx	27f18c <_stack+0x1ff18c>
  2a8ebc:	1c01      	adds	r1, r0, #0
  2a8ebe:	9801      	ldr	r0, [sp, #4]
  2a8ec0:	f7d6 e88c 	blx	27efdc <_stack+0x1fefdc>
  2a8ec4:	9907      	ldr	r1, [sp, #28]
  2a8ec6:	9001      	str	r0, [sp, #4]
  2a8ec8:	980a      	ldr	r0, [sp, #40]
  2a8eca:	f7d6 e960 	blx	27f18c <_stack+0x1ff18c>
  2a8ece:	1c01      	adds	r1, r0, #0
  2a8ed0:	9801      	ldr	r0, [sp, #4]
  2a8ed2:	f7d6 e884 	blx	27efdc <_stack+0x1fefdc>
  2a8ed6:	49b9      	ldr	r1, [pc, #740]	(2a91bc <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x3f4>)
  2a8ed8:	9001      	str	r0, [sp, #4]
  2a8eda:	f7d5 ecae 	blx	27e838 <_stack+0x1fe838>
  2a8ede:	2800      	cmp	r0, #0
  2a8ee0:	d03c      	beq.n	2a8f5c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x194>
  2a8ee2:	4641      	mov	r1, r8
  2a8ee4:	6808      	ldr	r0, [r1, #0]
  2a8ee6:	1c31      	adds	r1, r6, #0
  2a8ee8:	f7d5 ecdc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8eec:	4642      	mov	r2, r8
  2a8eee:	900b      	str	r0, [sp, #44]
  2a8ef0:	6850      	ldr	r0, [r2, #4]
  2a8ef2:	1c29      	adds	r1, r5, #0
  2a8ef4:	f7d5 ecd6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8ef8:	4643      	mov	r3, r8
  2a8efa:	900c      	str	r0, [sp, #48]
  2a8efc:	6898      	ldr	r0, [r3, #8]
  2a8efe:	1c39      	adds	r1, r7, #0
  2a8f00:	f7d5 ecd0 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8f04:	9903      	ldr	r1, [sp, #12]
  2a8f06:	1c06      	adds	r6, r0, #0
  2a8f08:	980b      	ldr	r0, [sp, #44]
  2a8f0a:	f7d6 e940 	blx	27f18c <_stack+0x1ff18c>
  2a8f0e:	9904      	ldr	r1, [sp, #16]
  2a8f10:	1c05      	adds	r5, r0, #0
  2a8f12:	980c      	ldr	r0, [sp, #48]
  2a8f14:	f7d6 e93a 	blx	27f18c <_stack+0x1ff18c>
  2a8f18:	1c01      	adds	r1, r0, #0
  2a8f1a:	1c28      	adds	r0, r5, #0
  2a8f1c:	f7d6 e85e 	blx	27efdc <_stack+0x1fefdc>
  2a8f20:	9907      	ldr	r1, [sp, #28]
  2a8f22:	1c05      	adds	r5, r0, #0
  2a8f24:	1c30      	adds	r0, r6, #0
  2a8f26:	f7d6 e932 	blx	27f18c <_stack+0x1ff18c>
  2a8f2a:	1c01      	adds	r1, r0, #0
  2a8f2c:	1c28      	adds	r0, r5, #0
  2a8f2e:	f7d6 e856 	blx	27efdc <_stack+0x1fefdc>
  2a8f32:	2100      	movs	r1, #0
  2a8f34:	1c05      	adds	r5, r0, #0
  2a8f36:	f7d5 ee54 	blx	27ebe0 <_stack+0x1febe0>
  2a8f3a:	2800      	cmp	r0, #0
  2a8f3c:	d106      	bne.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a8f3e:	9801      	ldr	r0, [sp, #4]
  2a8f40:	1c29      	adds	r1, r5, #0
  2a8f42:	f7d5 ee4e 	blx	27ebe0 <_stack+0x1febe0>
  2a8f46:	2800      	cmp	r0, #0
  2a8f48:	d100      	bne.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a8f4a:	e0dc      	b.n	2a9106 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x33e>
  2a8f4c:	2000      	movs	r0, #0
  2a8f4e:	b00f      	add	sp, #60
  2a8f50:	bc3c      	pop	{r2, r3, r4, r5}
  2a8f52:	4690      	mov	r8, r2
  2a8f54:	4699      	mov	r9, r3
  2a8f56:	46a2      	mov	sl, r4
  2a8f58:	46ab      	mov	fp, r5
  2a8f5a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a8f5c:	9801      	ldr	r0, [sp, #4]
  2a8f5e:	4998      	ldr	r1, [pc, #608]	(2a91c0 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x3f8>)
  2a8f60:	f7d5 ee3e 	blx	27ebe0 <_stack+0x1febe0>
  2a8f64:	2800      	cmp	r0, #0
  2a8f66:	d0f1      	beq.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a8f68:	4643      	mov	r3, r8
  2a8f6a:	6818      	ldr	r0, [r3, #0]
  2a8f6c:	1c31      	adds	r1, r6, #0
  2a8f6e:	f7d5 ec9a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8f72:	4641      	mov	r1, r8
  2a8f74:	900b      	str	r0, [sp, #44]
  2a8f76:	6848      	ldr	r0, [r1, #4]
  2a8f78:	1c29      	adds	r1, r5, #0
  2a8f7a:	f7d5 ec94 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8f7e:	4642      	mov	r2, r8
  2a8f80:	900c      	str	r0, [sp, #48]
  2a8f82:	6890      	ldr	r0, [r2, #8]
  2a8f84:	1c39      	adds	r1, r7, #0
  2a8f86:	f7d5 ec8e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a8f8a:	9903      	ldr	r1, [sp, #12]
  2a8f8c:	1c06      	adds	r6, r0, #0
  2a8f8e:	980b      	ldr	r0, [sp, #44]
  2a8f90:	f7d6 e8fc 	blx	27f18c <_stack+0x1ff18c>
  2a8f94:	9904      	ldr	r1, [sp, #16]
  2a8f96:	1c05      	adds	r5, r0, #0
  2a8f98:	980c      	ldr	r0, [sp, #48]
  2a8f9a:	f7d6 e8f8 	blx	27f18c <_stack+0x1ff18c>
  2a8f9e:	1c01      	adds	r1, r0, #0
  2a8fa0:	1c28      	adds	r0, r5, #0
  2a8fa2:	f7d6 e81c 	blx	27efdc <_stack+0x1fefdc>
  2a8fa6:	9907      	ldr	r1, [sp, #28]
  2a8fa8:	1c05      	adds	r5, r0, #0
  2a8faa:	1c30      	adds	r0, r6, #0
  2a8fac:	f7d6 e8ee 	blx	27f18c <_stack+0x1ff18c>
  2a8fb0:	1c01      	adds	r1, r0, #0
  2a8fb2:	1c28      	adds	r0, r5, #0
  2a8fb4:	f7d6 e812 	blx	27efdc <_stack+0x1fefdc>
  2a8fb8:	2100      	movs	r1, #0
  2a8fba:	1c05      	adds	r5, r0, #0
  2a8fbc:	f7d5 ec3c 	blx	27e838 <_stack+0x1fe838>
  2a8fc0:	2800      	cmp	r0, #0
  2a8fc2:	d1c3      	bne.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a8fc4:	9801      	ldr	r0, [sp, #4]
  2a8fc6:	1c29      	adds	r1, r5, #0
  2a8fc8:	f7d5 ec36 	blx	27e838 <_stack+0x1fe838>
  2a8fcc:	2800      	cmp	r0, #0
  2a8fce:	d1bd      	bne.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a8fd0:	9b0c      	ldr	r3, [sp, #48]
  2a8fd2:	2280      	movs	r2, #128
  2a8fd4:	0612      	lsls	r2, r2, #24
  2a8fd6:	1899      	adds	r1, r3, r2
  2a8fd8:	980a      	ldr	r0, [sp, #40]
  2a8fda:	f7d6 e8d8 	blx	27f18c <_stack+0x1ff18c>
  2a8fde:	1c31      	adds	r1, r6, #0
  2a8fe0:	1c07      	adds	r7, r0, #0
  2a8fe2:	9809      	ldr	r0, [sp, #36]
  2a8fe4:	f7d6 e8d2 	blx	27f18c <_stack+0x1ff18c>
  2a8fe8:	1c01      	adds	r1, r0, #0
  2a8fea:	1c38      	adds	r0, r7, #0
  2a8fec:	f7d5 eff6 	blx	27efdc <_stack+0x1fefdc>
  2a8ff0:	2380      	movs	r3, #128
  2a8ff2:	061b      	lsls	r3, r3, #24
  2a8ff4:	18f1      	adds	r1, r6, r3
  2a8ff6:	9003      	str	r0, [sp, #12]
  2a8ff8:	9808      	ldr	r0, [sp, #32]
  2a8ffa:	f7d6 e8c8 	blx	27f18c <_stack+0x1ff18c>
  2a8ffe:	990b      	ldr	r1, [sp, #44]
  2a9000:	1c06      	adds	r6, r0, #0
  2a9002:	980a      	ldr	r0, [sp, #40]
  2a9004:	f7d6 e8c2 	blx	27f18c <_stack+0x1ff18c>
  2a9008:	1c01      	adds	r1, r0, #0
  2a900a:	1c30      	adds	r0, r6, #0
  2a900c:	f7d5 efe6 	blx	27efdc <_stack+0x1fefdc>
  2a9010:	9a0b      	ldr	r2, [sp, #44]
  2a9012:	2380      	movs	r3, #128
  2a9014:	061b      	lsls	r3, r3, #24
  2a9016:	18d1      	adds	r1, r2, r3
  2a9018:	9004      	str	r0, [sp, #16]
  2a901a:	9809      	ldr	r0, [sp, #36]
  2a901c:	f7d6 e8b6 	blx	27f18c <_stack+0x1ff18c>
  2a9020:	990c      	ldr	r1, [sp, #48]
  2a9022:	1c06      	adds	r6, r0, #0
  2a9024:	9808      	ldr	r0, [sp, #32]
  2a9026:	f7d6 e8b2 	blx	27f18c <_stack+0x1ff18c>
  2a902a:	1c01      	adds	r1, r0, #0
  2a902c:	1c30      	adds	r0, r6, #0
  2a902e:	f7d5 efd6 	blx	27efdc <_stack+0x1fefdc>
  2a9032:	9903      	ldr	r1, [sp, #12]
  2a9034:	1c06      	adds	r6, r0, #0
  2a9036:	4650      	mov	r0, sl
  2a9038:	f7d6 e8a8 	blx	27f18c <_stack+0x1ff18c>
  2a903c:	9904      	ldr	r1, [sp, #16]
  2a903e:	1c07      	adds	r7, r0, #0
  2a9040:	4648      	mov	r0, r9
  2a9042:	f7d6 e8a4 	blx	27f18c <_stack+0x1ff18c>
  2a9046:	1c01      	adds	r1, r0, #0
  2a9048:	1c38      	adds	r0, r7, #0
  2a904a:	f7d5 efc8 	blx	27efdc <_stack+0x1fefdc>
  2a904e:	1c31      	adds	r1, r6, #0
  2a9050:	1c07      	adds	r7, r0, #0
  2a9052:	4658      	mov	r0, fp
  2a9054:	f7d6 e89a 	blx	27f18c <_stack+0x1ff18c>
  2a9058:	1c01      	adds	r1, r0, #0
  2a905a:	1c38      	adds	r0, r7, #0
  2a905c:	f7d5 efbe 	blx	27efdc <_stack+0x1fefdc>
  2a9060:	2100      	movs	r1, #0
  2a9062:	1c07      	adds	r7, r0, #0
  2a9064:	f7d5 ebe8 	blx	27e838 <_stack+0x1fe838>
  2a9068:	2800      	cmp	r0, #0
  2a906a:	d000      	beq.n	2a906e <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x2a6>
  2a906c:	e76e      	b.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a906e:	1c39      	adds	r1, r7, #0
  2a9070:	1c28      	adds	r0, r5, #0
  2a9072:	f7d5 efb4 	blx	27efdc <_stack+0x1fefdc>
  2a9076:	9901      	ldr	r1, [sp, #4]
  2a9078:	f7d5 edb2 	blx	27ebe0 <_stack+0x1febe0>
  2a907c:	2800      	cmp	r0, #0
  2a907e:	d000      	beq.n	2a9082 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x2ba>
  2a9080:	e764      	b.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a9082:	20fe      	movs	r0, #254
  2a9084:	9901      	ldr	r1, [sp, #4]
  2a9086:	0580      	lsls	r0, r0, #22
  2a9088:	f7d6 e814 	blx	27f0b4 <_stack+0x1ff0b4>
  2a908c:	9903      	ldr	r1, [sp, #12]
  2a908e:	1c07      	adds	r7, r0, #0
  2a9090:	9805      	ldr	r0, [sp, #20]
  2a9092:	f7d6 e87c 	blx	27f18c <_stack+0x1ff18c>
  2a9096:	9906      	ldr	r1, [sp, #24]
  2a9098:	1c05      	adds	r5, r0, #0
  2a909a:	9804      	ldr	r0, [sp, #16]
  2a909c:	f7d6 e876 	blx	27f18c <_stack+0x1ff18c>
  2a90a0:	1c01      	adds	r1, r0, #0
  2a90a2:	1c28      	adds	r0, r5, #0
  2a90a4:	f7d5 ef9a 	blx	27efdc <_stack+0x1fefdc>
  2a90a8:	9902      	ldr	r1, [sp, #8]
  2a90aa:	1c05      	adds	r5, r0, #0
  2a90ac:	1c30      	adds	r0, r6, #0
  2a90ae:	f7d6 e86e 	blx	27f18c <_stack+0x1ff18c>
  2a90b2:	1c01      	adds	r1, r0, #0
  2a90b4:	1c28      	adds	r0, r5, #0
  2a90b6:	f7d5 ef92 	blx	27efdc <_stack+0x1fefdc>
  2a90ba:	1c01      	adds	r1, r0, #0
  2a90bc:	1c38      	adds	r0, r7, #0
  2a90be:	f7d6 e866 	blx	27f18c <_stack+0x1ff18c>
  2a90c2:	990d      	ldr	r1, [sp, #52]
  2a90c4:	1c05      	adds	r5, r0, #0
  2a90c6:	6008      	str	r0, [r1, #0]
  2a90c8:	6861      	ldr	r1, [r4, #4]
  2a90ca:	f7d6 e860 	blx	27f18c <_stack+0x1ff18c>
  2a90ce:	4642      	mov	r2, r8
  2a90d0:	6851      	ldr	r1, [r2, #4]
  2a90d2:	f7d5 ef84 	blx	27efdc <_stack+0x1fefdc>
  2a90d6:	68a1      	ldr	r1, [r4, #8]
  2a90d8:	1c06      	adds	r6, r0, #0
  2a90da:	1c28      	adds	r0, r5, #0
  2a90dc:	f7d6 e856 	blx	27f18c <_stack+0x1ff18c>
  2a90e0:	4643      	mov	r3, r8
  2a90e2:	6899      	ldr	r1, [r3, #8]
  2a90e4:	f7d5 ef7a 	blx	27efdc <_stack+0x1fefdc>
  2a90e8:	6821      	ldr	r1, [r4, #0]
  2a90ea:	1c07      	adds	r7, r0, #0
  2a90ec:	1c28      	adds	r0, r5, #0
  2a90ee:	f7d6 e84e 	blx	27f18c <_stack+0x1ff18c>
  2a90f2:	4642      	mov	r2, r8
  2a90f4:	6811      	ldr	r1, [r2, #0]
  2a90f6:	f7d5 ef72 	blx	27efdc <_stack+0x1fefdc>
  2a90fa:	9b18      	ldr	r3, [sp, #96]
  2a90fc:	6018      	str	r0, [r3, #0]
  2a90fe:	605e      	str	r6, [r3, #4]
  2a9100:	609f      	str	r7, [r3, #8]
  2a9102:	2001      	movs	r0, #1
  2a9104:	e723      	b.n	2a8f4e <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x186>
  2a9106:	9a0c      	ldr	r2, [sp, #48]
  2a9108:	2380      	movs	r3, #128
  2a910a:	061b      	lsls	r3, r3, #24
  2a910c:	18d1      	adds	r1, r2, r3
  2a910e:	980a      	ldr	r0, [sp, #40]
  2a9110:	f7d6 e83c 	blx	27f18c <_stack+0x1ff18c>
  2a9114:	1c31      	adds	r1, r6, #0
  2a9116:	1c07      	adds	r7, r0, #0
  2a9118:	9809      	ldr	r0, [sp, #36]
  2a911a:	f7d6 e838 	blx	27f18c <_stack+0x1ff18c>
  2a911e:	1c01      	adds	r1, r0, #0
  2a9120:	1c38      	adds	r0, r7, #0
  2a9122:	f7d5 ef5c 	blx	27efdc <_stack+0x1fefdc>
  2a9126:	2280      	movs	r2, #128
  2a9128:	0612      	lsls	r2, r2, #24
  2a912a:	18b1      	adds	r1, r6, r2
  2a912c:	9003      	str	r0, [sp, #12]
  2a912e:	9808      	ldr	r0, [sp, #32]
  2a9130:	f7d6 e82c 	blx	27f18c <_stack+0x1ff18c>
  2a9134:	990b      	ldr	r1, [sp, #44]
  2a9136:	1c06      	adds	r6, r0, #0
  2a9138:	980a      	ldr	r0, [sp, #40]
  2a913a:	f7d6 e828 	blx	27f18c <_stack+0x1ff18c>
  2a913e:	1c01      	adds	r1, r0, #0
  2a9140:	1c30      	adds	r0, r6, #0
  2a9142:	f7d5 ef4c 	blx	27efdc <_stack+0x1fefdc>
  2a9146:	9b0b      	ldr	r3, [sp, #44]
  2a9148:	2280      	movs	r2, #128
  2a914a:	0612      	lsls	r2, r2, #24
  2a914c:	1899      	adds	r1, r3, r2
  2a914e:	9004      	str	r0, [sp, #16]
  2a9150:	9809      	ldr	r0, [sp, #36]
  2a9152:	f7d6 e81c 	blx	27f18c <_stack+0x1ff18c>
  2a9156:	990c      	ldr	r1, [sp, #48]
  2a9158:	1c06      	adds	r6, r0, #0
  2a915a:	9808      	ldr	r0, [sp, #32]
  2a915c:	f7d6 e816 	blx	27f18c <_stack+0x1ff18c>
  2a9160:	1c01      	adds	r1, r0, #0
  2a9162:	1c30      	adds	r0, r6, #0
  2a9164:	f7d5 ef3a 	blx	27efdc <_stack+0x1fefdc>
  2a9168:	9903      	ldr	r1, [sp, #12]
  2a916a:	1c06      	adds	r6, r0, #0
  2a916c:	4650      	mov	r0, sl
  2a916e:	f7d6 e80e 	blx	27f18c <_stack+0x1ff18c>
  2a9172:	9904      	ldr	r1, [sp, #16]
  2a9174:	1c07      	adds	r7, r0, #0
  2a9176:	4648      	mov	r0, r9
  2a9178:	f7d6 e808 	blx	27f18c <_stack+0x1ff18c>
  2a917c:	1c01      	adds	r1, r0, #0
  2a917e:	1c38      	adds	r0, r7, #0
  2a9180:	f7d5 ef2c 	blx	27efdc <_stack+0x1fefdc>
  2a9184:	1c31      	adds	r1, r6, #0
  2a9186:	1c07      	adds	r7, r0, #0
  2a9188:	4658      	mov	r0, fp
  2a918a:	f7d6 e800 	blx	27f18c <_stack+0x1ff18c>
  2a918e:	1c01      	adds	r1, r0, #0
  2a9190:	1c38      	adds	r0, r7, #0
  2a9192:	f7d5 ef24 	blx	27efdc <_stack+0x1fefdc>
  2a9196:	2100      	movs	r1, #0
  2a9198:	1c07      	adds	r7, r0, #0
  2a919a:	f7d5 ed22 	blx	27ebe0 <_stack+0x1febe0>
  2a919e:	2800      	cmp	r0, #0
  2a91a0:	d000      	beq.n	2a91a4 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x3dc>
  2a91a2:	e6d3      	b.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a91a4:	1c39      	adds	r1, r7, #0
  2a91a6:	1c28      	adds	r0, r5, #0
  2a91a8:	f7d5 ef18 	blx	27efdc <_stack+0x1fefdc>
  2a91ac:	9901      	ldr	r1, [sp, #4]
  2a91ae:	f7d5 eb44 	blx	27e838 <_stack+0x1fe838>
  2a91b2:	2800      	cmp	r0, #0
  2a91b4:	d100      	bne.n	2a91b8 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x3f0>
  2a91b6:	e764      	b.n	2a9082 <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x2ba>
  2a91b8:	e6c8      	b.n	2a8f4c <_Z20intersectRayTriangleRKN6glitch4core8vector3dIfEES4_PS3_RfRS2_+0x184>
  2a91ba:	46c0      	nop			(mov r8, r8)
  2a91bc:	358637bd 	.word	0x358637bd
  2a91c0:	b58637bd 	.word	0xb58637bd
