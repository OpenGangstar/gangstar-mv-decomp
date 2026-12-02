/* _ZN4Item4LoadERKN7Structs4ItemE
 * Item::Load(Structs::Item const&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66687
 * Address: 0x00322ec9  Size: 0x174
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66687
 * Status: analysis listing
 */

00322ec8 <_ZN4Item4LoadERKN7Structs4ItemE>:
  322ec8:	b5f0      	push	{r4, r5, r6, r7, lr}
  322eca:	b087      	sub	sp, #28
  322ecc:	1c04      	adds	r4, r0, #0
  322ece:	1c0e      	adds	r6, r1, #0
  322ed0:	f762 fca6 	bl	285820 <_ZN13CLightFactory11getInstanceEv>
  322ed4:	1c31      	adds	r1, r6, #0
  322ed6:	1c02      	adds	r2, r0, #0
  322ed8:	1c20      	adds	r0, r4, #0
  322eda:	f00c fe83 	bl	32fbe4 <_ZN14Transformation4LoadERKN7Structs6MarkerEPN6glitch7collada15CColladaFactoryE>
  322ede:	6cb3      	ldr	r3, [r6, #72]
  322ee0:	4d4d      	ldr	r5, [pc, #308]	(323018 <_ZN4Item4LoadERKN7Structs4ItemE+0x150>)
  322ee2:	6523      	str	r3, [r4, #80]
  322ee4:	6d32      	ldr	r2, [r6, #80]
  322ee6:	447d      	add	r5, pc
  322ee8:	6562      	str	r2, [r4, #84]
  322eea:	6cf1      	ldr	r1, [r6, #76]
  322eec:	2260      	movs	r2, #96
  322eee:	52a1      	strh	r1, [r4, r2]
  322ef0:	2b05      	cmp	r3, #5
  322ef2:	d100      	bne.n	322ef6 <_ZN4Item4LoadERKN7Structs4ItemE+0x2e>
  322ef4:	e07e      	b.n	322ff4 <_ZN4Item4LoadERKN7Structs4ItemE+0x12c>
  322ef6:	1c20      	adds	r0, r4, #0
  322ef8:	f7ff f862 	bl	321fc0 <_ZN4Item6unlockEv>
  322efc:	69e0      	ldr	r0, [r4, #28]
  322efe:	2800      	cmp	r0, #0
  322f00:	d001      	beq.n	322f06 <_ZN4Item4LoadERKN7Structs4ItemE+0x3e>
  322f02:	f75e fa89 	bl	281418 <_ZdaPv>
  322f06:	2300      	movs	r3, #0
  322f08:	61e3      	str	r3, [r4, #28]
  322f0a:	6d23      	ldr	r3, [r4, #80]
  322f0c:	2b02      	cmp	r3, #2
  322f0e:	d050      	beq.n	322fb2 <_ZN4Item4LoadERKN7Structs4ItemE+0xea>
  322f10:	2b02      	cmp	r3, #2
  322f12:	dd23      	ble.n	322f5c <_ZN4Item4LoadERKN7Structs4ItemE+0x94>
  322f14:	2b03      	cmp	r3, #3
  322f16:	d025      	beq.n	322f64 <_ZN4Item4LoadERKN7Structs4ItemE+0x9c>
  322f18:	2b04      	cmp	r3, #4
  322f1a:	d121      	bne.n	322f60 <_ZN4Item4LoadERKN7Structs4ItemE+0x98>
  322f1c:	4e3f      	ldr	r6, [pc, #252]	(32301c <_ZN4Item4LoadERKN7Structs4ItemE+0x154>)
  322f1e:	59ab      	ldr	r3, [r5, r6]
  322f20:	681a      	ldr	r2, [r3, #0]
  322f22:	4b3f      	ldr	r3, [pc, #252]	(323020 <_ZN4Item4LoadERKN7Structs4ItemE+0x158>)
  322f24:	66a2      	str	r2, [r4, #104]
  322f26:	58e9      	ldr	r1, [r5, r3]
  322f28:	68c8      	ldr	r0, [r1, #12]
  322f2a:	684b      	ldr	r3, [r1, #4]
  322f2c:	688f      	ldr	r7, [r1, #8]
  322f2e:	1ac3      	subs	r3, r0, r3
  322f30:	6808      	ldr	r0, [r1, #0]
  322f32:	1a38      	subs	r0, r7, r0
  322f34:	00c0      	lsls	r0, r0, #3
  322f36:	181b      	adds	r3, r3, r0
  322f38:	429a      	cmp	r2, r3
  322f3a:	d34c      	bcc.n	322fd6 <_ZN4Item4LoadERKN7Structs4ItemE+0x10e>
  322f3c:	59ab      	ldr	r3, [r5, r6]
  322f3e:	9404      	str	r4, [sp, #16]
  322f40:	681a      	ldr	r2, [r3, #0]
  322f42:	3201      	adds	r2, #1
  322f44:	601a      	str	r2, [r3, #0]
  322f46:	4b37      	ldr	r3, [pc, #220]	(323024 <_ZN4Item4LoadERKN7Structs4ItemE+0x15c>)
  322f48:	58e8      	ldr	r0, [r5, r3]
  322f4a:	6841      	ldr	r1, [r0, #4]
  322f4c:	6883      	ldr	r3, [r0, #8]
  322f4e:	4299      	cmp	r1, r3
  322f50:	d05d      	beq.n	32300e <_ZN4Item4LoadERKN7Structs4ItemE+0x146>
  322f52:	600c      	str	r4, [r1, #0]
  322f54:	6843      	ldr	r3, [r0, #4]
  322f56:	3304      	adds	r3, #4
  322f58:	6043      	str	r3, [r0, #4]
  322f5a:	e001      	b.n	322f60 <_ZN4Item4LoadERKN7Structs4ItemE+0x98>
  322f5c:	2b01      	cmp	r3, #1
  322f5e:	d020      	beq.n	322fa2 <_ZN4Item4LoadERKN7Structs4ItemE+0xda>
  322f60:	b007      	add	sp, #28
  322f62:	bdf0      	pop	{r4, r5, r6, r7, pc}
  322f64:	4e30      	ldr	r6, [pc, #192]	(323028 <_ZN4Item4LoadERKN7Structs4ItemE+0x160>)
  322f66:	59ab      	ldr	r3, [r5, r6]
  322f68:	681a      	ldr	r2, [r3, #0]
  322f6a:	4b30      	ldr	r3, [pc, #192]	(32302c <_ZN4Item4LoadERKN7Structs4ItemE+0x164>)
  322f6c:	66a2      	str	r2, [r4, #104]
  322f6e:	58e9      	ldr	r1, [r5, r3]
  322f70:	68c8      	ldr	r0, [r1, #12]
  322f72:	684b      	ldr	r3, [r1, #4]
  322f74:	688f      	ldr	r7, [r1, #8]
  322f76:	1ac3      	subs	r3, r0, r3
  322f78:	6808      	ldr	r0, [r1, #0]
  322f7a:	1a38      	subs	r0, r7, r0
  322f7c:	00c0      	lsls	r0, r0, #3
  322f7e:	181b      	adds	r3, r3, r0
  322f80:	429a      	cmp	r2, r3
  322f82:	d318      	bcc.n	322fb6 <_ZN4Item4LoadERKN7Structs4ItemE+0xee>
  322f84:	59ab      	ldr	r3, [r5, r6]
  322f86:	9405      	str	r4, [sp, #20]
  322f88:	681a      	ldr	r2, [r3, #0]
  322f8a:	3201      	adds	r2, #1
  322f8c:	601a      	str	r2, [r3, #0]
  322f8e:	4b28      	ldr	r3, [pc, #160]	(323030 <_ZN4Item4LoadERKN7Structs4ItemE+0x168>)
  322f90:	58e8      	ldr	r0, [r5, r3]
  322f92:	6841      	ldr	r1, [r0, #4]
  322f94:	6883      	ldr	r3, [r0, #8]
  322f96:	4299      	cmp	r1, r3
  322f98:	d1db      	bne.n	322f52 <_ZN4Item4LoadERKN7Structs4ItemE+0x8a>
  322f9a:	aa05      	add	r2, sp, #20
  322f9c:	f7ff ff0a 	bl	322db4 <_ZNSt6vectorIP4Item13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  322fa0:	e7de      	b.n	322f60 <_ZN4Item4LoadERKN7Structs4ItemE+0x98>
  322fa2:	4b24      	ldr	r3, [pc, #144]	(323034 <_ZN4Item4LoadERKN7Structs4ItemE+0x16c>)
  322fa4:	58eb      	ldr	r3, [r5, r3]
  322fa6:	681a      	ldr	r2, [r3, #0]
  322fa8:	66a2      	str	r2, [r4, #104]
  322faa:	681a      	ldr	r2, [r3, #0]
  322fac:	3201      	adds	r2, #1
  322fae:	601a      	str	r2, [r3, #0]
  322fb0:	e7d6      	b.n	322f60 <_ZN4Item4LoadERKN7Structs4ItemE+0x98>
  322fb2:	4b21      	ldr	r3, [pc, #132]	(323038 <_ZN4Item4LoadERKN7Structs4ItemE+0x170>)
  322fb4:	e7f6      	b.n	322fa4 <_ZN4Item4LoadERKN7Structs4ItemE+0xdc>
  322fb6:	af02      	add	r7, sp, #8
  322fb8:	1c38      	adds	r0, r7, #0
  322fba:	f7ff f811 	bl	321fe0 <_ZNSt6vectorIb13GameAllocatorIbEEixEj>
  322fbe:	9b02      	ldr	r3, [sp, #8]
  322fc0:	681a      	ldr	r2, [r3, #0]
  322fc2:	687b      	ldr	r3, [r7, #4]
  322fc4:	421a      	tst	r2, r3
  322fc6:	d0dd      	beq.n	322f84 <_ZN4Item4LoadERKN7Structs4ItemE+0xbc>
  322fc8:	1c20      	adds	r0, r4, #0
  322fca:	f7ff fb19 	bl	322600 <_ZN4Item4lockEv>
  322fce:	2201      	movs	r2, #1
  322fd0:	2364      	movs	r3, #100
  322fd2:	54e2      	strb	r2, [r4, r3]
  322fd4:	e7d6      	b.n	322f84 <_ZN4Item4LoadERKN7Structs4ItemE+0xbc>
  322fd6:	4668      	mov	r0, sp
  322fd8:	f7ff f802 	bl	321fe0 <_ZNSt6vectorIb13GameAllocatorIbEEixEj>
  322fdc:	9b00      	ldr	r3, [sp, #0]
  322fde:	681a      	ldr	r2, [r3, #0]
  322fe0:	9b01      	ldr	r3, [sp, #4]
  322fe2:	421a      	tst	r2, r3
  322fe4:	d0aa      	beq.n	322f3c <_ZN4Item4LoadERKN7Structs4ItemE+0x74>
  322fe6:	1c20      	adds	r0, r4, #0
  322fe8:	f7ff fb0a 	bl	322600 <_ZN4Item4lockEv>
  322fec:	2201      	movs	r2, #1
  322fee:	2364      	movs	r3, #100
  322ff0:	54e2      	strb	r2, [r4, r3]
  322ff2:	e7a3      	b.n	322f3c <_ZN4Item4LoadERKN7Structs4ItemE+0x74>
  322ff4:	f765 fb12 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  322ff8:	6843      	ldr	r3, [r0, #4]
  322ffa:	2b00      	cmp	r3, #0
  322ffc:	d000      	beq.n	323000 <_ZN4Item4LoadERKN7Structs4ItemE+0x138>
  322ffe:	e77a      	b.n	322ef6 <_ZN4Item4LoadERKN7Structs4ItemE+0x2e>
  323000:	1c20      	adds	r0, r4, #0
  323002:	f7ff fafd 	bl	322600 <_ZN4Item4lockEv>
  323006:	6d63      	ldr	r3, [r4, #84]
  323008:	3b01      	subs	r3, #1
  32300a:	65a3      	str	r3, [r4, #88]
  32300c:	e776      	b.n	322efc <_ZN4Item4LoadERKN7Structs4ItemE+0x34>
  32300e:	aa04      	add	r2, sp, #16
  323010:	f7ff fed0 	bl	322db4 <_ZNSt6vectorIP4Item13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb.clone.1>
  323014:	e7a4      	b.n	322f60 <_ZN4Item4LoadERKN7Structs4ItemE+0x98>
  323016:	46c0      	nop			(mov r8, r8)
  323018:	00350c9e 	.word	0x00350c9e
  32301c:	00003688 	.word	0x00003688
  323020:	00002b18 	.word	0x00002b18
  323024:	000028c8 	.word	0x000028c8
  323028:	000022f8 	.word	0x000022f8
  32302c:	0000315c 	.word	0x0000315c
  323030:	00000f7c 	.word	0x00000f7c
  323034:	00001e60 	.word	0x00001e60
  323038:	00002790 	.word	0x00002790
