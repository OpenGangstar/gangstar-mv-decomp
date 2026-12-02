/* _Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_
 * triBoxOverlap(glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const&, glitch::core::vector3d<float> const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57141
 * Address: 0x002a3b5d  Size: 0x814
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:triBoxOverlap; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57141
 * Status: analysis listing
 */

002a3b5c <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_>:
  2a3b5c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a3b5e:	465f      	mov	r7, fp
  2a3b60:	4656      	mov	r6, sl
  2a3b62:	464d      	mov	r5, r9
  2a3b64:	4644      	mov	r4, r8
  2a3b66:	b4f0      	push	{r4, r5, r6, r7}
  2a3b68:	b09d      	sub	sp, #116
  2a3b6a:	1c14      	adds	r4, r2, #0
  2a3b6c:	466b      	mov	r3, sp
  2a3b6e:	466a      	mov	r2, sp
  2a3b70:	3264      	adds	r2, #100
  2a3b72:	3358      	adds	r3, #88
  2a3b74:	1c05      	adds	r5, r0, #0
  2a3b76:	9203      	str	r2, [sp, #12]
  2a3b78:	930e      	str	r3, [sp, #56]
  2a3b7a:	9102      	str	r1, [sp, #8]
  2a3b7c:	6829      	ldr	r1, [r5, #0]
  2a3b7e:	6820      	ldr	r0, [r4, #0]
  2a3b80:	f7da ee90 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3b84:	9004      	str	r0, [sp, #16]
  2a3b86:	6869      	ldr	r1, [r5, #4]
  2a3b88:	6860      	ldr	r0, [r4, #4]
  2a3b8a:	f7da ee8c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3b8e:	68a9      	ldr	r1, [r5, #8]
  2a3b90:	4682      	mov	sl, r0
  2a3b92:	68a0      	ldr	r0, [r4, #8]
  2a3b94:	f7da ee86 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3b98:	9a04      	ldr	r2, [sp, #16]
  2a3b9a:	9b03      	ldr	r3, [sp, #12]
  2a3b9c:	1c26      	adds	r6, r4, #0
  2a3b9e:	9219      	str	r2, [sp, #100]
  2a3ba0:	4652      	mov	r2, sl
  2a3ba2:	605a      	str	r2, [r3, #4]
  2a3ba4:	6098      	str	r0, [r3, #8]
  2a3ba6:	68e3      	ldr	r3, [r4, #12]
  2a3ba8:	360c      	adds	r6, #12
  2a3baa:	4680      	mov	r8, r0
  2a3bac:	9309      	str	r3, [sp, #36]
  2a3bae:	682a      	ldr	r2, [r5, #0]
  2a3bb0:	9200      	str	r2, [sp, #0]
  2a3bb2:	686f      	ldr	r7, [r5, #4]
  2a3bb4:	6870      	ldr	r0, [r6, #4]
  2a3bb6:	1c39      	adds	r1, r7, #0
  2a3bb8:	f7da ee74 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3bbc:	900b      	str	r0, [sp, #44]
  2a3bbe:	68ad      	ldr	r5, [r5, #8]
  2a3bc0:	68b0      	ldr	r0, [r6, #8]
  2a3bc2:	360c      	adds	r6, #12
  2a3bc4:	1c29      	adds	r1, r5, #0
  2a3bc6:	f7da ee6e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3bca:	900c      	str	r0, [sp, #48]
  2a3bcc:	69a4      	ldr	r4, [r4, #24]
  2a3bce:	1c39      	adds	r1, r7, #0
  2a3bd0:	9408      	str	r4, [sp, #32]
  2a3bd2:	6870      	ldr	r0, [r6, #4]
  2a3bd4:	f7da ee66 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3bd8:	900a      	str	r0, [sp, #40]
  2a3bda:	68b0      	ldr	r0, [r6, #8]
  2a3bdc:	1c29      	adds	r1, r5, #0
  2a3bde:	f7da ee62 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3be2:	4651      	mov	r1, sl
  2a3be4:	9006      	str	r0, [sp, #24]
  2a3be6:	980b      	ldr	r0, [sp, #44]
  2a3be8:	f7da ee5c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3bec:	4641      	mov	r1, r8
  2a3bee:	1c05      	adds	r5, r0, #0
  2a3bf0:	980c      	ldr	r0, [sp, #48]
  2a3bf2:	f7da ee58 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3bf6:	4bf6      	ldr	r3, [pc, #984]	(2a3fd0 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x474>)
  2a3bf8:	1c04      	adds	r4, r0, #0
  2a3bfa:	1c2a      	adds	r2, r5, #0
  2a3bfc:	401a      	ands	r2, r3
  2a3bfe:	1c21      	adds	r1, r4, #0
  2a3c00:	4003      	ands	r3, r0
  2a3c02:	4650      	mov	r0, sl
  2a3c04:	9207      	str	r2, [sp, #28]
  2a3c06:	9301      	str	r3, [sp, #4]
  2a3c08:	f7db eac0 	blx	27f18c <_stack+0x1ff18c>
  2a3c0c:	1c29      	adds	r1, r5, #0
  2a3c0e:	1c06      	adds	r6, r0, #0
  2a3c10:	4640      	mov	r0, r8
  2a3c12:	f7db eabc 	blx	27f18c <_stack+0x1ff18c>
  2a3c16:	1c01      	adds	r1, r0, #0
  2a3c18:	1c30      	adds	r0, r6, #0
  2a3c1a:	f7da ee44 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3c1e:	1c21      	adds	r1, r4, #0
  2a3c20:	1c07      	adds	r7, r0, #0
  2a3c22:	980a      	ldr	r0, [sp, #40]
  2a3c24:	f7db eab2 	blx	27f18c <_stack+0x1ff18c>
  2a3c28:	1c29      	adds	r1, r5, #0
  2a3c2a:	1c06      	adds	r6, r0, #0
  2a3c2c:	9806      	ldr	r0, [sp, #24]
  2a3c2e:	f7db eaae 	blx	27f18c <_stack+0x1ff18c>
  2a3c32:	1c01      	adds	r1, r0, #0
  2a3c34:	1c30      	adds	r0, r6, #0
  2a3c36:	f7da ee36 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3c3a:	1c06      	adds	r6, r0, #0
  2a3c3c:	1c31      	adds	r1, r6, #0
  2a3c3e:	1c38      	adds	r0, r7, #0
  2a3c40:	f7da efce 	blx	27ebe0 <_stack+0x1febe0>
  2a3c44:	2800      	cmp	r0, #0
  2a3c46:	d000      	beq.n	2a3c4a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0xee>
  2a3c48:	e373      	b.n	2a4332 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7d6>
  2a3c4a:	9705      	str	r7, [sp, #20]
  2a3c4c:	46b3      	mov	fp, r6
  2a3c4e:	9b02      	ldr	r3, [sp, #8]
  2a3c50:	9a02      	ldr	r2, [sp, #8]
  2a3c52:	9901      	ldr	r1, [sp, #4]
  2a3c54:	685b      	ldr	r3, [r3, #4]
  2a3c56:	6897      	ldr	r7, [r2, #8]
  2a3c58:	1c18      	adds	r0, r3, #0
  2a3c5a:	4699      	mov	r9, r3
  2a3c5c:	f7db ea96 	blx	27f18c <_stack+0x1ff18c>
  2a3c60:	9907      	ldr	r1, [sp, #28]
  2a3c62:	1c06      	adds	r6, r0, #0
  2a3c64:	1c38      	adds	r0, r7, #0
  2a3c66:	f7db ea92 	blx	27f18c <_stack+0x1ff18c>
  2a3c6a:	1c01      	adds	r1, r0, #0
  2a3c6c:	1c30      	adds	r0, r6, #0
  2a3c6e:	f7db e9b6 	blx	27efdc <_stack+0x1fefdc>
  2a3c72:	4659      	mov	r1, fp
  2a3c74:	1c06      	adds	r6, r0, #0
  2a3c76:	f7da efb4 	blx	27ebe0 <_stack+0x1febe0>
  2a3c7a:	2800      	cmp	r0, #0
  2a3c7c:	d000      	beq.n	2a3c80 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x124>
  2a3c7e:	e350      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3c80:	2380      	movs	r3, #128
  2a3c82:	061b      	lsls	r3, r3, #24
  2a3c84:	18f0      	adds	r0, r6, r3
  2a3c86:	9905      	ldr	r1, [sp, #20]
  2a3c88:	f7da edd6 	blx	27e838 <_stack+0x1fe838>
  2a3c8c:	2800      	cmp	r0, #0
  2a3c8e:	d000      	beq.n	2a3c92 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x136>
  2a3c90:	e347      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3c92:	9900      	ldr	r1, [sp, #0]
  2a3c94:	9809      	ldr	r0, [sp, #36]
  2a3c96:	f7da ee06 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3c9a:	9900      	ldr	r1, [sp, #0]
  2a3c9c:	9009      	str	r0, [sp, #36]
  2a3c9e:	9808      	ldr	r0, [sp, #32]
  2a3ca0:	f7da ee00 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3ca4:	9904      	ldr	r1, [sp, #16]
  2a3ca6:	9008      	str	r0, [sp, #32]
  2a3ca8:	9809      	ldr	r0, [sp, #36]
  2a3caa:	f7da edfc 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3cae:	2280      	movs	r2, #128
  2a3cb0:	0612      	lsls	r2, r2, #24
  2a3cb2:	18a2      	adds	r2, r4, r2
  2a3cb4:	9205      	str	r2, [sp, #20]
  2a3cb6:	1c06      	adds	r6, r0, #0
  2a3cb8:	9904      	ldr	r1, [sp, #16]
  2a3cba:	9805      	ldr	r0, [sp, #20]
  2a3cbc:	f7db ea66 	blx	27f18c <_stack+0x1ff18c>
  2a3cc0:	1c31      	adds	r1, r6, #0
  2a3cc2:	4683      	mov	fp, r0
  2a3cc4:	4640      	mov	r0, r8
  2a3cc6:	f7db ea62 	blx	27f18c <_stack+0x1ff18c>
  2a3cca:	1c01      	adds	r1, r0, #0
  2a3ccc:	4658      	mov	r0, fp
  2a3cce:	f7db e986 	blx	27efdc <_stack+0x1fefdc>
  2a3cd2:	9908      	ldr	r1, [sp, #32]
  2a3cd4:	9000      	str	r0, [sp, #0]
  2a3cd6:	9805      	ldr	r0, [sp, #20]
  2a3cd8:	f7db ea58 	blx	27f18c <_stack+0x1ff18c>
  2a3cdc:	1c31      	adds	r1, r6, #0
  2a3cde:	4683      	mov	fp, r0
  2a3ce0:	9806      	ldr	r0, [sp, #24]
  2a3ce2:	f7db ea54 	blx	27f18c <_stack+0x1ff18c>
  2a3ce6:	1c01      	adds	r1, r0, #0
  2a3ce8:	4658      	mov	r0, fp
  2a3cea:	f7db e978 	blx	27efdc <_stack+0x1fefdc>
  2a3cee:	4683      	mov	fp, r0
  2a3cf0:	4659      	mov	r1, fp
  2a3cf2:	9800      	ldr	r0, [sp, #0]
  2a3cf4:	f7da ef74 	blx	27ebe0 <_stack+0x1febe0>
  2a3cf8:	2800      	cmp	r0, #0
  2a3cfa:	d000      	beq.n	2a3cfe <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x1a2>
  2a3cfc:	e31c      	b.n	2a4338 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7dc>
  2a3cfe:	9b00      	ldr	r3, [sp, #0]
  2a3d00:	9310      	str	r3, [sp, #64]
  2a3d02:	465b      	mov	r3, fp
  2a3d04:	9300      	str	r3, [sp, #0]
  2a3d06:	4bb2      	ldr	r3, [pc, #712]	(2a3fd0 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x474>)
  2a3d08:	9a02      	ldr	r2, [sp, #8]
  2a3d0a:	9901      	ldr	r1, [sp, #4]
  2a3d0c:	4033      	ands	r3, r6
  2a3d0e:	930d      	str	r3, [sp, #52]
  2a3d10:	6812      	ldr	r2, [r2, #0]
  2a3d12:	1c10      	adds	r0, r2, #0
  2a3d14:	920f      	str	r2, [sp, #60]
  2a3d16:	f7db ea3a 	blx	27f18c <_stack+0x1ff18c>
  2a3d1a:	1c39      	adds	r1, r7, #0
  2a3d1c:	4683      	mov	fp, r0
  2a3d1e:	980d      	ldr	r0, [sp, #52]
  2a3d20:	f7db ea34 	blx	27f18c <_stack+0x1ff18c>
  2a3d24:	1c01      	adds	r1, r0, #0
  2a3d26:	4658      	mov	r0, fp
  2a3d28:	f7db e958 	blx	27efdc <_stack+0x1fefdc>
  2a3d2c:	9900      	ldr	r1, [sp, #0]
  2a3d2e:	4683      	mov	fp, r0
  2a3d30:	f7da ef56 	blx	27ebe0 <_stack+0x1febe0>
  2a3d34:	2800      	cmp	r0, #0
  2a3d36:	d000      	beq.n	2a3d3a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x1de>
  2a3d38:	e2f3      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3d3a:	2380      	movs	r3, #128
  2a3d3c:	061b      	lsls	r3, r3, #24
  2a3d3e:	1c18      	adds	r0, r3, #0
  2a3d40:	4458      	add	r0, fp
  2a3d42:	9910      	ldr	r1, [sp, #64]
  2a3d44:	f7da ed78 	blx	27e838 <_stack+0x1fe838>
  2a3d48:	2800      	cmp	r0, #0
  2a3d4a:	d000      	beq.n	2a3d4e <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x1f2>
  2a3d4c:	e2e9      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3d4e:	1c29      	adds	r1, r5, #0
  2a3d50:	9809      	ldr	r0, [sp, #36]
  2a3d52:	f7db ea1c 	blx	27f18c <_stack+0x1ff18c>
  2a3d56:	1c31      	adds	r1, r6, #0
  2a3d58:	4683      	mov	fp, r0
  2a3d5a:	980b      	ldr	r0, [sp, #44]
  2a3d5c:	f7db ea16 	blx	27f18c <_stack+0x1ff18c>
  2a3d60:	1c01      	adds	r1, r0, #0
  2a3d62:	4658      	mov	r0, fp
  2a3d64:	f7da ed9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3d68:	1c29      	adds	r1, r5, #0
  2a3d6a:	9001      	str	r0, [sp, #4]
  2a3d6c:	9808      	ldr	r0, [sp, #32]
  2a3d6e:	f7db ea0e 	blx	27f18c <_stack+0x1ff18c>
  2a3d72:	1c31      	adds	r1, r6, #0
  2a3d74:	4683      	mov	fp, r0
  2a3d76:	980a      	ldr	r0, [sp, #40]
  2a3d78:	f7db ea08 	blx	27f18c <_stack+0x1ff18c>
  2a3d7c:	1c01      	adds	r1, r0, #0
  2a3d7e:	4658      	mov	r0, fp
  2a3d80:	f7da ed90 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3d84:	9901      	ldr	r1, [sp, #4]
  2a3d86:	4683      	mov	fp, r0
  2a3d88:	f7da ef2a 	blx	27ebe0 <_stack+0x1febe0>
  2a3d8c:	2800      	cmp	r0, #0
  2a3d8e:	d000      	beq.n	2a3d92 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x236>
  2a3d90:	e2d5      	b.n	2a433e <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7e2>
  2a3d92:	465b      	mov	r3, fp
  2a3d94:	9300      	str	r3, [sp, #0]
  2a3d96:	990f      	ldr	r1, [sp, #60]
  2a3d98:	9807      	ldr	r0, [sp, #28]
  2a3d9a:	f7db e9f8 	blx	27f18c <_stack+0x1ff18c>
  2a3d9e:	4649      	mov	r1, r9
  2a3da0:	4683      	mov	fp, r0
  2a3da2:	980d      	ldr	r0, [sp, #52]
  2a3da4:	f7db e9f2 	blx	27f18c <_stack+0x1ff18c>
  2a3da8:	1c01      	adds	r1, r0, #0
  2a3daa:	4658      	mov	r0, fp
  2a3dac:	f7db e916 	blx	27efdc <_stack+0x1fefdc>
  2a3db0:	9901      	ldr	r1, [sp, #4]
  2a3db2:	4683      	mov	fp, r0
  2a3db4:	f7da ef14 	blx	27ebe0 <_stack+0x1febe0>
  2a3db8:	2800      	cmp	r0, #0
  2a3dba:	d000      	beq.n	2a3dbe <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x262>
  2a3dbc:	e2b1      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3dbe:	2380      	movs	r3, #128
  2a3dc0:	061b      	lsls	r3, r3, #24
  2a3dc2:	1c18      	adds	r0, r3, #0
  2a3dc4:	4458      	add	r0, fp
  2a3dc6:	9900      	ldr	r1, [sp, #0]
  2a3dc8:	f7da ed36 	blx	27e838 <_stack+0x1fe838>
  2a3dcc:	2800      	cmp	r0, #0
  2a3dce:	d000      	beq.n	2a3dd2 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x276>
  2a3dd0:	e2a7      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3dd2:	990b      	ldr	r1, [sp, #44]
  2a3dd4:	980a      	ldr	r0, [sp, #40]
  2a3dd6:	f7da ed66 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3dda:	990c      	ldr	r1, [sp, #48]
  2a3ddc:	9000      	str	r0, [sp, #0]
  2a3dde:	9806      	ldr	r0, [sp, #24]
  2a3de0:	f7da ed60 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3de4:	4a7a      	ldr	r2, [pc, #488]	(2a3fd0 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x474>)
  2a3de6:	9b00      	ldr	r3, [sp, #0]
  2a3de8:	9007      	str	r0, [sp, #28]
  2a3dea:	9907      	ldr	r1, [sp, #28]
  2a3dec:	4013      	ands	r3, r2
  2a3dee:	9310      	str	r3, [sp, #64]
  2a3df0:	9b07      	ldr	r3, [sp, #28]
  2a3df2:	4650      	mov	r0, sl
  2a3df4:	401a      	ands	r2, r3
  2a3df6:	920d      	str	r2, [sp, #52]
  2a3df8:	f7db e9c8 	blx	27f18c <_stack+0x1ff18c>
  2a3dfc:	9900      	ldr	r1, [sp, #0]
  2a3dfe:	4683      	mov	fp, r0
  2a3e00:	4640      	mov	r0, r8
  2a3e02:	f7db e9c4 	blx	27f18c <_stack+0x1ff18c>
  2a3e06:	1c01      	adds	r1, r0, #0
  2a3e08:	4658      	mov	r0, fp
  2a3e0a:	f7da ed4c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3e0e:	9907      	ldr	r1, [sp, #28]
  2a3e10:	9001      	str	r0, [sp, #4]
  2a3e12:	980a      	ldr	r0, [sp, #40]
  2a3e14:	f7db e9ba 	blx	27f18c <_stack+0x1ff18c>
  2a3e18:	9900      	ldr	r1, [sp, #0]
  2a3e1a:	4683      	mov	fp, r0
  2a3e1c:	9806      	ldr	r0, [sp, #24]
  2a3e1e:	f7db e9b6 	blx	27f18c <_stack+0x1ff18c>
  2a3e22:	1c01      	adds	r1, r0, #0
  2a3e24:	4658      	mov	r0, fp
  2a3e26:	f7da ed3e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3e2a:	4683      	mov	fp, r0
  2a3e2c:	4659      	mov	r1, fp
  2a3e2e:	9801      	ldr	r0, [sp, #4]
  2a3e30:	f7da eed6 	blx	27ebe0 <_stack+0x1febe0>
  2a3e34:	2800      	cmp	r0, #0
  2a3e36:	d000      	beq.n	2a3e3a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x2de>
  2a3e38:	e286      	b.n	2a4348 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7ec>
  2a3e3a:	9a01      	ldr	r2, [sp, #4]
  2a3e3c:	9211      	str	r2, [sp, #68]
  2a3e3e:	465a      	mov	r2, fp
  2a3e40:	9201      	str	r2, [sp, #4]
  2a3e42:	990d      	ldr	r1, [sp, #52]
  2a3e44:	4648      	mov	r0, r9
  2a3e46:	f7db e9a2 	blx	27f18c <_stack+0x1ff18c>
  2a3e4a:	9910      	ldr	r1, [sp, #64]
  2a3e4c:	4683      	mov	fp, r0
  2a3e4e:	1c38      	adds	r0, r7, #0
  2a3e50:	f7db e99c 	blx	27f18c <_stack+0x1ff18c>
  2a3e54:	1c01      	adds	r1, r0, #0
  2a3e56:	4658      	mov	r0, fp
  2a3e58:	f7db e8c0 	blx	27efdc <_stack+0x1fefdc>
  2a3e5c:	9901      	ldr	r1, [sp, #4]
  2a3e5e:	4683      	mov	fp, r0
  2a3e60:	f7da eebe 	blx	27ebe0 <_stack+0x1febe0>
  2a3e64:	2800      	cmp	r0, #0
  2a3e66:	d000      	beq.n	2a3e6a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x30e>
  2a3e68:	e25b      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3e6a:	2380      	movs	r3, #128
  2a3e6c:	061b      	lsls	r3, r3, #24
  2a3e6e:	1c18      	adds	r0, r3, #0
  2a3e70:	4458      	add	r0, fp
  2a3e72:	9911      	ldr	r1, [sp, #68]
  2a3e74:	f7da ece0 	blx	27e838 <_stack+0x1fe838>
  2a3e78:	2800      	cmp	r0, #0
  2a3e7a:	d000      	beq.n	2a3e7e <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x322>
  2a3e7c:	e251      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3e7e:	9909      	ldr	r1, [sp, #36]
  2a3e80:	9808      	ldr	r0, [sp, #32]
  2a3e82:	f7da ed10 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3e86:	9a07      	ldr	r2, [sp, #28]
  2a3e88:	9011      	str	r0, [sp, #68]
  2a3e8a:	9904      	ldr	r1, [sp, #16]
  2a3e8c:	4693      	mov	fp, r2
  2a3e8e:	2280      	movs	r2, #128
  2a3e90:	0612      	lsls	r2, r2, #24
  2a3e92:	4493      	add	fp, r2
  2a3e94:	4658      	mov	r0, fp
  2a3e96:	f7db e97a 	blx	27f18c <_stack+0x1ff18c>
  2a3e9a:	9911      	ldr	r1, [sp, #68]
  2a3e9c:	9001      	str	r0, [sp, #4]
  2a3e9e:	4640      	mov	r0, r8
  2a3ea0:	f7db e974 	blx	27f18c <_stack+0x1ff18c>
  2a3ea4:	1c01      	adds	r1, r0, #0
  2a3ea6:	9801      	ldr	r0, [sp, #4]
  2a3ea8:	f7db e898 	blx	27efdc <_stack+0x1fefdc>
  2a3eac:	9908      	ldr	r1, [sp, #32]
  2a3eae:	9001      	str	r0, [sp, #4]
  2a3eb0:	4658      	mov	r0, fp
  2a3eb2:	f7db e96c 	blx	27f18c <_stack+0x1ff18c>
  2a3eb6:	9911      	ldr	r1, [sp, #68]
  2a3eb8:	4683      	mov	fp, r0
  2a3eba:	9806      	ldr	r0, [sp, #24]
  2a3ebc:	f7db e966 	blx	27f18c <_stack+0x1ff18c>
  2a3ec0:	1c01      	adds	r1, r0, #0
  2a3ec2:	4658      	mov	r0, fp
  2a3ec4:	f7db e88a 	blx	27efdc <_stack+0x1fefdc>
  2a3ec8:	4683      	mov	fp, r0
  2a3eca:	4659      	mov	r1, fp
  2a3ecc:	9801      	ldr	r0, [sp, #4]
  2a3ece:	f7da ee88 	blx	27ebe0 <_stack+0x1febe0>
  2a3ed2:	2800      	cmp	r0, #0
  2a3ed4:	d000      	beq.n	2a3ed8 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x37c>
  2a3ed6:	e23a      	b.n	2a434e <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7f2>
  2a3ed8:	9b01      	ldr	r3, [sp, #4]
  2a3eda:	9313      	str	r3, [sp, #76]
  2a3edc:	465b      	mov	r3, fp
  2a3ede:	9301      	str	r3, [sp, #4]
  2a3ee0:	9a11      	ldr	r2, [sp, #68]
  2a3ee2:	4b3b      	ldr	r3, [pc, #236]	(2a3fd0 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x474>)
  2a3ee4:	990d      	ldr	r1, [sp, #52]
  2a3ee6:	980f      	ldr	r0, [sp, #60]
  2a3ee8:	4013      	ands	r3, r2
  2a3eea:	9312      	str	r3, [sp, #72]
  2a3eec:	f7db e94e 	blx	27f18c <_stack+0x1ff18c>
  2a3ef0:	9912      	ldr	r1, [sp, #72]
  2a3ef2:	4683      	mov	fp, r0
  2a3ef4:	1c38      	adds	r0, r7, #0
  2a3ef6:	f7db e94a 	blx	27f18c <_stack+0x1ff18c>
  2a3efa:	1c01      	adds	r1, r0, #0
  2a3efc:	4658      	mov	r0, fp
  2a3efe:	f7db e86e 	blx	27efdc <_stack+0x1fefdc>
  2a3f02:	9901      	ldr	r1, [sp, #4]
  2a3f04:	4683      	mov	fp, r0
  2a3f06:	f7da ee6c 	blx	27ebe0 <_stack+0x1febe0>
  2a3f0a:	2800      	cmp	r0, #0
  2a3f0c:	d000      	beq.n	2a3f10 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x3b4>
  2a3f0e:	e208      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3f10:	2280      	movs	r2, #128
  2a3f12:	0612      	lsls	r2, r2, #24
  2a3f14:	1c10      	adds	r0, r2, #0
  2a3f16:	4458      	add	r0, fp
  2a3f18:	9913      	ldr	r1, [sp, #76]
  2a3f1a:	f7da ec8e 	blx	27e838 <_stack+0x1fe838>
  2a3f1e:	2800      	cmp	r0, #0
  2a3f20:	d000      	beq.n	2a3f24 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x3c8>
  2a3f22:	e1fe      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3f24:	9900      	ldr	r1, [sp, #0]
  2a3f26:	9804      	ldr	r0, [sp, #16]
  2a3f28:	f7db e930 	blx	27f18c <_stack+0x1ff18c>
  2a3f2c:	9911      	ldr	r1, [sp, #68]
  2a3f2e:	4683      	mov	fp, r0
  2a3f30:	4650      	mov	r0, sl
  2a3f32:	f7db e92c 	blx	27f18c <_stack+0x1ff18c>
  2a3f36:	1c01      	adds	r1, r0, #0
  2a3f38:	4658      	mov	r0, fp
  2a3f3a:	f7da ecb4 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3f3e:	9900      	ldr	r1, [sp, #0]
  2a3f40:	9001      	str	r0, [sp, #4]
  2a3f42:	9809      	ldr	r0, [sp, #36]
  2a3f44:	f7db e922 	blx	27f18c <_stack+0x1ff18c>
  2a3f48:	9911      	ldr	r1, [sp, #68]
  2a3f4a:	4683      	mov	fp, r0
  2a3f4c:	980b      	ldr	r0, [sp, #44]
  2a3f4e:	f7db e91e 	blx	27f18c <_stack+0x1ff18c>
  2a3f52:	1c01      	adds	r1, r0, #0
  2a3f54:	4658      	mov	r0, fp
  2a3f56:	f7da eca6 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3f5a:	4683      	mov	fp, r0
  2a3f5c:	4659      	mov	r1, fp
  2a3f5e:	9801      	ldr	r0, [sp, #4]
  2a3f60:	f7da ee3e 	blx	27ebe0 <_stack+0x1febe0>
  2a3f64:	2800      	cmp	r0, #0
  2a3f66:	d000      	beq.n	2a3f6a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x40e>
  2a3f68:	e1f4      	b.n	2a4354 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7f8>
  2a3f6a:	9b01      	ldr	r3, [sp, #4]
  2a3f6c:	930d      	str	r3, [sp, #52]
  2a3f6e:	465b      	mov	r3, fp
  2a3f70:	9301      	str	r3, [sp, #4]
  2a3f72:	9910      	ldr	r1, [sp, #64]
  2a3f74:	980f      	ldr	r0, [sp, #60]
  2a3f76:	f7db e90a 	blx	27f18c <_stack+0x1ff18c>
  2a3f7a:	9912      	ldr	r1, [sp, #72]
  2a3f7c:	4683      	mov	fp, r0
  2a3f7e:	4648      	mov	r0, r9
  2a3f80:	f7db e904 	blx	27f18c <_stack+0x1ff18c>
  2a3f84:	1c01      	adds	r1, r0, #0
  2a3f86:	4658      	mov	r0, fp
  2a3f88:	f7db e828 	blx	27efdc <_stack+0x1fefdc>
  2a3f8c:	9901      	ldr	r1, [sp, #4]
  2a3f8e:	4683      	mov	fp, r0
  2a3f90:	f7da ee26 	blx	27ebe0 <_stack+0x1febe0>
  2a3f94:	2800      	cmp	r0, #0
  2a3f96:	d000      	beq.n	2a3f9a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x43e>
  2a3f98:	e1c3      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3f9a:	2280      	movs	r2, #128
  2a3f9c:	0612      	lsls	r2, r2, #24
  2a3f9e:	1c10      	adds	r0, r2, #0
  2a3fa0:	4458      	add	r0, fp
  2a3fa2:	990d      	ldr	r1, [sp, #52]
  2a3fa4:	f7da ec48 	blx	27e838 <_stack+0x1fe838>
  2a3fa8:	2800      	cmp	r0, #0
  2a3faa:	d000      	beq.n	2a3fae <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x452>
  2a3fac:	e1b9      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a3fae:	990a      	ldr	r1, [sp, #40]
  2a3fb0:	4650      	mov	r0, sl
  2a3fb2:	f7da ec78 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3fb6:	9906      	ldr	r1, [sp, #24]
  2a3fb8:	4683      	mov	fp, r0
  2a3fba:	4640      	mov	r0, r8
  2a3fbc:	f7da ec72 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3fc0:	4a03      	ldr	r2, [pc, #12]	(2a3fd0 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x474>)
  2a3fc2:	465b      	mov	r3, fp
  2a3fc4:	900d      	str	r0, [sp, #52]
  2a3fc6:	4013      	ands	r3, r2
  2a3fc8:	9313      	str	r3, [sp, #76]
  2a3fca:	9b0d      	ldr	r3, [sp, #52]
  2a3fcc:	e002      	b.n	2a3fd4 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x478>
  2a3fce:	46c0      	nop			(mov r8, r8)
  2a3fd0:	7fffffff 	.word	0x7fffffff
  2a3fd4:	990d      	ldr	r1, [sp, #52]
  2a3fd6:	4650      	mov	r0, sl
  2a3fd8:	401a      	ands	r2, r3
  2a3fda:	9212      	str	r2, [sp, #72]
  2a3fdc:	f7db e8d6 	blx	27f18c <_stack+0x1ff18c>
  2a3fe0:	4659      	mov	r1, fp
  2a3fe2:	9001      	str	r0, [sp, #4]
  2a3fe4:	4640      	mov	r0, r8
  2a3fe6:	f7db e8d2 	blx	27f18c <_stack+0x1ff18c>
  2a3fea:	1c01      	adds	r1, r0, #0
  2a3fec:	9801      	ldr	r0, [sp, #4]
  2a3fee:	f7da ec5a 	blx	27e8a4 <_stack+0x1fe8a4>
  2a3ff2:	990d      	ldr	r1, [sp, #52]
  2a3ff4:	9001      	str	r0, [sp, #4]
  2a3ff6:	980b      	ldr	r0, [sp, #44]
  2a3ff8:	f7db e8c8 	blx	27f18c <_stack+0x1ff18c>
  2a3ffc:	4659      	mov	r1, fp
  2a3ffe:	9010      	str	r0, [sp, #64]
  2a4000:	980c      	ldr	r0, [sp, #48]
  2a4002:	f7db e8c4 	blx	27f18c <_stack+0x1ff18c>
  2a4006:	1c01      	adds	r1, r0, #0
  2a4008:	9810      	ldr	r0, [sp, #64]
  2a400a:	f7da ec4c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a400e:	9010      	str	r0, [sp, #64]
  2a4010:	9910      	ldr	r1, [sp, #64]
  2a4012:	9801      	ldr	r0, [sp, #4]
  2a4014:	f7da ede4 	blx	27ebe0 <_stack+0x1febe0>
  2a4018:	2800      	cmp	r0, #0
  2a401a:	d000      	beq.n	2a401e <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4c2>
  2a401c:	e19d      	b.n	2a435a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7fe>
  2a401e:	9b01      	ldr	r3, [sp, #4]
  2a4020:	9a10      	ldr	r2, [sp, #64]
  2a4022:	9314      	str	r3, [sp, #80]
  2a4024:	9201      	str	r2, [sp, #4]
  2a4026:	9912      	ldr	r1, [sp, #72]
  2a4028:	4648      	mov	r0, r9
  2a402a:	f7db e8b0 	blx	27f18c <_stack+0x1ff18c>
  2a402e:	9913      	ldr	r1, [sp, #76]
  2a4030:	9010      	str	r0, [sp, #64]
  2a4032:	1c38      	adds	r0, r7, #0
  2a4034:	f7db e8aa 	blx	27f18c <_stack+0x1ff18c>
  2a4038:	1c01      	adds	r1, r0, #0
  2a403a:	9810      	ldr	r0, [sp, #64]
  2a403c:	f7da efce 	blx	27efdc <_stack+0x1fefdc>
  2a4040:	9901      	ldr	r1, [sp, #4]
  2a4042:	9010      	str	r0, [sp, #64]
  2a4044:	f7da edcc 	blx	27ebe0 <_stack+0x1febe0>
  2a4048:	2800      	cmp	r0, #0
  2a404a:	d000      	beq.n	2a404e <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4f2>
  2a404c:	e169      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a404e:	9a10      	ldr	r2, [sp, #64]
  2a4050:	2380      	movs	r3, #128
  2a4052:	061b      	lsls	r3, r3, #24
  2a4054:	18d0      	adds	r0, r2, r3
  2a4056:	9914      	ldr	r1, [sp, #80]
  2a4058:	f7da ebee 	blx	27e838 <_stack+0x1fe838>
  2a405c:	2800      	cmp	r0, #0
  2a405e:	d000      	beq.n	2a4062 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x506>
  2a4060:	e15f      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a4062:	9908      	ldr	r1, [sp, #32]
  2a4064:	9804      	ldr	r0, [sp, #16]
  2a4066:	f7da ec1e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a406a:	9a0d      	ldr	r2, [sp, #52]
  2a406c:	2380      	movs	r3, #128
  2a406e:	061b      	lsls	r3, r3, #24
  2a4070:	18d3      	adds	r3, r2, r3
  2a4072:	930d      	str	r3, [sp, #52]
  2a4074:	9010      	str	r0, [sp, #64]
  2a4076:	9904      	ldr	r1, [sp, #16]
  2a4078:	980d      	ldr	r0, [sp, #52]
  2a407a:	f7db e888 	blx	27f18c <_stack+0x1ff18c>
  2a407e:	9910      	ldr	r1, [sp, #64]
  2a4080:	9001      	str	r0, [sp, #4]
  2a4082:	4640      	mov	r0, r8
  2a4084:	f7db e882 	blx	27f18c <_stack+0x1ff18c>
  2a4088:	1c01      	adds	r1, r0, #0
  2a408a:	9801      	ldr	r0, [sp, #4]
  2a408c:	f7da efa6 	blx	27efdc <_stack+0x1fefdc>
  2a4090:	9909      	ldr	r1, [sp, #36]
  2a4092:	9001      	str	r0, [sp, #4]
  2a4094:	980d      	ldr	r0, [sp, #52]
  2a4096:	f7db e87a 	blx	27f18c <_stack+0x1ff18c>
  2a409a:	9910      	ldr	r1, [sp, #64]
  2a409c:	900d      	str	r0, [sp, #52]
  2a409e:	980c      	ldr	r0, [sp, #48]
  2a40a0:	f7db e874 	blx	27f18c <_stack+0x1ff18c>
  2a40a4:	1c01      	adds	r1, r0, #0
  2a40a6:	980d      	ldr	r0, [sp, #52]
  2a40a8:	f7da ef98 	blx	27efdc <_stack+0x1fefdc>
  2a40ac:	900d      	str	r0, [sp, #52]
  2a40ae:	990d      	ldr	r1, [sp, #52]
  2a40b0:	9801      	ldr	r0, [sp, #4]
  2a40b2:	f7da ed96 	blx	27ebe0 <_stack+0x1febe0>
  2a40b6:	2800      	cmp	r0, #0
  2a40b8:	d000      	beq.n	2a40bc <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x560>
  2a40ba:	e151      	b.n	2a4360 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x804>
  2a40bc:	9a01      	ldr	r2, [sp, #4]
  2a40be:	9b0d      	ldr	r3, [sp, #52]
  2a40c0:	9214      	str	r2, [sp, #80]
  2a40c2:	9301      	str	r3, [sp, #4]
  2a40c4:	9a10      	ldr	r2, [sp, #64]
  2a40c6:	4ba9      	ldr	r3, [pc, #676]	(2a436c <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x810>)
  2a40c8:	9912      	ldr	r1, [sp, #72]
  2a40ca:	980f      	ldr	r0, [sp, #60]
  2a40cc:	4013      	ands	r3, r2
  2a40ce:	9315      	str	r3, [sp, #84]
  2a40d0:	f7db e85c 	blx	27f18c <_stack+0x1ff18c>
  2a40d4:	9915      	ldr	r1, [sp, #84]
  2a40d6:	900d      	str	r0, [sp, #52]
  2a40d8:	1c38      	adds	r0, r7, #0
  2a40da:	f7db e858 	blx	27f18c <_stack+0x1ff18c>
  2a40de:	1c01      	adds	r1, r0, #0
  2a40e0:	980d      	ldr	r0, [sp, #52]
  2a40e2:	f7da ef7c 	blx	27efdc <_stack+0x1fefdc>
  2a40e6:	9901      	ldr	r1, [sp, #4]
  2a40e8:	900d      	str	r0, [sp, #52]
  2a40ea:	f7da ed7a 	blx	27ebe0 <_stack+0x1febe0>
  2a40ee:	2800      	cmp	r0, #0
  2a40f0:	d000      	beq.n	2a40f4 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x598>
  2a40f2:	e116      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a40f4:	9b0d      	ldr	r3, [sp, #52]
  2a40f6:	2280      	movs	r2, #128
  2a40f8:	0612      	lsls	r2, r2, #24
  2a40fa:	1898      	adds	r0, r3, r2
  2a40fc:	9914      	ldr	r1, [sp, #80]
  2a40fe:	f7da eb9c 	blx	27e838 <_stack+0x1fe838>
  2a4102:	2800      	cmp	r0, #0
  2a4104:	d000      	beq.n	2a4108 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x5ac>
  2a4106:	e10c      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a4108:	4659      	mov	r1, fp
  2a410a:	9809      	ldr	r0, [sp, #36]
  2a410c:	f7db e83e 	blx	27f18c <_stack+0x1ff18c>
  2a4110:	9910      	ldr	r1, [sp, #64]
  2a4112:	9001      	str	r0, [sp, #4]
  2a4114:	980b      	ldr	r0, [sp, #44]
  2a4116:	f7db e83a 	blx	27f18c <_stack+0x1ff18c>
  2a411a:	1c01      	adds	r1, r0, #0
  2a411c:	9801      	ldr	r0, [sp, #4]
  2a411e:	f7da ebc2 	blx	27e8a4 <_stack+0x1fe8a4>
  2a4122:	4659      	mov	r1, fp
  2a4124:	9001      	str	r0, [sp, #4]
  2a4126:	9808      	ldr	r0, [sp, #32]
  2a4128:	f7db e830 	blx	27f18c <_stack+0x1ff18c>
  2a412c:	9910      	ldr	r1, [sp, #64]
  2a412e:	4683      	mov	fp, r0
  2a4130:	980a      	ldr	r0, [sp, #40]
  2a4132:	f7db e82c 	blx	27f18c <_stack+0x1ff18c>
  2a4136:	1c01      	adds	r1, r0, #0
  2a4138:	4658      	mov	r0, fp
  2a413a:	f7da ebb4 	blx	27e8a4 <_stack+0x1fe8a4>
  2a413e:	9901      	ldr	r1, [sp, #4]
  2a4140:	4683      	mov	fp, r0
  2a4142:	f7da ed4e 	blx	27ebe0 <_stack+0x1febe0>
  2a4146:	2800      	cmp	r0, #0
  2a4148:	d000      	beq.n	2a414c <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x5f0>
  2a414a:	e10c      	b.n	2a4366 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x80a>
  2a414c:	9b01      	ldr	r3, [sp, #4]
  2a414e:	465a      	mov	r2, fp
  2a4150:	920d      	str	r2, [sp, #52]
  2a4152:	469b      	mov	fp, r3
  2a4154:	9913      	ldr	r1, [sp, #76]
  2a4156:	980f      	ldr	r0, [sp, #60]
  2a4158:	f7db e818 	blx	27f18c <_stack+0x1ff18c>
  2a415c:	9915      	ldr	r1, [sp, #84]
  2a415e:	9001      	str	r0, [sp, #4]
  2a4160:	4648      	mov	r0, r9
  2a4162:	f7db e814 	blx	27f18c <_stack+0x1ff18c>
  2a4166:	1c01      	adds	r1, r0, #0
  2a4168:	9801      	ldr	r0, [sp, #4]
  2a416a:	f7da ef38 	blx	27efdc <_stack+0x1fefdc>
  2a416e:	4659      	mov	r1, fp
  2a4170:	9001      	str	r0, [sp, #4]
  2a4172:	f7da ed36 	blx	27ebe0 <_stack+0x1febe0>
  2a4176:	2800      	cmp	r0, #0
  2a4178:	d000      	beq.n	2a417c <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x620>
  2a417a:	e0d2      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a417c:	9b01      	ldr	r3, [sp, #4]
  2a417e:	2280      	movs	r2, #128
  2a4180:	0612      	lsls	r2, r2, #24
  2a4182:	1898      	adds	r0, r3, r2
  2a4184:	990d      	ldr	r1, [sp, #52]
  2a4186:	f7da eb58 	blx	27e838 <_stack+0x1fe838>
  2a418a:	2800      	cmp	r0, #0
  2a418c:	d000      	beq.n	2a4190 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x634>
  2a418e:	e0c8      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a4190:	9804      	ldr	r0, [sp, #16]
  2a4192:	9909      	ldr	r1, [sp, #36]
  2a4194:	f7da eb50 	blx	27e838 <_stack+0x1fe838>
  2a4198:	9b09      	ldr	r3, [sp, #36]
  2a419a:	469b      	mov	fp, r3
  2a419c:	2800      	cmp	r0, #0
  2a419e:	d101      	bne.n	2a41a4 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x648>
  2a41a0:	9a04      	ldr	r2, [sp, #16]
  2a41a2:	4693      	mov	fp, r2
  2a41a4:	9804      	ldr	r0, [sp, #16]
  2a41a6:	9909      	ldr	r1, [sp, #36]
  2a41a8:	f7da ed1a 	blx	27ebe0 <_stack+0x1febe0>
  2a41ac:	2800      	cmp	r0, #0
  2a41ae:	d101      	bne.n	2a41b4 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x658>
  2a41b0:	9b04      	ldr	r3, [sp, #16]
  2a41b2:	9309      	str	r3, [sp, #36]
  2a41b4:	9808      	ldr	r0, [sp, #32]
  2a41b6:	4659      	mov	r1, fp
  2a41b8:	f7da ed12 	blx	27ebe0 <_stack+0x1febe0>
  2a41bc:	2800      	cmp	r0, #0
  2a41be:	d001      	beq.n	2a41c4 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x668>
  2a41c0:	9a08      	ldr	r2, [sp, #32]
  2a41c2:	4693      	mov	fp, r2
  2a41c4:	9808      	ldr	r0, [sp, #32]
  2a41c6:	9909      	ldr	r1, [sp, #36]
  2a41c8:	f7da eb36 	blx	27e838 <_stack+0x1fe838>
  2a41cc:	2800      	cmp	r0, #0
  2a41ce:	d001      	beq.n	2a41d4 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x678>
  2a41d0:	9b08      	ldr	r3, [sp, #32]
  2a41d2:	9309      	str	r3, [sp, #36]
  2a41d4:	980f      	ldr	r0, [sp, #60]
  2a41d6:	4659      	mov	r1, fp
  2a41d8:	f7da ed02 	blx	27ebe0 <_stack+0x1febe0>
  2a41dc:	2800      	cmp	r0, #0
  2a41de:	d000      	beq.n	2a41e2 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x686>
  2a41e0:	e09f      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a41e2:	9a0f      	ldr	r2, [sp, #60]
  2a41e4:	2380      	movs	r3, #128
  2a41e6:	061b      	lsls	r3, r3, #24
  2a41e8:	18d0      	adds	r0, r2, r3
  2a41ea:	9909      	ldr	r1, [sp, #36]
  2a41ec:	f7da eb24 	blx	27e838 <_stack+0x1fe838>
  2a41f0:	2800      	cmp	r0, #0
  2a41f2:	d000      	beq.n	2a41f6 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x69a>
  2a41f4:	e095      	b.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a41f6:	4650      	mov	r0, sl
  2a41f8:	990b      	ldr	r1, [sp, #44]
  2a41fa:	f7da eb1e 	blx	27e838 <_stack+0x1fe838>
  2a41fe:	9a0b      	ldr	r2, [sp, #44]
  2a4200:	4693      	mov	fp, r2
  2a4202:	2800      	cmp	r0, #0
  2a4204:	d100      	bne.n	2a4208 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x6ac>
  2a4206:	46d3      	mov	fp, sl
  2a4208:	4650      	mov	r0, sl
  2a420a:	990b      	ldr	r1, [sp, #44]
  2a420c:	f7da ece8 	blx	27ebe0 <_stack+0x1febe0>
  2a4210:	2800      	cmp	r0, #0
  2a4212:	d101      	bne.n	2a4218 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x6bc>
  2a4214:	4652      	mov	r2, sl
  2a4216:	920b      	str	r2, [sp, #44]
  2a4218:	980a      	ldr	r0, [sp, #40]
  2a421a:	4659      	mov	r1, fp
  2a421c:	f7da ece0 	blx	27ebe0 <_stack+0x1febe0>
  2a4220:	2800      	cmp	r0, #0
  2a4222:	d001      	beq.n	2a4228 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x6cc>
  2a4224:	9b0a      	ldr	r3, [sp, #40]
  2a4226:	469b      	mov	fp, r3
  2a4228:	980a      	ldr	r0, [sp, #40]
  2a422a:	990b      	ldr	r1, [sp, #44]
  2a422c:	f7da eb04 	blx	27e838 <_stack+0x1fe838>
  2a4230:	2800      	cmp	r0, #0
  2a4232:	d001      	beq.n	2a4238 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x6dc>
  2a4234:	9a0a      	ldr	r2, [sp, #40]
  2a4236:	920b      	str	r2, [sp, #44]
  2a4238:	4648      	mov	r0, r9
  2a423a:	4659      	mov	r1, fp
  2a423c:	f7da ecd0 	blx	27ebe0 <_stack+0x1febe0>
  2a4240:	2800      	cmp	r0, #0
  2a4242:	d16e      	bne.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a4244:	2380      	movs	r3, #128
  2a4246:	061b      	lsls	r3, r3, #24
  2a4248:	1c18      	adds	r0, r3, #0
  2a424a:	4448      	add	r0, r9
  2a424c:	990b      	ldr	r1, [sp, #44]
  2a424e:	f7da eaf4 	blx	27e838 <_stack+0x1fe838>
  2a4252:	2800      	cmp	r0, #0
  2a4254:	d165      	bne.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a4256:	4640      	mov	r0, r8
  2a4258:	990c      	ldr	r1, [sp, #48]
  2a425a:	f7da eaee 	blx	27e838 <_stack+0x1fe838>
  2a425e:	9a0c      	ldr	r2, [sp, #48]
  2a4260:	4692      	mov	sl, r2
  2a4262:	2800      	cmp	r0, #0
  2a4264:	d100      	bne.n	2a4268 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x70c>
  2a4266:	46c2      	mov	sl, r8
  2a4268:	4640      	mov	r0, r8
  2a426a:	990c      	ldr	r1, [sp, #48]
  2a426c:	f7da ecb8 	blx	27ebe0 <_stack+0x1febe0>
  2a4270:	9b0c      	ldr	r3, [sp, #48]
  2a4272:	4699      	mov	r9, r3
  2a4274:	2800      	cmp	r0, #0
  2a4276:	d100      	bne.n	2a427a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x71e>
  2a4278:	46c1      	mov	r9, r8
  2a427a:	9806      	ldr	r0, [sp, #24]
  2a427c:	4651      	mov	r1, sl
  2a427e:	f7da ecb0 	blx	27ebe0 <_stack+0x1febe0>
  2a4282:	2800      	cmp	r0, #0
  2a4284:	d001      	beq.n	2a428a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x72e>
  2a4286:	9a06      	ldr	r2, [sp, #24]
  2a4288:	4692      	mov	sl, r2
  2a428a:	9806      	ldr	r0, [sp, #24]
  2a428c:	4649      	mov	r1, r9
  2a428e:	f7da ead4 	blx	27e838 <_stack+0x1fe838>
  2a4292:	2800      	cmp	r0, #0
  2a4294:	d001      	beq.n	2a429a <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x73e>
  2a4296:	9b06      	ldr	r3, [sp, #24]
  2a4298:	4699      	mov	r9, r3
  2a429a:	1c38      	adds	r0, r7, #0
  2a429c:	4651      	mov	r1, sl
  2a429e:	f7da eca0 	blx	27ebe0 <_stack+0x1febe0>
  2a42a2:	2800      	cmp	r0, #0
  2a42a4:	d13d      	bne.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a42a6:	2280      	movs	r2, #128
  2a42a8:	0612      	lsls	r2, r2, #24
  2a42aa:	18b8      	adds	r0, r7, r2
  2a42ac:	4649      	mov	r1, r9
  2a42ae:	f7da eac4 	blx	27e838 <_stack+0x1fe838>
  2a42b2:	2800      	cmp	r0, #0
  2a42b4:	d135      	bne.n	2a4322 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c6>
  2a42b6:	2380      	movs	r3, #128
  2a42b8:	061b      	lsls	r3, r3, #24
  2a42ba:	18e9      	adds	r1, r5, r3
  2a42bc:	9807      	ldr	r0, [sp, #28]
  2a42be:	f7da ef66 	blx	27f18c <_stack+0x1ff18c>
  2a42c2:	9900      	ldr	r1, [sp, #0]
  2a42c4:	1c07      	adds	r7, r0, #0
  2a42c6:	1c20      	adds	r0, r4, #0
  2a42c8:	f7da ef60 	blx	27f18c <_stack+0x1ff18c>
  2a42cc:	1c01      	adds	r1, r0, #0
  2a42ce:	1c38      	adds	r0, r7, #0
  2a42d0:	f7da ee84 	blx	27efdc <_stack+0x1fefdc>
  2a42d4:	9911      	ldr	r1, [sp, #68]
  2a42d6:	9016      	str	r0, [sp, #88]
  2a42d8:	9805      	ldr	r0, [sp, #20]
  2a42da:	f7da ef58 	blx	27f18c <_stack+0x1ff18c>
  2a42de:	9907      	ldr	r1, [sp, #28]
  2a42e0:	1c04      	adds	r4, r0, #0
  2a42e2:	1c30      	adds	r0, r6, #0
  2a42e4:	f7da ef52 	blx	27f18c <_stack+0x1ff18c>
  2a42e8:	1c01      	adds	r1, r0, #0
  2a42ea:	1c20      	adds	r0, r4, #0
  2a42ec:	f7da ee76 	blx	27efdc <_stack+0x1fefdc>
  2a42f0:	9a0e      	ldr	r2, [sp, #56]
  2a42f2:	2380      	movs	r3, #128
  2a42f4:	061b      	lsls	r3, r3, #24
  2a42f6:	6050      	str	r0, [r2, #4]
  2a42f8:	18f1      	adds	r1, r6, r3
  2a42fa:	9800      	ldr	r0, [sp, #0]
  2a42fc:	f7da ef46 	blx	27f18c <_stack+0x1ff18c>
  2a4300:	9911      	ldr	r1, [sp, #68]
  2a4302:	1c04      	adds	r4, r0, #0
  2a4304:	1c28      	adds	r0, r5, #0
  2a4306:	f7da ef42 	blx	27f18c <_stack+0x1ff18c>
  2a430a:	1c01      	adds	r1, r0, #0
  2a430c:	1c20      	adds	r0, r4, #0
  2a430e:	f7da ee66 	blx	27efdc <_stack+0x1fefdc>
  2a4312:	9a0e      	ldr	r2, [sp, #56]
  2a4314:	9903      	ldr	r1, [sp, #12]
  2a4316:	6090      	str	r0, [r2, #8]
  2a4318:	1c10      	adds	r0, r2, #0
  2a431a:	9a02      	ldr	r2, [sp, #8]
  2a431c:	f7ff fb92 	bl	2a3a44 <_Z15planeBoxOverlapRKN6glitch4core8vector3dIfEES4_S4_>
  2a4320:	e000      	b.n	2a4324 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x7c8>
  2a4322:	2000      	movs	r0, #0
  2a4324:	b01d      	add	sp, #116
  2a4326:	bc3c      	pop	{r2, r3, r4, r5}
  2a4328:	4690      	mov	r8, r2
  2a432a:	4699      	mov	r9, r3
  2a432c:	46a2      	mov	sl, r4
  2a432e:	46ab      	mov	fp, r5
  2a4330:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a4332:	9605      	str	r6, [sp, #20]
  2a4334:	46bb      	mov	fp, r7
  2a4336:	e48a      	b.n	2a3c4e <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0xf2>
  2a4338:	465b      	mov	r3, fp
  2a433a:	9310      	str	r3, [sp, #64]
  2a433c:	e4e3      	b.n	2a3d06 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x1aa>
  2a433e:	9a01      	ldr	r2, [sp, #4]
  2a4340:	9200      	str	r2, [sp, #0]
  2a4342:	465a      	mov	r2, fp
  2a4344:	9201      	str	r2, [sp, #4]
  2a4346:	e526      	b.n	2a3d96 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x23a>
  2a4348:	465a      	mov	r2, fp
  2a434a:	9211      	str	r2, [sp, #68]
  2a434c:	e579      	b.n	2a3e42 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x2e6>
  2a434e:	465b      	mov	r3, fp
  2a4350:	9313      	str	r3, [sp, #76]
  2a4352:	e5c5      	b.n	2a3ee0 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x384>
  2a4354:	465b      	mov	r3, fp
  2a4356:	930d      	str	r3, [sp, #52]
  2a4358:	e60b      	b.n	2a3f72 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x416>
  2a435a:	9b10      	ldr	r3, [sp, #64]
  2a435c:	9314      	str	r3, [sp, #80]
  2a435e:	e662      	b.n	2a4026 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x4ca>
  2a4360:	9a0d      	ldr	r2, [sp, #52]
  2a4362:	9214      	str	r2, [sp, #80]
  2a4364:	e6ae      	b.n	2a40c4 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x568>
  2a4366:	9a01      	ldr	r2, [sp, #4]
  2a4368:	920d      	str	r2, [sp, #52]
  2a436a:	e6f3      	b.n	2a4154 <_Z13triBoxOverlapRKN6glitch4core8vector3dIfEES4_PS3_+0x5f8>
  2a436c:	7fffffff 	.word	0x7fffffff
