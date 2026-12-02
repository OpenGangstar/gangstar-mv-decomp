/* _ZNK6Script10findObjectEPKc
 * Script::findObject(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57014
 * Address: 0x002e7e79  Size: 0x1fc
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:Script
 * Source file candidate: Script.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57014
 * Status: analysis listing
 */

002e7e78 <_ZNK6Script10findObjectEPKc>:
  2e7e78:	b570      	push	{r4, r5, r6, lr}
  2e7e7a:	4c6e      	ldr	r4, [pc, #440]	(2e8034 <_ZNK6Script10findObjectEPKc+0x1bc>)
  2e7e7c:	1c0d      	adds	r5, r1, #0
  2e7e7e:	496e      	ldr	r1, [pc, #440]	(2e8038 <_ZNK6Script10findObjectEPKc+0x1c0>)
  2e7e80:	447c      	add	r4, pc
  2e7e82:	1c06      	adds	r6, r0, #0
  2e7e84:	1861      	adds	r1, r4, r1
  2e7e86:	1c28      	adds	r0, r5, #0
  2e7e88:	f796 ece8 	blx	27e85c <_stack+0x1fe85c>
  2e7e8c:	2800      	cmp	r0, #0
  2e7e8e:	d108      	bne.n	2e7ea2 <_ZNK6Script10findObjectEPKc+0x2a>
  2e7e90:	4b6a      	ldr	r3, [pc, #424]	(2e803c <_ZNK6Script10findObjectEPKc+0x1c4>)
  2e7e92:	58e3      	ldr	r3, [r4, r3]
  2e7e94:	681b      	ldr	r3, [r3, #0]
  2e7e96:	1d18      	adds	r0, r3, #4
  2e7e98:	2b00      	cmp	r3, #0
  2e7e9a:	d000      	beq.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7e9c:	bd70      	pop	{r4, r5, r6, pc}
  2e7e9e:	2000      	movs	r0, #0
  2e7ea0:	e7fc      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7ea2:	4967      	ldr	r1, [pc, #412]	(2e8040 <_ZNK6Script10findObjectEPKc+0x1c8>)
  2e7ea4:	1c28      	adds	r0, r5, #0
  2e7ea6:	1861      	adds	r1, r4, r1
  2e7ea8:	f796 ecd8 	blx	27e85c <_stack+0x1fe85c>
  2e7eac:	2800      	cmp	r0, #0
  2e7eae:	d0f6      	beq.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7eb0:	4964      	ldr	r1, [pc, #400]	(2e8044 <_ZNK6Script10findObjectEPKc+0x1cc>)
  2e7eb2:	1c28      	adds	r0, r5, #0
  2e7eb4:	1861      	adds	r1, r4, r1
  2e7eb6:	f796 ecd2 	blx	27e85c <_stack+0x1fe85c>
  2e7eba:	2800      	cmp	r0, #0
  2e7ebc:	d00d      	beq.n	2e7eda <_ZNK6Script10findObjectEPKc+0x62>
  2e7ebe:	4962      	ldr	r1, [pc, #392]	(2e8048 <_ZNK6Script10findObjectEPKc+0x1d0>)
  2e7ec0:	1c28      	adds	r0, r5, #0
  2e7ec2:	1861      	adds	r1, r4, r1
  2e7ec4:	f796 ecca 	blx	27e85c <_stack+0x1fe85c>
  2e7ec8:	2800      	cmp	r0, #0
  2e7eca:	d108      	bne.n	2e7ede <_ZNK6Script10findObjectEPKc+0x66>
  2e7ecc:	6970      	ldr	r0, [r6, #20]
  2e7ece:	2800      	cmp	r0, #0
  2e7ed0:	d0e5      	beq.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7ed2:	6803      	ldr	r3, [r0, #0]
  2e7ed4:	699b      	ldr	r3, [r3, #24]
  2e7ed6:	4798      	blx	r3
  2e7ed8:	e7e0      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7eda:	6970      	ldr	r0, [r6, #20]
  2e7edc:	e7de      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7ede:	495b      	ldr	r1, [pc, #364]	(2e804c <_ZNK6Script10findObjectEPKc+0x1d4>)
  2e7ee0:	1c28      	adds	r0, r5, #0
  2e7ee2:	1861      	adds	r1, r4, r1
  2e7ee4:	f796 ecba 	blx	27e85c <_stack+0x1fe85c>
  2e7ee8:	2800      	cmp	r0, #0
  2e7eea:	d106      	bne.n	2e7efa <_ZNK6Script10findObjectEPKc+0x82>
  2e7eec:	6970      	ldr	r0, [r6, #20]
  2e7eee:	2800      	cmp	r0, #0
  2e7ef0:	d0d5      	beq.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7ef2:	6803      	ldr	r3, [r0, #0]
  2e7ef4:	6a1b      	ldr	r3, [r3, #32]
  2e7ef6:	4798      	blx	r3
  2e7ef8:	e7d0      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7efa:	4955      	ldr	r1, [pc, #340]	(2e8050 <_ZNK6Script10findObjectEPKc+0x1d8>)
  2e7efc:	1c28      	adds	r0, r5, #0
  2e7efe:	1861      	adds	r1, r4, r1
  2e7f00:	f796 ecac 	blx	27e85c <_stack+0x1fe85c>
  2e7f04:	2800      	cmp	r0, #0
  2e7f06:	d10b      	bne.n	2e7f20 <_ZNK6Script10findObjectEPKc+0xa8>
  2e7f08:	6970      	ldr	r0, [r6, #20]
  2e7f0a:	2800      	cmp	r0, #0
  2e7f0c:	d0c7      	beq.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7f0e:	f7b5 fc97 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e7f12:	2800      	cmp	r0, #0
  2e7f14:	d0c3      	beq.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7f16:	6970      	ldr	r0, [r6, #20]
  2e7f18:	22be      	movs	r2, #190
  2e7f1a:	00d2      	lsls	r2, r2, #3
  2e7f1c:	1880      	adds	r0, r0, r2
  2e7f1e:	e7bd      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7f20:	494c      	ldr	r1, [pc, #304]	(2e8054 <_ZNK6Script10findObjectEPKc+0x1dc>)
  2e7f22:	1c28      	adds	r0, r5, #0
  2e7f24:	1861      	adds	r1, r4, r1
  2e7f26:	f796 ec9a 	blx	27e85c <_stack+0x1fe85c>
  2e7f2a:	2800      	cmp	r0, #0
  2e7f2c:	d0b7      	beq.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7f2e:	494a      	ldr	r1, [pc, #296]	(2e8058 <_ZNK6Script10findObjectEPKc+0x1e0>)
  2e7f30:	1c28      	adds	r0, r5, #0
  2e7f32:	1861      	adds	r1, r4, r1
  2e7f34:	f796 ec92 	blx	27e85c <_stack+0x1fe85c>
  2e7f38:	2800      	cmp	r0, #0
  2e7f3a:	d02d      	beq.n	2e7f98 <_ZNK6Script10findObjectEPKc+0x120>
  2e7f3c:	4947      	ldr	r1, [pc, #284]	(2e805c <_ZNK6Script10findObjectEPKc+0x1e4>)
  2e7f3e:	1c28      	adds	r0, r5, #0
  2e7f40:	1861      	adds	r1, r4, r1
  2e7f42:	f796 ec8c 	blx	27e85c <_stack+0x1fe85c>
  2e7f46:	2800      	cmp	r0, #0
  2e7f48:	d106      	bne.n	2e7f58 <_ZNK6Script10findObjectEPKc+0xe0>
  2e7f4a:	6970      	ldr	r0, [r6, #20]
  2e7f4c:	2800      	cmp	r0, #0
  2e7f4e:	d0a6      	beq.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7f50:	6803      	ldr	r3, [r0, #0]
  2e7f52:	6b1b      	ldr	r3, [r3, #48]
  2e7f54:	4798      	blx	r3
  2e7f56:	e7a1      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7f58:	4941      	ldr	r1, [pc, #260]	(2e8060 <_ZNK6Script10findObjectEPKc+0x1e8>)
  2e7f5a:	1c28      	adds	r0, r5, #0
  2e7f5c:	1861      	adds	r1, r4, r1
  2e7f5e:	f796 ec7e 	blx	27e85c <_stack+0x1fe85c>
  2e7f62:	2800      	cmp	r0, #0
  2e7f64:	d039      	beq.n	2e7fda <_ZNK6Script10findObjectEPKc+0x162>
  2e7f66:	493f      	ldr	r1, [pc, #252]	(2e8064 <_ZNK6Script10findObjectEPKc+0x1ec>)
  2e7f68:	1c28      	adds	r0, r5, #0
  2e7f6a:	1861      	adds	r1, r4, r1
  2e7f6c:	f796 ec76 	blx	27e85c <_stack+0x1fe85c>
  2e7f70:	2800      	cmp	r0, #0
  2e7f72:	d01f      	beq.n	2e7fb4 <_ZNK6Script10findObjectEPKc+0x13c>
  2e7f74:	493c      	ldr	r1, [pc, #240]	(2e8068 <_ZNK6Script10findObjectEPKc+0x1f0>)
  2e7f76:	1c28      	adds	r0, r5, #0
  2e7f78:	1861      	adds	r1, r4, r1
  2e7f7a:	f796 ec70 	blx	27e85c <_stack+0x1fe85c>
  2e7f7e:	2800      	cmp	r0, #0
  2e7f80:	d106      	bne.n	2e7f90 <_ZNK6Script10findObjectEPKc+0x118>
  2e7f82:	4b2e      	ldr	r3, [pc, #184]	(2e803c <_ZNK6Script10findObjectEPKc+0x1c4>)
  2e7f84:	58e3      	ldr	r3, [r4, r3]
  2e7f86:	681a      	ldr	r2, [r3, #0]
  2e7f88:	23e5      	movs	r3, #229
  2e7f8a:	00db      	lsls	r3, r3, #3
  2e7f8c:	58d0      	ldr	r0, [r2, r3]
  2e7f8e:	e785      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7f90:	1c28      	adds	r0, r5, #0
  2e7f92:	f020 f805 	bl	307fa0 <_ZN13ScriptManager10findObjectEPKc>
  2e7f96:	e781      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7f98:	6970      	ldr	r0, [r6, #20]
  2e7f9a:	2800      	cmp	r0, #0
  2e7f9c:	d100      	bne.n	2e7fa0 <_ZNK6Script10findObjectEPKc+0x128>
  2e7f9e:	e77e      	b.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7fa0:	6803      	ldr	r3, [r0, #0]
  2e7fa2:	6a9b      	ldr	r3, [r3, #40]
  2e7fa4:	4798      	blx	r3
  2e7fa6:	2800      	cmp	r0, #0
  2e7fa8:	d03a      	beq.n	2e8020 <_ZNK6Script10findObjectEPKc+0x1a8>
  2e7faa:	6970      	ldr	r0, [r6, #20]
  2e7fac:	6803      	ldr	r3, [r0, #0]
  2e7fae:	6a9b      	ldr	r3, [r3, #40]
  2e7fb0:	4798      	blx	r3
  2e7fb2:	e773      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7fb4:	6970      	ldr	r0, [r6, #20]
  2e7fb6:	f7b5 fc43 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e7fba:	2800      	cmp	r0, #0
  2e7fbc:	d100      	bne.n	2e7fc0 <_ZNK6Script10findObjectEPKc+0x148>
  2e7fbe:	e76e      	b.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7fc0:	6972      	ldr	r2, [r6, #20]
  2e7fc2:	239e      	movs	r3, #158
  2e7fc4:	00db      	lsls	r3, r3, #3
  2e7fc6:	58d4      	ldr	r4, [r2, r3]
  2e7fc8:	1c20      	adds	r0, r4, #0
  2e7fca:	f7b5 fc39 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e7fce:	2800      	cmp	r0, #0
  2e7fd0:	d100      	bne.n	2e7fd4 <_ZNK6Script10findObjectEPKc+0x15c>
  2e7fd2:	e764      	b.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7fd4:	4b25      	ldr	r3, [pc, #148]	(2e806c <_ZNK6Script10findObjectEPKc+0x1f4>)
  2e7fd6:	58e0      	ldr	r0, [r4, r3]
  2e7fd8:	e760      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e7fda:	6970      	ldr	r0, [r6, #20]
  2e7fdc:	f7b5 fc30 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e7fe0:	2800      	cmp	r0, #0
  2e7fe2:	d100      	bne.n	2e7fe6 <_ZNK6Script10findObjectEPKc+0x16e>
  2e7fe4:	e75b      	b.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7fe6:	6972      	ldr	r2, [r6, #20]
  2e7fe8:	239e      	movs	r3, #158
  2e7fea:	00db      	lsls	r3, r3, #3
  2e7fec:	58d4      	ldr	r4, [r2, r3]
  2e7fee:	1c20      	adds	r0, r4, #0
  2e7ff0:	f7b5 fc26 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e7ff4:	2800      	cmp	r0, #0
  2e7ff6:	d100      	bne.n	2e7ffa <_ZNK6Script10findObjectEPKc+0x182>
  2e7ff8:	e751      	b.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e7ffa:	4b1d      	ldr	r3, [pc, #116]	(2e8070 <_ZNK6Script10findObjectEPKc+0x1f8>)
  2e7ffc:	58e3      	ldr	r3, [r4, r3]
  2e7ffe:	055a      	lsls	r2, r3, #21
  2e8000:	d400      	bmi.n	2e8004 <_ZNK6Script10findObjectEPKc+0x18c>
  2e8002:	e74c      	b.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e8004:	6823      	ldr	r3, [r4, #0]
  2e8006:	2586      	movs	r5, #134
  2e8008:	006d      	lsls	r5, r5, #1
  2e800a:	595b      	ldr	r3, [r3, r5]
  2e800c:	1c20      	adds	r0, r4, #0
  2e800e:	4798      	blx	r3
  2e8010:	2800      	cmp	r0, #0
  2e8012:	d100      	bne.n	2e8016 <_ZNK6Script10findObjectEPKc+0x19e>
  2e8014:	e743      	b.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e8016:	6823      	ldr	r3, [r4, #0]
  2e8018:	1c20      	adds	r0, r4, #0
  2e801a:	595b      	ldr	r3, [r3, r5]
  2e801c:	4798      	blx	r3
  2e801e:	e73d      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e8020:	6970      	ldr	r0, [r6, #20]
  2e8022:	f7b5 fc0d 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2e8026:	2800      	cmp	r0, #0
  2e8028:	d100      	bne.n	2e802c <_ZNK6Script10findObjectEPKc+0x1b4>
  2e802a:	e738      	b.n	2e7e9e <_ZNK6Script10findObjectEPKc+0x26>
  2e802c:	6972      	ldr	r2, [r6, #20]
  2e802e:	4b0f      	ldr	r3, [pc, #60]	(2e806c <_ZNK6Script10findObjectEPKc+0x1f4>)
  2e8030:	58d0      	ldr	r0, [r2, r3]
  2e8032:	e733      	b.n	2e7e9c <_ZNK6Script10findObjectEPKc+0x24>
  2e8034:	0038bd04 	.word	0x0038bd04
  2e8038:	fff44194 	.word	0xfff44194
  2e803c:	00002844 	.word	0x00002844
  2e8040:	fff48a58 	.word	0xfff48a58
  2e8044:	fff48a60 	.word	0xfff48a60
  2e8048:	fff48a68 	.word	0xfff48a68
  2e804c:	fff48a70 	.word	0xfff48a70
  2e8050:	fff48a7c 	.word	0xfff48a7c
  2e8054:	fff440dc 	.word	0xfff440dc
  2e8058:	fff43d18 	.word	0xfff43d18
  2e805c:	fff48a94 	.word	0xfff48a94
  2e8060:	fff48a88 	.word	0xfff48a88
  2e8064:	fff48a9c 	.word	0xfff48a9c
  2e8068:	fff48ab0 	.word	0xfff48ab0
  2e806c:	0000064c 	.word	0x0000064c
  2e8070:	00000584 	.word	0x00000584
