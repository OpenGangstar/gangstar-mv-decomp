/* _ZN9Character11cleanPhysicEv
 * Character::cleanPhysic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71625
 * Address: 0x00310ec1  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71625
 * Status: analysis listing
 */

00310ec0 <_ZN9Character11cleanPhysicEv>:
  310ec0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  310ec2:	4657      	mov	r7, sl
  310ec4:	4646      	mov	r6, r8
  310ec6:	b4c0      	push	{r6, r7}
  310ec8:	1c04      	adds	r4, r0, #0
  310eca:	4d1e      	ldr	r5, [pc, #120]	(310f44 <_ZN9Character11cleanPhysicEv+0x84>)
  310ecc:	f7ff fe5e 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  310ed0:	69a0      	ldr	r0, [r4, #24]
  310ed2:	447d      	add	r5, pc
  310ed4:	2800      	cmp	r0, #0
  310ed6:	d001      	beq.n	310edc <_ZN9Character11cleanPhysicEv+0x1c>
  310ed8:	f792 fb7c 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  310edc:	1c20      	adds	r0, r4, #0
  310ede:	f7fb fab7 	bl	30c450 <_ZNK9Character8isPlayerEv>
  310ee2:	4680      	mov	r8, r0
  310ee4:	2800      	cmp	r0, #0
  310ee6:	d128      	bne.n	310f3a <_ZN9Character11cleanPhysicEv+0x7a>
  310ee8:	27aa      	movs	r7, #170
  310eea:	00ff      	lsls	r7, r7, #3
  310eec:	59e1      	ldr	r1, [r4, r7]
  310eee:	2900      	cmp	r1, #0
  310ef0:	d018      	beq.n	310f24 <_ZN9Character11cleanPhysicEv+0x64>
  310ef2:	2290      	movs	r2, #144
  310ef4:	588e      	ldr	r6, [r1, r2]
  310ef6:	4692      	mov	sl, r2
  310ef8:	2e00      	cmp	r6, #0
  310efa:	d00a      	beq.n	310f12 <_ZN9Character11cleanPhysicEv+0x52>
  310efc:	1c30      	adds	r0, r6, #0
  310efe:	f77d fc49 	bl	28e794 <_ZN13Box2DUserInfoD1Ev>
  310f02:	1c30      	adds	r0, r6, #0
  310f04:	f77e fb58 	bl	28f5b8 <_ZN13Box2DUserInfo4FreeEPv>
  310f08:	59e3      	ldr	r3, [r4, r7]
  310f0a:	4651      	mov	r1, sl
  310f0c:	4642      	mov	r2, r8
  310f0e:	505a      	str	r2, [r3, r1]
  310f10:	59e1      	ldr	r1, [r4, r7]
  310f12:	4b0d      	ldr	r3, [pc, #52]	(310f48 <_ZN9Character11cleanPhysicEv+0x88>)
  310f14:	58eb      	ldr	r3, [r5, r3]
  310f16:	6818      	ldr	r0, [r3, #0]
  310f18:	f25b fe22 	bl	56cb60 <_ZN7b2World11DestroyBodyEP6b2Body>
  310f1c:	23aa      	movs	r3, #170
  310f1e:	00db      	lsls	r3, r3, #3
  310f20:	2200      	movs	r2, #0
  310f22:	50e2      	str	r2, [r4, r3]
  310f24:	69a5      	ldr	r5, [r4, #24]
  310f26:	2d00      	cmp	r5, #0
  310f28:	d007      	beq.n	310f3a <_ZN9Character11cleanPhysicEv+0x7a>
  310f2a:	1c28      	adds	r0, r5, #0
  310f2c:	f79b f9e6 	bl	2ac2fc <_ZN16PhysicAttributesD1Ev>
  310f30:	1c28      	adds	r0, r5, #0
  310f32:	f770 fa77 	bl	281424 <_ZdlPv>
  310f36:	2300      	movs	r3, #0
  310f38:	61a3      	str	r3, [r4, #24]
  310f3a:	bc0c      	pop	{r2, r3}
  310f3c:	4690      	mov	r8, r2
  310f3e:	469a      	mov	sl, r3
  310f40:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  310f42:	46c0      	nop			(mov r8, r8)
  310f44:	00362cb2 	.word	0x00362cb2
  310f48:	000012ac 	.word	0x000012ac
