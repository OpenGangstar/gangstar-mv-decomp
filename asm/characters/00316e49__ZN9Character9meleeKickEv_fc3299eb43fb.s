/* _ZN9Character9meleeKickEv
 * Character::meleeKick()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46150
 * Address: 0x00316e49  Size: 0x204
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46150
 * Status: analysis listing
 */

00316e48 <_ZN9Character9meleeKickEv>:
  316e48:	b5f0      	push	{r4, r5, r6, r7, lr}
  316e4a:	4647      	mov	r7, r8
  316e4c:	b480      	push	{r7}
  316e4e:	6802      	ldr	r2, [r0, #0]
  316e50:	4d76      	ldr	r5, [pc, #472]	(31702c <_ZN9Character9meleeKickEv+0x1e4>)
  316e52:	2388      	movs	r3, #136
  316e54:	005b      	lsls	r3, r3, #1
  316e56:	b094      	sub	sp, #80
  316e58:	58d3      	ldr	r3, [r2, r3]
  316e5a:	447d      	add	r5, pc
  316e5c:	1c04      	adds	r4, r0, #0
  316e5e:	4798      	blx	r3
  316e60:	2800      	cmp	r0, #0
  316e62:	d00e      	beq.n	316e82 <_ZN9Character9meleeKickEv+0x3a>
  316e64:	4b72      	ldr	r3, [pc, #456]	(317030 <_ZN9Character9meleeKickEv+0x1e8>)
  316e66:	2100      	movs	r1, #0
  316e68:	2201      	movs	r2, #1
  316e6a:	50e1      	str	r1, [r4, r3]
  316e6c:	2387      	movs	r3, #135
  316e6e:	00db      	lsls	r3, r3, #3
  316e70:	4252      	negs	r2, r2
  316e72:	50e2      	str	r2, [r4, r3]
  316e74:	2386      	movs	r3, #134
  316e76:	00db      	lsls	r3, r3, #3
  316e78:	54e1      	strb	r1, [r4, r3]
  316e7a:	b014      	add	sp, #80
  316e7c:	bc04      	pop	{r2}
  316e7e:	4690      	mov	r8, r2
  316e80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  316e82:	1c20      	adds	r0, r4, #0
  316e84:	f7f5 faf4 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  316e88:	2800      	cmp	r0, #0
  316e8a:	d179      	bne.n	316f80 <_ZN9Character9meleeKickEv+0x138>
  316e8c:	1c26      	adds	r6, r4, #0
  316e8e:	362c      	adds	r6, #44
  316e90:	1c30      	adds	r0, r6, #0
  316e92:	2167      	movs	r1, #103
  316e94:	f01e fbc0 	bl	335618 <_ZNK17CharacterAnimator22isCurrentMainAnimationEi>
  316e98:	2800      	cmp	r0, #0
  316e9a:	d16a      	bne.n	316f72 <_ZN9Character9meleeKickEv+0x12a>
  316e9c:	f788 f9d6 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  316ea0:	4680      	mov	r8, r0
  316ea2:	f768 e992 	blx	27f1c8 <_stack+0x1ff1c8>
  316ea6:	0fc3      	lsrs	r3, r0, #31
  316ea8:	18c0      	adds	r0, r0, r3
  316eaa:	2701      	movs	r7, #1
  316eac:	4038      	ands	r0, r7
  316eae:	1ac3      	subs	r3, r0, r3
  316eb0:	3326      	adds	r3, #38
  316eb2:	1c31      	adds	r1, r6, #0
  316eb4:	2267      	movs	r2, #103
  316eb6:	9300      	str	r3, [sp, #0]
  316eb8:	4640      	mov	r0, r8
  316eba:	1c33      	adds	r3, r6, #0
  316ebc:	f018 ffbc 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  316ec0:	f788 f9c4 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  316ec4:	1c31      	adds	r1, r6, #0
  316ec6:	2267      	movs	r2, #103
  316ec8:	f018 ff9a 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  316ecc:	2800      	cmp	r0, #0
  316ece:	ddd4      	ble.n	316e7a <_ZN9Character9meleeKickEv+0x32>
  316ed0:	217d      	movs	r1, #125
  316ed2:	9101      	str	r1, [sp, #4]
  316ed4:	4957      	ldr	r1, [pc, #348]	(317034 <_ZN9Character9meleeKickEv+0x1ec>)
  316ed6:	6822      	ldr	r2, [r4, #0]
  316ed8:	23c4      	movs	r3, #196
  316eda:	5869      	ldr	r1, [r5, r1]
  316edc:	005b      	lsls	r3, r3, #1
  316ede:	9700      	str	r7, [sp, #0]
  316ee0:	9102      	str	r1, [sp, #8]
  316ee2:	58d6      	ldr	r6, [r2, r3]
  316ee4:	22fe      	movs	r2, #254
  316ee6:	2167      	movs	r1, #103
  316ee8:	0592      	lsls	r2, r2, #22
  316eea:	2300      	movs	r3, #0
  316eec:	1c20      	adds	r0, r4, #0
  316eee:	47b0      	blx	r6
  316ef0:	f76b fa8a 	bl	282408 <_ZN11Application11GetInstanceEv>
  316ef4:	4b50      	ldr	r3, [pc, #320]	(317038 <_ZN9Character9meleeKickEv+0x1f0>)
  316ef6:	58c3      	ldr	r3, [r0, r3]
  316ef8:	6a18      	ldr	r0, [r3, #32]
  316efa:	6803      	ldr	r3, [r0, #0]
  316efc:	691b      	ldr	r3, [r3, #16]
  316efe:	4798      	blx	r3
  316f00:	23fa      	movs	r3, #250
  316f02:	00db      	lsls	r3, r3, #3
  316f04:	18c0      	adds	r0, r0, r3
  316f06:	3b4d      	subs	r3, #77
  316f08:	3bff      	subs	r3, #255
  316f0a:	50e0      	str	r0, [r4, r3]
  316f0c:	1c20      	adds	r0, r4, #0
  316f0e:	f7ff ff2f 	bl	316d70 <_ZNK9Character14isInMeleeRangeEv>
  316f12:	2800      	cmp	r0, #0
  316f14:	d03e      	beq.n	316f94 <_ZN9Character9meleeKickEv+0x14c>
  316f16:	2687      	movs	r6, #135
  316f18:	00f6      	lsls	r6, r6, #3
  316f1a:	f7f6 fcad 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  316f1e:	59a2      	ldr	r2, [r4, r6]
  316f20:	1c21      	adds	r1, r4, #0
  316f22:	f054 fe29 	bl	36bb78 <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri>
  316f26:	f7f6 fca7 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  316f2a:	59a2      	ldr	r2, [r4, r6]
  316f2c:	4e43      	ldr	r6, [pc, #268]	(31703c <_ZN9Character9meleeKickEv+0x1f4>)
  316f2e:	1c21      	adds	r1, r4, #0
  316f30:	f055 ff3a 	bl	36cda8 <_ZNK19CharacterSFXManager18playMeleeAttackSFXEP9Characteri>
  316f34:	59a1      	ldr	r1, [r4, r6]
  316f36:	af11      	add	r7, sp, #68
  316f38:	1c38      	adds	r0, r7, #0
  316f3a:	680b      	ldr	r3, [r1, #0]
  316f3c:	6ddb      	ldr	r3, [r3, #92]
  316f3e:	4798      	blx	r3
  316f40:	1c20      	adds	r0, r4, #0
  316f42:	2200      	movs	r2, #0
  316f44:	1c39      	adds	r1, r7, #0
  316f46:	f7f6 fa25 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  316f4a:	4b3d      	ldr	r3, [pc, #244]	(317040 <_ZN9Character9meleeKickEv+0x1f8>)
  316f4c:	59a0      	ldr	r0, [r4, r6]
  316f4e:	58ea      	ldr	r2, [r5, r3]
  316f50:	2324      	movs	r3, #36
  316f52:	5cc3      	ldrb	r3, [r0, r3]
  316f54:	5cd3      	ldrb	r3, [r2, r3]
  316f56:	061b      	lsls	r3, r3, #24
  316f58:	161b      	asrs	r3, r3, #24
  316f5a:	2b08      	cmp	r3, #8
  316f5c:	d023      	beq.n	316fa6 <_ZN9Character9meleeKickEv+0x15e>
  316f5e:	2b0b      	cmp	r3, #11
  316f60:	d021      	beq.n	316fa6 <_ZN9Character9meleeKickEv+0x15e>
  316f62:	6802      	ldr	r2, [r0, #0]
  316f64:	23b8      	movs	r3, #184
  316f66:	210a      	movs	r1, #10
  316f68:	58d5      	ldr	r5, [r2, r3]
  316f6a:	2201      	movs	r2, #1
  316f6c:	1c23      	adds	r3, r4, #0
  316f6e:	47a8      	blx	r5
  316f70:	e783      	b.n	316e7a <_ZN9Character9meleeKickEv+0x32>
  316f72:	1c30      	adds	r0, r6, #0
  316f74:	f01d fe28 	bl	334bc8 <_ZNK17CharacterAnimator20isMainAnimationEndedEv>
  316f78:	2800      	cmp	r0, #0
  316f7a:	d100      	bne.n	316f7e <_ZN9Character9meleeKickEv+0x136>
  316f7c:	e77d      	b.n	316e7a <_ZN9Character9meleeKickEv+0x32>
  316f7e:	e78d      	b.n	316e9c <_ZN9Character9meleeKickEv+0x54>
  316f80:	f76b fa42 	bl	282408 <_ZN11Application11GetInstanceEv>
  316f84:	4b2f      	ldr	r3, [pc, #188]	(317044 <_ZN9Character9meleeKickEv+0x1fc>)
  316f86:	58c0      	ldr	r0, [r0, r3]
  316f88:	f7aa f8d2 	bl	2c1130 <_ZNK15CControlManager8isLockedEv>
  316f8c:	2800      	cmp	r0, #0
  316f8e:	d100      	bne.n	316f92 <_ZN9Character9meleeKickEv+0x14a>
  316f90:	e77c      	b.n	316e8c <_ZN9Character9meleeKickEv+0x44>
  316f92:	e767      	b.n	316e64 <_ZN9Character9meleeKickEv+0x1c>
  316f94:	f7f6 fc70 	bl	30d878 <_ZN19CharacterSFXManager11getInstanceEv>
  316f98:	2387      	movs	r3, #135
  316f9a:	00db      	lsls	r3, r3, #3
  316f9c:	58e2      	ldr	r2, [r4, r3]
  316f9e:	1c21      	adds	r1, r4, #0
  316fa0:	f054 fdea 	bl	36bb78 <_ZNK19CharacterSFXManager17playMeleeWooshSFXEP9Characteri>
  316fa4:	e769      	b.n	316e7a <_ZN9Character9meleeKickEv+0x32>
  316fa6:	f7f7 f8eb 	bl	30e180 <_ZN9Character11meleeKickedEv>
  316faa:	1c20      	adds	r0, r4, #0
  316fac:	f7f5 fa60 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  316fb0:	2800      	cmp	r0, #0
  316fb2:	d102      	bne.n	316fba <_ZN9Character9meleeKickEv+0x172>
  316fb4:	4b21      	ldr	r3, [pc, #132]	(31703c <_ZN9Character9meleeKickEv+0x1f4>)
  316fb6:	58e0      	ldr	r0, [r4, r3]
  316fb8:	e7d3      	b.n	316f62 <_ZN9Character9meleeKickEv+0x11a>
  316fba:	6823      	ldr	r3, [r4, #0]
  316fbc:	4f1f      	ldr	r7, [pc, #124]	(31703c <_ZN9Character9meleeKickEv+0x1f4>)
  316fbe:	ae0e      	add	r6, sp, #56
  316fc0:	1c30      	adds	r0, r6, #0
  316fc2:	6ddb      	ldr	r3, [r3, #92]
  316fc4:	1c21      	adds	r1, r4, #0
  316fc6:	4798      	blx	r3
  316fc8:	59e1      	ldr	r1, [r4, r7]
  316fca:	ad0b      	add	r5, sp, #44
  316fcc:	1c28      	adds	r0, r5, #0
  316fce:	680b      	ldr	r3, [r1, #0]
  316fd0:	6ddb      	ldr	r3, [r3, #92]
  316fd2:	4798      	blx	r3
  316fd4:	6869      	ldr	r1, [r5, #4]
  316fd6:	6870      	ldr	r0, [r6, #4]
  316fd8:	f767 ec64 	blx	27e8a4 <_stack+0x1fe8a4>
  316fdc:	68a9      	ldr	r1, [r5, #8]
  316fde:	4680      	mov	r8, r0
  316fe0:	68b0      	ldr	r0, [r6, #8]
  316fe2:	f767 ec60 	blx	27e8a4 <_stack+0x1fe8a4>
  316fe6:	990b      	ldr	r1, [sp, #44]
  316fe8:	1c06      	adds	r6, r0, #0
  316fea:	980e      	ldr	r0, [sp, #56]
  316fec:	f767 ec5a 	blx	27e8a4 <_stack+0x1fe8a4>
  316ff0:	ad08      	add	r5, sp, #32
  316ff2:	4643      	mov	r3, r8
  316ff4:	606b      	str	r3, [r5, #4]
  316ff6:	60ae      	str	r6, [r5, #8]
  316ff8:	9008      	str	r0, [sp, #32]
  316ffa:	1c28      	adds	r0, r5, #0
  316ffc:	f778 ff3c 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  317000:	6823      	ldr	r3, [r4, #0]
  317002:	ad05      	add	r5, sp, #20
  317004:	1c28      	adds	r0, r5, #0
  317006:	6e9b      	ldr	r3, [r3, #104]
  317008:	1c21      	adds	r1, r4, #0
  31700a:	4798      	blx	r3
  31700c:	23aa      	movs	r3, #170
  31700e:	00db      	lsls	r3, r3, #3
  317010:	6868      	ldr	r0, [r5, #4]
  317012:	490d      	ldr	r1, [pc, #52]	(317048 <_ZN9Character9meleeKickEv+0x200>)
  317014:	58e5      	ldr	r5, [r4, r3]
  317016:	f768 e8ba 	blx	27f18c <_stack+0x1ff18c>
  31701a:	9e05      	ldr	r6, [sp, #20]
  31701c:	490a      	ldr	r1, [pc, #40]	(317048 <_ZN9Character9meleeKickEv+0x200>)
  31701e:	6468      	str	r0, [r5, #68]
  317020:	1c30      	adds	r0, r6, #0
  317022:	f768 e8b4 	blx	27f18c <_stack+0x1ff18c>
  317026:	6428      	str	r0, [r5, #64]
  317028:	59e0      	ldr	r0, [r4, r7]
  31702a:	e79a      	b.n	316f62 <_ZN9Character9meleeKickEv+0x11a>
  31702c:	0035cd2a 	.word	0x0035cd2a
  317030:	00000434 	.word	0x00000434
  317034:	00001c9c 	.word	0x00001c9c
  317038:	000179bc 	.word	0x000179bc
  31703c:	0000064c 	.word	0x0000064c
  317040:	000005a4 	.word	0x000005a4
  317044:	000179e4 	.word	0x000179e4
  317048:	447a0000 	.word	0x447a0000
