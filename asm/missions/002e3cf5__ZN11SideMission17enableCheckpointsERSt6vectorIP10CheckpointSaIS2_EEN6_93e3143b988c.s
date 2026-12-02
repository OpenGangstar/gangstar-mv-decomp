/* _ZN11SideMission17enableCheckpointsERSt6vectorIP10CheckpointSaIS2_EEN6glitch4core8vector3dIfEE
 * SideMission::enableCheckpoints(std::vector<Checkpoint*, std::allocator<Checkpoint*> >&, glitch::core::vector3d<float>)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69433
 * Address: 0x002e3cf5  Size: 0x160
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69433
 * Status: analysis listing
 */

002e3cf4 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10CheckpointSaIS2_EEN6glitch4core8vector3dIfEE>:
  2e3cf4:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e3cf6:	465f      	mov	r7, fp
  2e3cf8:	4656      	mov	r6, sl
  2e3cfa:	464d      	mov	r5, r9
  2e3cfc:	4644      	mov	r4, r8
  2e3cfe:	b4f0      	push	{r4, r5, r6, r7}
  2e3d00:	6803      	ldr	r3, [r0, #0]
  2e3d02:	4689      	mov	r9, r1
  2e3d04:	b089      	sub	sp, #36
  2e3d06:	6819      	ldr	r1, [r3, #0]
  2e3d08:	ad05      	add	r5, sp, #20
  2e3d0a:	1c04      	adds	r4, r0, #0
  2e3d0c:	680b      	ldr	r3, [r1, #0]
  2e3d0e:	1c28      	adds	r0, r5, #0
  2e3d10:	6ddb      	ldr	r3, [r3, #92]
  2e3d12:	4798      	blx	r3
  2e3d14:	9b05      	ldr	r3, [sp, #20]
  2e3d16:	464a      	mov	r2, r9
  2e3d18:	6812      	ldr	r2, [r2, #0]
  2e3d1a:	9301      	str	r3, [sp, #4]
  2e3d1c:	686b      	ldr	r3, [r5, #4]
  2e3d1e:	4693      	mov	fp, r2
  2e3d20:	464a      	mov	r2, r9
  2e3d22:	469a      	mov	sl, r3
  2e3d24:	6823      	ldr	r3, [r4, #0]
  2e3d26:	6857      	ldr	r7, [r2, #4]
  2e3d28:	6896      	ldr	r6, [r2, #8]
  2e3d2a:	6818      	ldr	r0, [r3, #0]
  2e3d2c:	23a8      	movs	r3, #168
  2e3d2e:	68ad      	ldr	r5, [r5, #8]
  2e3d30:	6802      	ldr	r2, [r0, #0]
  2e3d32:	58d3      	ldr	r3, [r2, r3]
  2e3d34:	4798      	blx	r3
  2e3d36:	6823      	ldr	r3, [r4, #0]
  2e3d38:	2201      	movs	r2, #1
  2e3d3a:	2101      	movs	r1, #1
  2e3d3c:	6818      	ldr	r0, [r3, #0]
  2e3d3e:	f7d2 fdfd 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e3d42:	6822      	ldr	r2, [r4, #0]
  2e3d44:	4690      	mov	r8, r2
  2e3d46:	6862      	ldr	r2, [r4, #4]
  2e3d48:	4643      	mov	r3, r8
  2e3d4a:	1ad2      	subs	r2, r2, r3
  2e3d4c:	1092      	asrs	r2, r2, #2
  2e3d4e:	2300      	movs	r3, #0
  2e3d50:	2a00      	cmp	r2, #0
  2e3d52:	d076      	beq.n	2e3e42 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10CheckpointSaIS2_EEN6glitch4core8vector3dIfEE+0x14e>
  2e3d54:	1c29      	adds	r1, r5, #0
  2e3d56:	1c30      	adds	r0, r6, #0
  2e3d58:	f79a eda4 	blx	27e8a4 <_stack+0x1fe8a4>
  2e3d5c:	4651      	mov	r1, sl
  2e3d5e:	1c06      	adds	r6, r0, #0
  2e3d60:	1c38      	adds	r0, r7, #0
  2e3d62:	f79a eda0 	blx	27e8a4 <_stack+0x1fe8a4>
  2e3d66:	9901      	ldr	r1, [sp, #4]
  2e3d68:	1c05      	adds	r5, r0, #0
  2e3d6a:	4658      	mov	r0, fp
  2e3d6c:	f79a ed9a 	blx	27e8a4 <_stack+0x1fe8a4>
  2e3d70:	1c01      	adds	r1, r0, #0
  2e3d72:	f79b ea0c 	blx	27f18c <_stack+0x1ff18c>
  2e3d76:	1c29      	adds	r1, r5, #0
  2e3d78:	1c07      	adds	r7, r0, #0
  2e3d7a:	1c28      	adds	r0, r5, #0
  2e3d7c:	f79b ea06 	blx	27f18c <_stack+0x1ff18c>
  2e3d80:	1c01      	adds	r1, r0, #0
  2e3d82:	1c38      	adds	r0, r7, #0
  2e3d84:	f79b e92a 	blx	27efdc <_stack+0x1fefdc>
  2e3d88:	1c31      	adds	r1, r6, #0
  2e3d8a:	1c05      	adds	r5, r0, #0
  2e3d8c:	1c30      	adds	r0, r6, #0
  2e3d8e:	f79b e9fe 	blx	27f18c <_stack+0x1ff18c>
  2e3d92:	1c01      	adds	r1, r0, #0
  2e3d94:	1c28      	adds	r0, r5, #0
  2e3d96:	f79b e922 	blx	27efdc <_stack+0x1fefdc>
  2e3d9a:	2700      	movs	r7, #0
  2e3d9c:	4683      	mov	fp, r0
  2e3d9e:	9701      	str	r7, [sp, #4]
  2e3da0:	2500      	movs	r5, #0
  2e3da2:	ae02      	add	r6, sp, #8
  2e3da4:	00bf      	lsls	r7, r7, #2
  2e3da6:	4642      	mov	r2, r8
  2e3da8:	59d0      	ldr	r0, [r2, r7]
  2e3daa:	22a8      	movs	r2, #168
  2e3dac:	6803      	ldr	r3, [r0, #0]
  2e3dae:	589b      	ldr	r3, [r3, r2]
  2e3db0:	4798      	blx	r3
  2e3db2:	6823      	ldr	r3, [r4, #0]
  2e3db4:	2201      	movs	r2, #1
  2e3db6:	2101      	movs	r1, #1
  2e3db8:	59d8      	ldr	r0, [r3, r7]
  2e3dba:	f7d2 fdbf 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2e3dbe:	6823      	ldr	r3, [r4, #0]
  2e3dc0:	1c30      	adds	r0, r6, #0
  2e3dc2:	59d9      	ldr	r1, [r3, r7]
  2e3dc4:	680b      	ldr	r3, [r1, #0]
  2e3dc6:	6ddb      	ldr	r3, [r3, #92]
  2e3dc8:	4798      	blx	r3
  2e3dca:	464b      	mov	r3, r9
  2e3dcc:	6818      	ldr	r0, [r3, #0]
  2e3dce:	6831      	ldr	r1, [r6, #0]
  2e3dd0:	f79a ed68 	blx	27e8a4 <_stack+0x1fe8a4>
  2e3dd4:	464a      	mov	r2, r9
  2e3dd6:	1c07      	adds	r7, r0, #0
  2e3dd8:	6871      	ldr	r1, [r6, #4]
  2e3dda:	6850      	ldr	r0, [r2, #4]
  2e3ddc:	f79a ed62 	blx	27e8a4 <_stack+0x1fe8a4>
  2e3de0:	464b      	mov	r3, r9
  2e3de2:	4680      	mov	r8, r0
  2e3de4:	68b1      	ldr	r1, [r6, #8]
  2e3de6:	6898      	ldr	r0, [r3, #8]
  2e3de8:	f79a ed5c 	blx	27e8a4 <_stack+0x1fe8a4>
  2e3dec:	1c39      	adds	r1, r7, #0
  2e3dee:	4682      	mov	sl, r0
  2e3df0:	1c38      	adds	r0, r7, #0
  2e3df2:	f79b e9cc 	blx	27f18c <_stack+0x1ff18c>
  2e3df6:	4641      	mov	r1, r8
  2e3df8:	1c07      	adds	r7, r0, #0
  2e3dfa:	4640      	mov	r0, r8
  2e3dfc:	f79b e9c6 	blx	27f18c <_stack+0x1ff18c>
  2e3e00:	1c01      	adds	r1, r0, #0
  2e3e02:	1c38      	adds	r0, r7, #0
  2e3e04:	f79b e8ea 	blx	27efdc <_stack+0x1fefdc>
  2e3e08:	4651      	mov	r1, sl
  2e3e0a:	1c07      	adds	r7, r0, #0
  2e3e0c:	4650      	mov	r0, sl
  2e3e0e:	f79b e9be 	blx	27f18c <_stack+0x1ff18c>
  2e3e12:	1c01      	adds	r1, r0, #0
  2e3e14:	1c38      	adds	r0, r7, #0
  2e3e16:	f79b e8e2 	blx	27efdc <_stack+0x1fefdc>
  2e3e1a:	1c07      	adds	r7, r0, #0
  2e3e1c:	1c39      	adds	r1, r7, #0
  2e3e1e:	4658      	mov	r0, fp
  2e3e20:	f79a ed0a 	blx	27e838 <_stack+0x1fe838>
  2e3e24:	2800      	cmp	r0, #0
  2e3e26:	d001      	beq.n	2e3e2c <_ZN11SideMission17enableCheckpointsERSt6vectorIP10CheckpointSaIS2_EEN6glitch4core8vector3dIfEE+0x138>
  2e3e28:	46bb      	mov	fp, r7
  2e3e2a:	9501      	str	r5, [sp, #4]
  2e3e2c:	6822      	ldr	r2, [r4, #0]
  2e3e2e:	6863      	ldr	r3, [r4, #4]
  2e3e30:	3501      	adds	r5, #1
  2e3e32:	1c2f      	adds	r7, r5, #0
  2e3e34:	1a9b      	subs	r3, r3, r2
  2e3e36:	109b      	asrs	r3, r3, #2
  2e3e38:	4690      	mov	r8, r2
  2e3e3a:	42ab      	cmp	r3, r5
  2e3e3c:	d8b2      	bhi.n	2e3da4 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10CheckpointSaIS2_EEN6glitch4core8vector3dIfEE+0xb0>
  2e3e3e:	9a01      	ldr	r2, [sp, #4]
  2e3e40:	0093      	lsls	r3, r2, #2
  2e3e42:	4642      	mov	r2, r8
  2e3e44:	b009      	add	sp, #36
  2e3e46:	58d0      	ldr	r0, [r2, r3]
  2e3e48:	bc3c      	pop	{r2, r3, r4, r5}
  2e3e4a:	4690      	mov	r8, r2
  2e3e4c:	4699      	mov	r9, r3
  2e3e4e:	46a2      	mov	sl, r4
  2e3e50:	46ab      	mov	fp, r5
  2e3e52:	bdf0      	pop	{r4, r5, r6, r7, pc}
