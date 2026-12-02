/* _ZN7Grenade6UpdateEi
 * Grenade::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50331
 * Address: 0x002c3d0d  Size: 0x1b0
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50331
 * Status: analysis listing
 */

002c3d0c <_ZN7Grenade6UpdateEi>:
  2c3d0c:	b5f0      	push	{r4, r5, r6, r7, lr}
  2c3d0e:	465f      	mov	r7, fp
  2c3d10:	4656      	mov	r6, sl
  2c3d12:	464d      	mov	r5, r9
  2c3d14:	4644      	mov	r4, r8
  2c3d16:	b4f0      	push	{r4, r5, r6, r7}
  2c3d18:	6ac5      	ldr	r5, [r0, #44]
  2c3d1a:	b091      	sub	sp, #68
  2c3d1c:	1c04      	adds	r4, r0, #0
  2c3d1e:	1c0e      	adds	r6, r1, #0
  2c3d20:	2d00      	cmp	r5, #0
  2c3d22:	d049      	beq.n	2c3db8 <_ZN7Grenade6UpdateEi+0xac>
  2c3d24:	6d43      	ldr	r3, [r0, #84]
  2c3d26:	27b8      	movs	r7, #184
  2c3d28:	185b      	adds	r3, r3, r1
  2c3d2a:	6543      	str	r3, [r0, #84]
  2c3d2c:	6868      	ldr	r0, [r5, #4]
  2c3d2e:	495f      	ldr	r1, [pc, #380]	(2c3eac <_ZN7Grenade6UpdateEi+0x1a0>)
  2c3d30:	f7bb ea2c 	blx	27f18c <_stack+0x1ff18c>
  2c3d34:	9002      	str	r0, [sp, #8]
  2c3d36:	68a8      	ldr	r0, [r5, #8]
  2c3d38:	495c      	ldr	r1, [pc, #368]	(2c3eac <_ZN7Grenade6UpdateEi+0x1a0>)
  2c3d3a:	f7bb ea28 	blx	27f18c <_stack+0x1ff18c>
  2c3d3e:	9003      	str	r0, [sp, #12]
  2c3d40:	1c30      	adds	r0, r6, #0
  2c3d42:	f7bb e826 	blx	27ed90 <_stack+0x1fed90>
  2c3d46:	25b4      	movs	r5, #180
  2c3d48:	5961      	ldr	r1, [r4, r5]
  2c3d4a:	4680      	mov	r8, r0
  2c3d4c:	f7bb ea1e 	blx	27f18c <_stack+0x1ff18c>
  2c3d50:	59e1      	ldr	r1, [r4, r7]
  2c3d52:	f7bb e944 	blx	27efdc <_stack+0x1fefdc>
  2c3d56:	23bc      	movs	r3, #188
  2c3d58:	58e1      	ldr	r1, [r4, r3]
  2c3d5a:	4682      	mov	sl, r0
  2c3d5c:	51e0      	str	r0, [r4, r7]
  2c3d5e:	4640      	mov	r0, r8
  2c3d60:	f7bb e9a8 	blx	27f0b4 <_stack+0x1ff0b4>
  2c3d64:	1c01      	adds	r1, r0, #0
  2c3d66:	5960      	ldr	r0, [r4, r5]
  2c3d68:	f7ba ed9c 	blx	27e8a4 <_stack+0x1fe8a4>
  2c3d6c:	6823      	ldr	r3, [r4, #0]
  2c3d6e:	5160      	str	r0, [r4, r5]
  2c3d70:	69a0      	ldr	r0, [r4, #24]
  2c3d72:	aa0d      	add	r2, sp, #52
  2c3d74:	4690      	mov	r8, r2
  2c3d76:	4683      	mov	fp, r0
  2c3d78:	6ddb      	ldr	r3, [r3, #92]
  2c3d7a:	1c10      	adds	r0, r2, #0
  2c3d7c:	1c21      	adds	r1, r4, #0
  2c3d7e:	4798      	blx	r3
  2c3d80:	2300      	movs	r3, #0
  2c3d82:	4641      	mov	r1, r8
  2c3d84:	4658      	mov	r0, fp
  2c3d86:	4a4a      	ldr	r2, [pc, #296]	(2c3eb0 <_ZN7Grenade6UpdateEi+0x1a4>)
  2c3d88:	4699      	mov	r9, r3
  2c3d8a:	9300      	str	r3, [sp, #0]
  2c3d8c:	f7ea fe52 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  2c3d90:	1c01      	adds	r1, r0, #0
  2c3d92:	4650      	mov	r0, sl
  2c3d94:	f7ba ed50 	blx	27e838 <_stack+0x1fe838>
  2c3d98:	2800      	cmp	r0, #0
  2c3d9a:	d036      	beq.n	2c3e0a <_ZN7Grenade6UpdateEi+0xfe>
  2c3d9c:	9802      	ldr	r0, [sp, #8]
  2c3d9e:	6823      	ldr	r3, [r4, #0]
  2c3da0:	59e2      	ldr	r2, [r4, r7]
  2c3da2:	a90a      	add	r1, sp, #40
  2c3da4:	6edb      	ldr	r3, [r3, #108]
  2c3da6:	900a      	str	r0, [sp, #40]
  2c3da8:	9803      	ldr	r0, [sp, #12]
  2c3daa:	608a      	str	r2, [r1, #8]
  2c3dac:	6048      	str	r0, [r1, #4]
  2c3dae:	1c20      	adds	r0, r4, #0
  2c3db0:	4798      	blx	r3
  2c3db2:	69a0      	ldr	r0, [r4, #24]
  2c3db4:	f7df fc0e 	bl	2a35d4 <_ZN16PhysicAttributes17ResetPlaneGroundsEv>
  2c3db8:	2561      	movs	r5, #97
  2c3dba:	5d63      	ldrb	r3, [r4, r5]
  2c3dbc:	2b00      	cmp	r3, #0
  2c3dbe:	d005      	beq.n	2c3dcc <_ZN7Grenade6UpdateEi+0xc0>
  2c3dc0:	6d23      	ldr	r3, [r4, #80]
  2c3dc2:	18f6      	adds	r6, r6, r3
  2c3dc4:	6ce3      	ldr	r3, [r4, #76]
  2c3dc6:	6526      	str	r6, [r4, #80]
  2c3dc8:	429e      	cmp	r6, r3
  2c3dca:	da68      	bge.n	2c3e9e <_ZN7Grenade6UpdateEi+0x192>
  2c3dcc:	f7be fb1c 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c3dd0:	4b38      	ldr	r3, [pc, #224]	(2c3eb4 <_ZN7Grenade6UpdateEi+0x1a8>)
  2c3dd2:	58c3      	ldr	r3, [r0, r3]
  2c3dd4:	6a18      	ldr	r0, [r3, #32]
  2c3dd6:	6803      	ldr	r3, [r0, #0]
  2c3dd8:	691b      	ldr	r3, [r3, #16]
  2c3dda:	4798      	blx	r3
  2c3ddc:	6de3      	ldr	r3, [r4, #92]
  2c3dde:	1ac0      	subs	r0, r0, r3
  2c3de0:	6b23      	ldr	r3, [r4, #48]
  2c3de2:	6f1b      	ldr	r3, [r3, #112]
  2c3de4:	4298      	cmp	r0, r3
  2c3de6:	d855      	bhi.n	2c3e94 <_ZN7Grenade6UpdateEi+0x188>
  2c3de8:	2360      	movs	r3, #96
  2c3dea:	5ce2      	ldrb	r2, [r4, r3]
  2c3dec:	2a00      	cmp	r2, #0
  2c3dee:	d005      	beq.n	2c3dfc <_ZN7Grenade6UpdateEi+0xf0>
  2c3df0:	88a1      	ldrh	r1, [r4, #4]
  2c3df2:	2210      	movs	r2, #16
  2c3df4:	430a      	orrs	r2, r1
  2c3df6:	80a2      	strh	r2, [r4, #4]
  2c3df8:	2200      	movs	r2, #0
  2c3dfa:	54e2      	strb	r2, [r4, r3]
  2c3dfc:	b011      	add	sp, #68
  2c3dfe:	bc3c      	pop	{r2, r3, r4, r5}
  2c3e00:	4690      	mov	r8, r2
  2c3e02:	4699      	mov	r9, r3
  2c3e04:	46a2      	mov	sl, r4
  2c3e06:	46ab      	mov	fp, r5
  2c3e08:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2c3e0a:	6823      	ldr	r3, [r4, #0]
  2c3e0c:	1c20      	adds	r0, r4, #0
  2c3e0e:	6fdb      	ldr	r3, [r3, #124]
  2c3e10:	4798      	blx	r3
  2c3e12:	6823      	ldr	r3, [r4, #0]
  2c3e14:	6c42      	ldr	r2, [r0, #68]
  2c3e16:	6c00      	ldr	r0, [r0, #64]
  2c3e18:	6fdb      	ldr	r3, [r3, #124]
  2c3e1a:	4692      	mov	sl, r2
  2c3e1c:	4683      	mov	fp, r0
  2c3e1e:	1c20      	adds	r0, r4, #0
  2c3e20:	4798      	blx	r3
  2c3e22:	6e43      	ldr	r3, [r0, #100]
  2c3e24:	1c20      	adds	r0, r4, #0
  2c3e26:	69df      	ldr	r7, [r3, #28]
  2c3e28:	6823      	ldr	r3, [r4, #0]
  2c3e2a:	6fdb      	ldr	r3, [r3, #124]
  2c3e2c:	4798      	blx	r3
  2c3e2e:	1c39      	adds	r1, r7, #0
  2c3e30:	4680      	mov	r8, r0
  2c3e32:	4650      	mov	r0, sl
  2c3e34:	f7bb e9aa 	blx	27f18c <_stack+0x1ff18c>
  2c3e38:	4643      	mov	r3, r8
  2c3e3a:	6458      	str	r0, [r3, #68]
  2c3e3c:	1c39      	adds	r1, r7, #0
  2c3e3e:	4658      	mov	r0, fp
  2c3e40:	f7bb e9a4 	blx	27f18c <_stack+0x1ff18c>
  2c3e44:	4642      	mov	r2, r8
  2c3e46:	6410      	str	r0, [r2, #64]
  2c3e48:	5961      	ldr	r1, [r4, r5]
  2c3e4a:	4b1b      	ldr	r3, [pc, #108]	(2c3eb8 <_ZN7Grenade6UpdateEi+0x1ac>)
  2c3e4c:	1c38      	adds	r0, r7, #0
  2c3e4e:	4019      	ands	r1, r3
  2c3e50:	f7bb e99c 	blx	27f18c <_stack+0x1ff18c>
  2c3e54:	6823      	ldr	r3, [r4, #0]
  2c3e56:	5160      	str	r0, [r4, r5]
  2c3e58:	69a7      	ldr	r7, [r4, #24]
  2c3e5a:	6ed8      	ldr	r0, [r3, #108]
  2c3e5c:	ad07      	add	r5, sp, #28
  2c3e5e:	1c21      	adds	r1, r4, #0
  2c3e60:	4680      	mov	r8, r0
  2c3e62:	6ddb      	ldr	r3, [r3, #92]
  2c3e64:	1c28      	adds	r0, r5, #0
  2c3e66:	4798      	blx	r3
  2c3e68:	464a      	mov	r2, r9
  2c3e6a:	9200      	str	r2, [sp, #0]
  2c3e6c:	1c29      	adds	r1, r5, #0
  2c3e6e:	1c38      	adds	r0, r7, #0
  2c3e70:	4a0f      	ldr	r2, [pc, #60]	(2c3eb0 <_ZN7Grenade6UpdateEi+0x1a4>)
  2c3e72:	2300      	movs	r3, #0
  2c3e74:	f7ea fdde 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  2c3e78:	9a03      	ldr	r2, [sp, #12]
  2c3e7a:	9b02      	ldr	r3, [sp, #8]
  2c3e7c:	ad04      	add	r5, sp, #16
  2c3e7e:	21fe      	movs	r1, #254
  2c3e80:	606a      	str	r2, [r5, #4]
  2c3e82:	0589      	lsls	r1, r1, #22
  2c3e84:	9304      	str	r3, [sp, #16]
  2c3e86:	f7bb e8aa 	blx	27efdc <_stack+0x1fefdc>
  2c3e8a:	1c29      	adds	r1, r5, #0
  2c3e8c:	60a8      	str	r0, [r5, #8]
  2c3e8e:	1c20      	adds	r0, r4, #0
  2c3e90:	47c0      	blx	r8
  2c3e92:	e78e      	b.n	2c3db2 <_ZN7Grenade6UpdateEi+0xa6>
  2c3e94:	1c20      	adds	r0, r4, #0
  2c3e96:	2101      	movs	r1, #1
  2c3e98:	f7ff fede 	bl	2c3c58 <_ZN7Grenade7explodeEb>
  2c3e9c:	e7a4      	b.n	2c3de8 <_ZN7Grenade6UpdateEi+0xdc>
  2c3e9e:	6b60      	ldr	r0, [r4, #52]
  2c3ea0:	f048 fb58 	bl	30c554 <_ZN9Character17onGrenadeLaunchedEv>
  2c3ea4:	2300      	movs	r3, #0
  2c3ea6:	6523      	str	r3, [r4, #80]
  2c3ea8:	5563      	strb	r3, [r4, r5]
  2c3eaa:	e78f      	b.n	2c3dcc <_ZN7Grenade6UpdateEi+0xc0>
  2c3eac:	42c80000 	.word	0x42c80000
  2c3eb0:	41200000 	.word	0x41200000
  2c3eb4:	000179bc 	.word	0x000179bc
  2c3eb8:	7fffffff 	.word	0x7fffffff
