/* _ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE
 * SideMission::getCheckpoints(int, std::vector<Checkpoint*, std::allocator<Checkpoint*> >&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69600
 * Address: 0x002e3f39  Size: 0xe4
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:SideMission
 * Source file candidate: SideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69600
 * Status: analysis listing
 */

002e3f38 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE>:
  2e3f38:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e3f3a:	465f      	mov	r7, fp
  2e3f3c:	4656      	mov	r6, sl
  2e3f3e:	464d      	mov	r5, r9
  2e3f40:	4644      	mov	r4, r8
  2e3f42:	b4f0      	push	{r4, r5, r6, r7}
  2e3f44:	4e32      	ldr	r6, [pc, #200]	(2e4010 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0xd8>)
  2e3f46:	4b33      	ldr	r3, [pc, #204]	(2e4014 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0xdc>)
  2e3f48:	4682      	mov	sl, r0
  2e3f4a:	447e      	add	r6, pc
  2e3f4c:	58f3      	ldr	r3, [r6, r3]
  2e3f4e:	1c0d      	adds	r5, r1, #0
  2e3f50:	b085      	sub	sp, #20
  2e3f52:	6818      	ldr	r0, [r3, #0]
  2e3f54:	2102      	movs	r1, #2
  2e3f56:	f7b9 fd83 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  2e3f5a:	1e04      	subs	r4, r0, #0
  2e3f5c:	d021      	beq.n	2e3fa2 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x6a>
  2e3f5e:	4b2e      	ldr	r3, [pc, #184]	(2e4018 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0xe0>)
  2e3f60:	2208      	movs	r2, #8
  2e3f62:	1952      	adds	r2, r2, r5
  2e3f64:	58f6      	ldr	r6, [r6, r3]
  2e3f66:	466b      	mov	r3, sp
  2e3f68:	330c      	adds	r3, #12
  2e3f6a:	4691      	mov	r9, r2
  2e3f6c:	2724      	movs	r7, #36
  2e3f6e:	9301      	str	r3, [sp, #4]
  2e3f70:	e002      	b.n	2e3f78 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x40>
  2e3f72:	68e4      	ldr	r4, [r4, #12]
  2e3f74:	2c00      	cmp	r4, #0
  2e3f76:	d014      	beq.n	2e3fa2 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x6a>
  2e3f78:	5de3      	ldrb	r3, [r4, r7]
  2e3f7a:	56f3      	ldrsb	r3, [r6, r3]
  2e3f7c:	2b09      	cmp	r3, #9
  2e3f7e:	d1f8      	bne.n	2e3f72 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x3a>
  2e3f80:	1c20      	adds	r0, r4, #0
  2e3f82:	f7bd fe8d 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2e3f86:	4550      	cmp	r0, sl
  2e3f88:	d1f3      	bne.n	2e3f72 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x3a>
  2e3f8a:	686a      	ldr	r2, [r5, #4]
  2e3f8c:	68ab      	ldr	r3, [r5, #8]
  2e3f8e:	4690      	mov	r8, r2
  2e3f90:	4598      	cmp	r8, r3
  2e3f92:	d00d      	beq.n	2e3fb0 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x78>
  2e3f94:	6014      	str	r4, [r2, #0]
  2e3f96:	686b      	ldr	r3, [r5, #4]
  2e3f98:	3304      	adds	r3, #4
  2e3f9a:	606b      	str	r3, [r5, #4]
  2e3f9c:	68e4      	ldr	r4, [r4, #12]
  2e3f9e:	2c00      	cmp	r4, #0
  2e3fa0:	d1ea      	bne.n	2e3f78 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x40>
  2e3fa2:	b005      	add	sp, #20
  2e3fa4:	bc3c      	pop	{r2, r3, r4, r5}
  2e3fa6:	4690      	mov	r8, r2
  2e3fa8:	4699      	mov	r9, r3
  2e3faa:	46a2      	mov	sl, r4
  2e3fac:	46ab      	mov	fp, r5
  2e3fae:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e3fb0:	682b      	ldr	r3, [r5, #0]
  2e3fb2:	2101      	movs	r1, #1
  2e3fb4:	1ad3      	subs	r3, r2, r3
  2e3fb6:	109b      	asrs	r3, r3, #2
  2e3fb8:	2b00      	cmp	r3, #0
  2e3fba:	d121      	bne.n	2e4000 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0xc8>
  2e3fbc:	18c9      	adds	r1, r1, r3
  2e3fbe:	4648      	mov	r0, r9
  2e3fc0:	9a01      	ldr	r2, [sp, #4]
  2e3fc2:	9103      	str	r1, [sp, #12]
  2e3fc4:	f7ff ff64 	bl	2e3e90 <_ZNSaIP10CheckpointE8allocateEjRj>
  2e3fc8:	6829      	ldr	r1, [r5, #0]
  2e3fca:	4643      	mov	r3, r8
  2e3fcc:	4683      	mov	fp, r0
  2e3fce:	1a5b      	subs	r3, r3, r1
  2e3fd0:	4698      	mov	r8, r3
  2e3fd2:	2b00      	cmp	r3, #0
  2e3fd4:	d116      	bne.n	2e4004 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0xcc>
  2e3fd6:	1c02      	adds	r2, r0, #0
  2e3fd8:	3204      	adds	r2, #4
  2e3fda:	4690      	mov	r8, r2
  2e3fdc:	3a04      	subs	r2, #4
  2e3fde:	c210      	stmia	r2!, {r4}
  2e3fe0:	6829      	ldr	r1, [r5, #0]
  2e3fe2:	68aa      	ldr	r2, [r5, #8]
  2e3fe4:	4648      	mov	r0, r9
  2e3fe6:	1a52      	subs	r2, r2, r1
  2e3fe8:	1092      	asrs	r2, r2, #2
  2e3fea:	f7ff f91d 	bl	2e3228 <_ZNSaIP10CheckpointE10deallocateEPS0_j>
  2e3fee:	9b03      	ldr	r3, [sp, #12]
  2e3ff0:	465a      	mov	r2, fp
  2e3ff2:	602a      	str	r2, [r5, #0]
  2e3ff4:	009b      	lsls	r3, r3, #2
  2e3ff6:	445b      	add	r3, fp
  2e3ff8:	4642      	mov	r2, r8
  2e3ffa:	606a      	str	r2, [r5, #4]
  2e3ffc:	60ab      	str	r3, [r5, #8]
  2e3ffe:	e7b8      	b.n	2e3f72 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x3a>
  2e4000:	1c19      	adds	r1, r3, #0
  2e4002:	e7db      	b.n	2e3fbc <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x84>
  2e4004:	1c1a      	adds	r2, r3, #0
  2e4006:	f79a ea98 	blx	27e538 <_stack+0x1fe538>
  2e400a:	4440      	add	r0, r8
  2e400c:	e7e3      	b.n	2e3fd6 <_ZN11SideMission14getCheckpointsEiRSt6vectorIP10CheckpointSaIS2_EE+0x9e>
  2e400e:	46c0      	nop			(mov r8, r8)
  2e4010:	0038fc3a 	.word	0x0038fc3a
  2e4014:	000021ac 	.word	0x000021ac
  2e4018:	000005a4 	.word	0x000005a4
