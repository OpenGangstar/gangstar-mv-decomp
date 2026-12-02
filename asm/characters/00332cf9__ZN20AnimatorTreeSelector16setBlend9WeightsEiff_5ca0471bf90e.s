/* _ZN20AnimatorTreeSelector16setBlend9WeightsEiff
 * AnimatorTreeSelector::setBlend9Weights(int, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56122
 * Address: 0x00332cf9  Size: 0x2b4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56122
 * Status: analysis listing
 */

00332cf8 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff>:
  332cf8:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  332cfa:	465f      	mov	r7, fp
  332cfc:	4656      	mov	r6, sl
  332cfe:	464d      	mov	r5, r9
  332d00:	4644      	mov	r4, r8
  332d02:	b4f0      	push	{r4, r5, r6, r7}
  332d04:	1c1d      	adds	r5, r3, #0
  332d06:	1e4b      	subs	r3, r1, #1
  332d08:	1c04      	adds	r4, r0, #0
  332d0a:	1c0f      	adds	r7, r1, #0
  332d0c:	469b      	mov	fp, r3
  332d0e:	1c10      	adds	r0, r2, #0
  332d10:	1dcb      	adds	r3, r1, #7
  332d12:	2100      	movs	r1, #0
  332d14:	1c16      	adds	r6, r2, #0
  332d16:	4699      	mov	r9, r3
  332d18:	f74b ef62 	blx	27ebe0 <_stack+0x1febe0>
  332d1c:	2800      	cmp	r0, #0
  332d1e:	d143      	bne.n	332da8 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0xb0>
  332d20:	23fe      	movs	r3, #254
  332d22:	059b      	lsls	r3, r3, #22
  332d24:	1c28      	adds	r0, r5, #0
  332d26:	2100      	movs	r1, #0
  332d28:	4698      	mov	r8, r3
  332d2a:	f74b ef5a 	blx	27ebe0 <_stack+0x1febe0>
  332d2e:	2800      	cmp	r0, #0
  332d30:	d142      	bne.n	332db8 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0xc0>
  332d32:	23fe      	movs	r3, #254
  332d34:	059b      	lsls	r3, r3, #22
  332d36:	469a      	mov	sl, r3
  332d38:	4640      	mov	r0, r8
  332d3a:	1c29      	adds	r1, r5, #0
  332d3c:	f74c ea26 	blx	27f18c <_stack+0x1ff18c>
  332d40:	1c31      	adds	r1, r6, #0
  332d42:	4680      	mov	r8, r0
  332d44:	4650      	mov	r0, sl
  332d46:	f74c ea22 	blx	27f18c <_stack+0x1ff18c>
  332d4a:	1c01      	adds	r1, r0, #0
  332d4c:	4640      	mov	r0, r8
  332d4e:	f74b edaa 	blx	27e8a4 <_stack+0x1fe8a4>
  332d52:	2100      	movs	r1, #0
  332d54:	4680      	mov	r8, r0
  332d56:	1c30      	adds	r0, r6, #0
  332d58:	f74b ee10 	blx	27e97c <_stack+0x1fe97c>
  332d5c:	2800      	cmp	r0, #0
  332d5e:	d02e      	beq.n	332dbe <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0xc6>
  332d60:	1d3b      	adds	r3, r7, #4
  332d62:	1c28      	adds	r0, r5, #0
  332d64:	2100      	movs	r1, #0
  332d66:	469a      	mov	sl, r3
  332d68:	f74b ee08 	blx	27e97c <_stack+0x1fe97c>
  332d6c:	2800      	cmp	r0, #0
  332d6e:	d100      	bne.n	332d72 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x7a>
  332d70:	e0b1      	b.n	332ed6 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x1de>
  332d72:	4640      	mov	r0, r8
  332d74:	2100      	movs	r1, #0
  332d76:	3706      	adds	r7, #6
  332d78:	f74b ee00 	blx	27e97c <_stack+0x1fe97c>
  332d7c:	2800      	cmp	r0, #0
  332d7e:	d100      	bne.n	332d82 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x8a>
  332d80:	e0c4      	b.n	332f0c <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x214>
  332d82:	1c3a      	adds	r2, r7, #0
  332d84:	1c20      	adds	r0, r4, #0
  332d86:	2102      	movs	r1, #2
  332d88:	f7ff ff30 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332d8c:	1c20      	adds	r0, r4, #0
  332d8e:	2103      	movs	r1, #3
  332d90:	464a      	mov	r2, r9
  332d92:	f7ff ff2b 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332d96:	4b83      	ldr	r3, [pc, #524]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332d98:	27fe      	movs	r7, #254
  332d9a:	05bf      	lsls	r7, r7, #22
  332d9c:	469a      	mov	sl, r3
  332d9e:	2300      	movs	r3, #0
  332da0:	1c38      	adds	r0, r7, #0
  332da2:	4698      	mov	r8, r3
  332da4:	46bb      	mov	fp, r7
  332da6:	e047      	b.n	332e38 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x140>
  332da8:	4b7e      	ldr	r3, [pc, #504]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332daa:	1c28      	adds	r0, r5, #0
  332dac:	2100      	movs	r1, #0
  332dae:	4698      	mov	r8, r3
  332db0:	f74b ef16 	blx	27ebe0 <_stack+0x1febe0>
  332db4:	2800      	cmp	r0, #0
  332db6:	d0bc      	beq.n	332d32 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x3a>
  332db8:	4b7a      	ldr	r3, [pc, #488]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332dba:	469a      	mov	sl, r3
  332dbc:	e7bc      	b.n	332d38 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x40>
  332dbe:	1c7b      	adds	r3, r7, #1
  332dc0:	1c28      	adds	r0, r5, #0
  332dc2:	2100      	movs	r1, #0
  332dc4:	469a      	mov	sl, r3
  332dc6:	f74b edda 	blx	27e97c <_stack+0x1fe97c>
  332dca:	2800      	cmp	r0, #0
  332dcc:	d01a      	beq.n	332e04 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x10c>
  332dce:	4640      	mov	r0, r8
  332dd0:	2100      	movs	r1, #0
  332dd2:	3703      	adds	r7, #3
  332dd4:	f74b edd2 	blx	27e97c <_stack+0x1fe97c>
  332dd8:	2800      	cmp	r0, #0
  332dda:	d100      	bne.n	332dde <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0xe6>
  332ddc:	e0bc      	b.n	332f58 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x260>
  332dde:	4652      	mov	r2, sl
  332de0:	1c20      	adds	r0, r4, #0
  332de2:	2102      	movs	r1, #2
  332de4:	f7ff ff02 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332de8:	1c20      	adds	r0, r4, #0
  332dea:	1c3a      	adds	r2, r7, #0
  332dec:	2103      	movs	r1, #3
  332dee:	4f6d      	ldr	r7, [pc, #436]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332df0:	f7ff fefc 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332df4:	2380      	movs	r3, #128
  332df6:	061b      	lsls	r3, r3, #24
  332df8:	20fe      	movs	r0, #254
  332dfa:	469a      	mov	sl, r3
  332dfc:	0580      	lsls	r0, r0, #22
  332dfe:	46b8      	mov	r8, r7
  332e00:	46bb      	mov	fp, r7
  332e02:	e019      	b.n	332e38 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x140>
  332e04:	4640      	mov	r0, r8
  332e06:	2100      	movs	r1, #0
  332e08:	3702      	adds	r7, #2
  332e0a:	f74b edb8 	blx	27e97c <_stack+0x1fe97c>
  332e0e:	2800      	cmp	r0, #0
  332e10:	d000      	beq.n	332e14 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x11c>
  332e12:	e0b4      	b.n	332f7e <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x286>
  332e14:	4652      	mov	r2, sl
  332e16:	1c20      	adds	r0, r4, #0
  332e18:	2102      	movs	r1, #2
  332e1a:	f7ff fee7 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332e1e:	1c20      	adds	r0, r4, #0
  332e20:	1c3a      	adds	r2, r7, #0
  332e22:	2103      	movs	r1, #3
  332e24:	f7ff fee2 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332e28:	485e      	ldr	r0, [pc, #376]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332e2a:	2380      	movs	r3, #128
  332e2c:	061b      	lsls	r3, r3, #24
  332e2e:	27fe      	movs	r7, #254
  332e30:	469a      	mov	sl, r3
  332e32:	05bf      	lsls	r7, r7, #22
  332e34:	4680      	mov	r8, r0
  332e36:	4683      	mov	fp, r0
  332e38:	1c31      	adds	r1, r6, #0
  332e3a:	f74c e9a8 	blx	27f18c <_stack+0x1ff18c>
  332e3e:	1c29      	adds	r1, r5, #0
  332e40:	4681      	mov	r9, r0
  332e42:	4640      	mov	r0, r8
  332e44:	f74c e9a2 	blx	27f18c <_stack+0x1ff18c>
  332e48:	1c01      	adds	r1, r0, #0
  332e4a:	4648      	mov	r0, r9
  332e4c:	f74b ed2a 	blx	27e8a4 <_stack+0x1fe8a4>
  332e50:	1c39      	adds	r1, r7, #0
  332e52:	f74c e930 	blx	27f0b4 <_stack+0x1ff0b4>
  332e56:	4954      	ldr	r1, [pc, #336]	(332fa8 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2b0>)
  332e58:	f74c e8c0 	blx	27efdc <_stack+0x1fefdc>
  332e5c:	4651      	mov	r1, sl
  332e5e:	4680      	mov	r8, r0
  332e60:	1c30      	adds	r0, r6, #0
  332e62:	f74c e994 	blx	27f18c <_stack+0x1ff18c>
  332e66:	1c29      	adds	r1, r5, #0
  332e68:	1c06      	adds	r6, r0, #0
  332e6a:	4658      	mov	r0, fp
  332e6c:	f74c e98e 	blx	27f18c <_stack+0x1ff18c>
  332e70:	1c01      	adds	r1, r0, #0
  332e72:	1c30      	adds	r0, r6, #0
  332e74:	f74c e8b2 	blx	27efdc <_stack+0x1fefdc>
  332e78:	1c39      	adds	r1, r7, #0
  332e7a:	f74c e91c 	blx	27f0b4 <_stack+0x1ff0b4>
  332e7e:	494a      	ldr	r1, [pc, #296]	(332fa8 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2b0>)
  332e80:	f74b ed10 	blx	27e8a4 <_stack+0x1fe8a4>
  332e84:	1c05      	adds	r5, r0, #0
  332e86:	1c29      	adds	r1, r5, #0
  332e88:	4640      	mov	r0, r8
  332e8a:	f74c e8a8 	blx	27efdc <_stack+0x1fefdc>
  332e8e:	1c06      	adds	r6, r0, #0
  332e90:	1c33      	adds	r3, r6, #0
  332e92:	1c20      	adds	r0, r4, #0
  332e94:	2200      	movs	r2, #0
  332e96:	2101      	movs	r1, #1
  332e98:	f7ff feb8 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  332e9c:	20fe      	movs	r0, #254
  332e9e:	1c31      	adds	r1, r6, #0
  332ea0:	0580      	lsls	r0, r0, #22
  332ea2:	f74b ed00 	blx	27e8a4 <_stack+0x1fe8a4>
  332ea6:	2101      	movs	r1, #1
  332ea8:	1c03      	adds	r3, r0, #0
  332eaa:	2201      	movs	r2, #1
  332eac:	1c20      	adds	r0, r4, #0
  332eae:	f7ff fead 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  332eb2:	4643      	mov	r3, r8
  332eb4:	1c20      	adds	r0, r4, #0
  332eb6:	2102      	movs	r1, #2
  332eb8:	2200      	movs	r2, #0
  332eba:	f7ff fea7 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  332ebe:	1c2b      	adds	r3, r5, #0
  332ec0:	1c20      	adds	r0, r4, #0
  332ec2:	2102      	movs	r1, #2
  332ec4:	2201      	movs	r2, #1
  332ec6:	f7ff fea1 	bl	332c0c <_ZN20AnimatorTreeSelector16setBlenderWeightEiif>
  332eca:	bc3c      	pop	{r2, r3, r4, r5}
  332ecc:	4690      	mov	r8, r2
  332ece:	4699      	mov	r9, r3
  332ed0:	46a2      	mov	sl, r4
  332ed2:	46ab      	mov	fp, r5
  332ed4:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  332ed6:	4640      	mov	r0, r8
  332ed8:	2100      	movs	r1, #0
  332eda:	3705      	adds	r7, #5
  332edc:	f74b ed4e 	blx	27e97c <_stack+0x1fe97c>
  332ee0:	2800      	cmp	r0, #0
  332ee2:	d026      	beq.n	332f32 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x23a>
  332ee4:	4652      	mov	r2, sl
  332ee6:	1c20      	adds	r0, r4, #0
  332ee8:	2102      	movs	r1, #2
  332eea:	f7ff fe7f 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332eee:	1c20      	adds	r0, r4, #0
  332ef0:	1c3a      	adds	r2, r7, #0
  332ef2:	2103      	movs	r1, #3
  332ef4:	f7ff fe7a 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332ef8:	2380      	movs	r3, #128
  332efa:	061b      	lsls	r3, r3, #24
  332efc:	4f29      	ldr	r7, [pc, #164]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332efe:	469a      	mov	sl, r3
  332f00:	23fe      	movs	r3, #254
  332f02:	059b      	lsls	r3, r3, #22
  332f04:	1c38      	adds	r0, r7, #0
  332f06:	4698      	mov	r8, r3
  332f08:	469b      	mov	fp, r3
  332f0a:	e795      	b.n	332e38 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x140>
  332f0c:	4652      	mov	r2, sl
  332f0e:	1c20      	adds	r0, r4, #0
  332f10:	2102      	movs	r1, #2
  332f12:	f7ff fe6b 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332f16:	1c20      	adds	r0, r4, #0
  332f18:	1c3a      	adds	r2, r7, #0
  332f1a:	2103      	movs	r1, #3
  332f1c:	f7ff fe66 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332f20:	27fe      	movs	r7, #254
  332f22:	2380      	movs	r3, #128
  332f24:	05bf      	lsls	r7, r7, #22
  332f26:	061b      	lsls	r3, r3, #24
  332f28:	469a      	mov	sl, r3
  332f2a:	1c38      	adds	r0, r7, #0
  332f2c:	46b8      	mov	r8, r7
  332f2e:	46bb      	mov	fp, r7
  332f30:	e782      	b.n	332e38 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x140>
  332f32:	1c3a      	adds	r2, r7, #0
  332f34:	1c20      	adds	r0, r4, #0
  332f36:	2102      	movs	r1, #2
  332f38:	f7ff fe58 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332f3c:	1c20      	adds	r0, r4, #0
  332f3e:	465a      	mov	r2, fp
  332f40:	2103      	movs	r1, #3
  332f42:	f7ff fe53 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332f46:	4f17      	ldr	r7, [pc, #92]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332f48:	23fe      	movs	r3, #254
  332f4a:	059b      	lsls	r3, r3, #22
  332f4c:	469a      	mov	sl, r3
  332f4e:	2300      	movs	r3, #0
  332f50:	1c38      	adds	r0, r7, #0
  332f52:	4698      	mov	r8, r3
  332f54:	46d3      	mov	fp, sl
  332f56:	e76f      	b.n	332e38 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x140>
  332f58:	1c3a      	adds	r2, r7, #0
  332f5a:	1c20      	adds	r0, r4, #0
  332f5c:	2102      	movs	r1, #2
  332f5e:	f7ff fe45 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332f62:	1c20      	adds	r0, r4, #0
  332f64:	2103      	movs	r1, #3
  332f66:	464a      	mov	r2, r9
  332f68:	f7ff fe40 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332f6c:	4b0d      	ldr	r3, [pc, #52]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332f6e:	20fe      	movs	r0, #254
  332f70:	0580      	lsls	r0, r0, #22
  332f72:	469a      	mov	sl, r3
  332f74:	1c1f      	adds	r7, r3, #0
  332f76:	2300      	movs	r3, #0
  332f78:	4698      	mov	r8, r3
  332f7a:	46d3      	mov	fp, sl
  332f7c:	e75c      	b.n	332e38 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x140>
  332f7e:	1c3a      	adds	r2, r7, #0
  332f80:	1c20      	adds	r0, r4, #0
  332f82:	2102      	movs	r1, #2
  332f84:	f7ff fe32 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332f88:	1c20      	adds	r0, r4, #0
  332f8a:	465a      	mov	r2, fp
  332f8c:	2103      	movs	r1, #3
  332f8e:	f7ff fe2d 	bl	332bec <_ZN20AnimatorTreeSelector15setAnimatorClipEii>
  332f92:	23fe      	movs	r3, #254
  332f94:	4803      	ldr	r0, [pc, #12]	(332fa4 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x2ac>)
  332f96:	059b      	lsls	r3, r3, #22
  332f98:	469a      	mov	sl, r3
  332f9a:	1c1f      	adds	r7, r3, #0
  332f9c:	2300      	movs	r3, #0
  332f9e:	4698      	mov	r8, r3
  332fa0:	4683      	mov	fp, r0
  332fa2:	e749      	b.n	332e38 <_ZN20AnimatorTreeSelector16setBlend9WeightsEiff+0x140>
  332fa4:	bf800000 	.word	0xbf800000
  332fa8:	3c23d70a 	.word	0x3c23d70a
