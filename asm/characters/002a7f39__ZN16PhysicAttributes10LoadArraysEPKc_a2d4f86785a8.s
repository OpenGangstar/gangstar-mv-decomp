/* _ZN16PhysicAttributes10LoadArraysEPKc
 * PhysicAttributes::LoadArrays(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57858
 * Address: 0x002a7f39  Size: 0x6b8
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57858
 * Status: analysis listing
 */

002a7f38 <_ZN16PhysicAttributes10LoadArraysEPKc>:
  2a7f38:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a7f3a:	465f      	mov	r7, fp
  2a7f3c:	4656      	mov	r6, sl
  2a7f3e:	464d      	mov	r5, r9
  2a7f40:	4644      	mov	r4, r8
  2a7f42:	b4f0      	push	{r4, r5, r6, r7}
  2a7f44:	b095      	sub	sp, #84
  2a7f46:	1c04      	adds	r4, r0, #0
  2a7f48:	f7da fa5e 	bl	282408 <_ZN11Application11GetInstanceEv>
  2a7f4c:	4bd7      	ldr	r3, [pc, #860]	(2a82ac <_ZN16PhysicAttributes10LoadArraysEPKc+0x374>)
  2a7f4e:	1c21      	adds	r1, r4, #0
  2a7f50:	4fd7      	ldr	r7, [pc, #860]	(2a82b0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x378>)
  2a7f52:	58c3      	ldr	r3, [r0, r3]
  2a7f54:	447f      	add	r7, pc
  2a7f56:	6b58      	ldr	r0, [r3, #52]
  2a7f58:	6803      	ldr	r3, [r0, #0]
  2a7f5a:	68db      	ldr	r3, [r3, #12]
  2a7f5c:	4798      	blx	r3
  2a7f5e:	49d5      	ldr	r1, [pc, #852]	(2a82b4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x37c>)
  2a7f60:	1c05      	adds	r5, r0, #0
  2a7f62:	20b4      	movs	r0, #180
  2a7f64:	1879      	adds	r1, r7, r1
  2a7f66:	3124      	adds	r1, #36
  2a7f68:	0300      	lsls	r0, r0, #12
  2a7f6a:	f7d9 fbe3 	bl	281734 <_Z10StartBlockjPc>
  2a7f6e:	9011      	str	r0, [sp, #68]
  2a7f70:	48d1      	ldr	r0, [pc, #836]	(2a82b8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x380>)
  2a7f72:	682b      	ldr	r3, [r5, #0]
  2a7f74:	2204      	movs	r2, #4
  2a7f76:	583c      	ldr	r4, [r7, r0]
  2a7f78:	9004      	str	r0, [sp, #16]
  2a7f7a:	68db      	ldr	r3, [r3, #12]
  2a7f7c:	1c21      	adds	r1, r4, #0
  2a7f7e:	1c28      	adds	r0, r5, #0
  2a7f80:	4798      	blx	r3
  2a7f82:	6820      	ldr	r0, [r4, #0]
  2a7f84:	49cd      	ldr	r1, [pc, #820]	(2a82bc <_ZN16PhysicAttributes10LoadArraysEPKc+0x384>)
  2a7f86:	4ace      	ldr	r2, [pc, #824]	(2a82c0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x388>)
  2a7f88:	2302      	movs	r3, #2
  2a7f8a:	9108      	str	r1, [sp, #32]
  2a7f8c:	0040      	lsls	r0, r0, #1
  2a7f8e:	19c9      	adds	r1, r1, r7
  2a7f90:	4689      	mov	r9, r1
  2a7f92:	f7d9 fac5 	bl	281520 <_Z11CustomAllocjPKcii>
  2a7f96:	4acb      	ldr	r2, [pc, #812]	(2a82c4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x38c>)
  2a7f98:	4649      	mov	r1, r9
  2a7f9a:	2302      	movs	r3, #2
  2a7f9c:	58be      	ldr	r6, [r7, r2]
  2a7f9e:	9201      	str	r2, [sp, #4]
  2a7fa0:	4ac9      	ldr	r2, [pc, #804]	(2a82c8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x390>)
  2a7fa2:	6030      	str	r0, [r6, #0]
  2a7fa4:	6820      	ldr	r0, [r4, #0]
  2a7fa6:	0080      	lsls	r0, r0, #2
  2a7fa8:	f7d9 faba 	bl	281520 <_Z11CustomAllocjPKcii>
  2a7fac:	4bc7      	ldr	r3, [pc, #796]	(2a82cc <_ZN16PhysicAttributes10LoadArraysEPKc+0x394>)
  2a7fae:	4ac8      	ldr	r2, [pc, #800]	(2a82d0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x398>)
  2a7fb0:	58f9      	ldr	r1, [r7, r3]
  2a7fb2:	9303      	str	r3, [sp, #12]
  2a7fb4:	2302      	movs	r3, #2
  2a7fb6:	6008      	str	r0, [r1, #0]
  2a7fb8:	6820      	ldr	r0, [r4, #0]
  2a7fba:	468a      	mov	sl, r1
  2a7fbc:	4649      	mov	r1, r9
  2a7fbe:	0080      	lsls	r0, r0, #2
  2a7fc0:	f7d9 faae 	bl	281520 <_Z11CustomAllocjPKcii>
  2a7fc4:	4ac3      	ldr	r2, [pc, #780]	(2a82d4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x39c>)
  2a7fc6:	4649      	mov	r1, r9
  2a7fc8:	58bb      	ldr	r3, [r7, r2]
  2a7fca:	9205      	str	r2, [sp, #20]
  2a7fcc:	4ac2      	ldr	r2, [pc, #776]	(2a82d8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3a0>)
  2a7fce:	6018      	str	r0, [r3, #0]
  2a7fd0:	6820      	ldr	r0, [r4, #0]
  2a7fd2:	2302      	movs	r3, #2
  2a7fd4:	0080      	lsls	r0, r0, #2
  2a7fd6:	f7d9 faa3 	bl	281520 <_Z11CustomAllocjPKcii>
  2a7fda:	4bc0      	ldr	r3, [pc, #768]	(2a82dc <_ZN16PhysicAttributes10LoadArraysEPKc+0x3a4>)
  2a7fdc:	22ab      	movs	r2, #171
  2a7fde:	4649      	mov	r1, r9
  2a7fe0:	9306      	str	r3, [sp, #24]
  2a7fe2:	58fb      	ldr	r3, [r7, r3]
  2a7fe4:	0112      	lsls	r2, r2, #4
  2a7fe6:	6018      	str	r0, [r3, #0]
  2a7fe8:	6820      	ldr	r0, [r4, #0]
  2a7fea:	2302      	movs	r3, #2
  2a7fec:	0080      	lsls	r0, r0, #2
  2a7fee:	f7d9 fa97 	bl	281520 <_Z11CustomAllocjPKcii>
  2a7ff2:	49bb      	ldr	r1, [pc, #748]	(2a82e0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3a8>)
  2a7ff4:	6822      	ldr	r2, [r4, #0]
  2a7ff6:	587b      	ldr	r3, [r7, r1]
  2a7ff8:	9102      	str	r1, [sp, #8]
  2a7ffa:	0052      	lsls	r2, r2, #1
  2a7ffc:	6018      	str	r0, [r3, #0]
  2a7ffe:	682b      	ldr	r3, [r5, #0]
  2a8000:	6831      	ldr	r1, [r6, #0]
  2a8002:	1c28      	adds	r0, r5, #0
  2a8004:	68db      	ldr	r3, [r3, #12]
  2a8006:	4798      	blx	r3
  2a8008:	6823      	ldr	r3, [r4, #0]
  2a800a:	2b00      	cmp	r3, #0
  2a800c:	dc00      	bgt.n	2a8010 <_ZN16PhysicAttributes10LoadArraysEPKc+0xd8>
  2a800e:	e0be      	b.n	2a818e <_ZN16PhysicAttributes10LoadArraysEPKc+0x256>
  2a8010:	2600      	movs	r6, #0
  2a8012:	9500      	str	r5, [sp, #0]
  2a8014:	4652      	mov	r2, sl
  2a8016:	6814      	ldr	r4, [r2, #0]
  2a8018:	4649      	mov	r1, r9
  2a801a:	4ab2      	ldr	r2, [pc, #712]	(2a82e4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3ac>)
  2a801c:	2302      	movs	r3, #2
  2a801e:	2010      	movs	r0, #16
  2a8020:	f7d9 fa7e 	bl	281520 <_Z11CustomAllocjPKcii>
  2a8024:	00b5      	lsls	r5, r6, #2
  2a8026:	1964      	adds	r4, r4, r5
  2a8028:	6020      	str	r0, [r4, #0]
  2a802a:	9805      	ldr	r0, [sp, #20]
  2a802c:	9a01      	ldr	r2, [sp, #4]
  2a802e:	0071      	lsls	r1, r6, #1
  2a8030:	583b      	ldr	r3, [r7, r0]
  2a8032:	58bc      	ldr	r4, [r7, r2]
  2a8034:	4688      	mov	r8, r1
  2a8036:	681b      	ldr	r3, [r3, #0]
  2a8038:	3601      	adds	r6, #1
  2a803a:	195b      	adds	r3, r3, r5
  2a803c:	469b      	mov	fp, r3
  2a803e:	6823      	ldr	r3, [r4, #0]
  2a8040:	5a58      	ldrh	r0, [r3, r1]
  2a8042:	2103      	movs	r1, #3
  2a8044:	f7d7 e80c 	blx	27f060 <_stack+0x1ff060>
  2a8048:	0400      	lsls	r0, r0, #16
  2a804a:	4aa7      	ldr	r2, [pc, #668]	(2a82e8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3b0>)
  2a804c:	4649      	mov	r1, r9
  2a804e:	2302      	movs	r3, #2
  2a8050:	0c00      	lsrs	r0, r0, #16
  2a8052:	f7d9 fa65 	bl	281520 <_Z11CustomAllocjPKcii>
  2a8056:	465b      	mov	r3, fp
  2a8058:	6018      	str	r0, [r3, #0]
  2a805a:	9806      	ldr	r0, [sp, #24]
  2a805c:	4641      	mov	r1, r8
  2a805e:	583b      	ldr	r3, [r7, r0]
  2a8060:	681b      	ldr	r3, [r3, #0]
  2a8062:	195b      	adds	r3, r3, r5
  2a8064:	469b      	mov	fp, r3
  2a8066:	6823      	ldr	r3, [r4, #0]
  2a8068:	5a58      	ldrh	r0, [r3, r1]
  2a806a:	2103      	movs	r1, #3
  2a806c:	f7d6 eff8 	blx	27f060 <_stack+0x1ff060>
  2a8070:	0400      	lsls	r0, r0, #16
  2a8072:	4649      	mov	r1, r9
  2a8074:	4a9d      	ldr	r2, [pc, #628]	(2a82ec <_ZN16PhysicAttributes10LoadArraysEPKc+0x3b4>)
  2a8076:	2302      	movs	r3, #2
  2a8078:	0b80      	lsrs	r0, r0, #14
  2a807a:	f7d9 fa51 	bl	281520 <_Z11CustomAllocjPKcii>
  2a807e:	465a      	mov	r2, fp
  2a8080:	6010      	str	r0, [r2, #0]
  2a8082:	9802      	ldr	r0, [sp, #8]
  2a8084:	4641      	mov	r1, r8
  2a8086:	583b      	ldr	r3, [r7, r0]
  2a8088:	681b      	ldr	r3, [r3, #0]
  2a808a:	195d      	adds	r5, r3, r5
  2a808c:	6823      	ldr	r3, [r4, #0]
  2a808e:	5a58      	ldrh	r0, [r3, r1]
  2a8090:	2103      	movs	r1, #3
  2a8092:	f7d6 efe6 	blx	27f060 <_stack+0x1ff060>
  2a8096:	0400      	lsls	r0, r0, #16
  2a8098:	4a95      	ldr	r2, [pc, #596]	(2a82f0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3b8>)
  2a809a:	2302      	movs	r3, #2
  2a809c:	0bc0      	lsrs	r0, r0, #15
  2a809e:	4649      	mov	r1, r9
  2a80a0:	f7d9 fa3e 	bl	281520 <_Z11CustomAllocjPKcii>
  2a80a4:	6028      	str	r0, [r5, #0]
  2a80a6:	9a04      	ldr	r2, [sp, #16]
  2a80a8:	58bb      	ldr	r3, [r7, r2]
  2a80aa:	681b      	ldr	r3, [r3, #0]
  2a80ac:	42b3      	cmp	r3, r6
  2a80ae:	dcb1      	bgt.n	2a8014 <_ZN16PhysicAttributes10LoadArraysEPKc+0xdc>
  2a80b0:	9d00      	ldr	r5, [sp, #0]
  2a80b2:	2b00      	cmp	r3, #0
  2a80b4:	dd6b      	ble.n	2a818e <_ZN16PhysicAttributes10LoadArraysEPKc+0x256>
  2a80b6:	9908      	ldr	r1, [sp, #32]
  2a80b8:	9803      	ldr	r0, [sp, #12]
  2a80ba:	2300      	movs	r3, #0
  2a80bc:	1879      	adds	r1, r7, r1
  2a80be:	583e      	ldr	r6, [r7, r0]
  2a80c0:	9707      	str	r7, [sp, #28]
  2a80c2:	9300      	str	r3, [sp, #0]
  2a80c4:	9103      	str	r1, [sp, #12]
  2a80c6:	1c2f      	adds	r7, r5, #0
  2a80c8:	9900      	ldr	r1, [sp, #0]
  2a80ca:	9a00      	ldr	r2, [sp, #0]
  2a80cc:	2500      	movs	r5, #0
  2a80ce:	0089      	lsls	r1, r1, #2
  2a80d0:	0052      	lsls	r2, r2, #1
  2a80d2:	468a      	mov	sl, r1
  2a80d4:	4691      	mov	r9, r2
  2a80d6:	6833      	ldr	r3, [r6, #0]
  2a80d8:	4652      	mov	r2, sl
  2a80da:	4649      	mov	r1, r9
  2a80dc:	589b      	ldr	r3, [r3, r2]
  2a80de:	195b      	adds	r3, r3, r5
  2a80e0:	4698      	mov	r8, r3
  2a80e2:	6823      	ldr	r3, [r4, #0]
  2a80e4:	5a58      	ldrh	r0, [r3, r1]
  2a80e6:	2103      	movs	r1, #3
  2a80e8:	f7d6 efba 	blx	27f060 <_stack+0x1ff060>
  2a80ec:	0400      	lsls	r0, r0, #16
  2a80ee:	9903      	ldr	r1, [sp, #12]
  2a80f0:	4a80      	ldr	r2, [pc, #512]	(2a82f4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3bc>)
  2a80f2:	2302      	movs	r3, #2
  2a80f4:	0bc0      	lsrs	r0, r0, #15
  2a80f6:	f7d9 fa13 	bl	281520 <_Z11CustomAllocjPKcii>
  2a80fa:	4642      	mov	r2, r8
  2a80fc:	6010      	str	r0, [r2, #0]
  2a80fe:	683b      	ldr	r3, [r7, #0]
  2a8100:	4650      	mov	r0, sl
  2a8102:	4649      	mov	r1, r9
  2a8104:	4698      	mov	r8, r3
  2a8106:	6833      	ldr	r3, [r6, #0]
  2a8108:	581b      	ldr	r3, [r3, r0]
  2a810a:	595b      	ldr	r3, [r3, r5]
  2a810c:	3504      	adds	r5, #4
  2a810e:	469b      	mov	fp, r3
  2a8110:	6823      	ldr	r3, [r4, #0]
  2a8112:	5a58      	ldrh	r0, [r3, r1]
  2a8114:	2103      	movs	r1, #3
  2a8116:	0040      	lsls	r0, r0, #1
  2a8118:	f7d6 eb70 	blx	27e7fc <_stack+0x1fe7fc>
  2a811c:	1c02      	adds	r2, r0, #0
  2a811e:	4640      	mov	r0, r8
  2a8120:	68c3      	ldr	r3, [r0, #12]
  2a8122:	4659      	mov	r1, fp
  2a8124:	1c38      	adds	r0, r7, #0
  2a8126:	4798      	blx	r3
  2a8128:	2d10      	cmp	r5, #16
  2a812a:	d1d4      	bne.n	2a80d6 <_ZN16PhysicAttributes10LoadArraysEPKc+0x19e>
  2a812c:	9a07      	ldr	r2, [sp, #28]
  2a812e:	9804      	ldr	r0, [sp, #16]
  2a8130:	9900      	ldr	r1, [sp, #0]
  2a8132:	5813      	ldr	r3, [r2, r0]
  2a8134:	3101      	adds	r1, #1
  2a8136:	9100      	str	r1, [sp, #0]
  2a8138:	681b      	ldr	r3, [r3, #0]
  2a813a:	428b      	cmp	r3, r1
  2a813c:	dcc4      	bgt.n	2a80c8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x190>
  2a813e:	1c3d      	adds	r5, r7, #0
  2a8140:	9f07      	ldr	r7, [sp, #28]
  2a8142:	2b00      	cmp	r3, #0
  2a8144:	dd23      	ble.n	2a818e <_ZN16PhysicAttributes10LoadArraysEPKc+0x256>
  2a8146:	9801      	ldr	r0, [sp, #4]
  2a8148:	9b05      	ldr	r3, [sp, #20]
  2a814a:	9904      	ldr	r1, [sp, #16]
  2a814c:	5838      	ldr	r0, [r7, r0]
  2a814e:	58fe      	ldr	r6, [r7, r3]
  2a8150:	46b9      	mov	r9, r7
  2a8152:	2400      	movs	r4, #0
  2a8154:	468b      	mov	fp, r1
  2a8156:	1c07      	adds	r7, r0, #0
  2a8158:	682a      	ldr	r2, [r5, #0]
  2a815a:	6833      	ldr	r3, [r6, #0]
  2a815c:	2103      	movs	r1, #3
  2a815e:	4690      	mov	r8, r2
  2a8160:	00a2      	lsls	r2, r4, #2
  2a8162:	58d2      	ldr	r2, [r2, r3]
  2a8164:	683b      	ldr	r3, [r7, #0]
  2a8166:	4692      	mov	sl, r2
  2a8168:	0062      	lsls	r2, r4, #1
  2a816a:	5ad0      	ldrh	r0, [r2, r3]
  2a816c:	f7d6 ef78 	blx	27f060 <_stack+0x1ff060>
  2a8170:	0402      	lsls	r2, r0, #16
  2a8172:	4640      	mov	r0, r8
  2a8174:	68c3      	ldr	r3, [r0, #12]
  2a8176:	4651      	mov	r1, sl
  2a8178:	0c12      	lsrs	r2, r2, #16
  2a817a:	1c28      	adds	r0, r5, #0
  2a817c:	4798      	blx	r3
  2a817e:	4649      	mov	r1, r9
  2a8180:	4459      	add	r1, fp
  2a8182:	680b      	ldr	r3, [r1, #0]
  2a8184:	3401      	adds	r4, #1
  2a8186:	681b      	ldr	r3, [r3, #0]
  2a8188:	42a3      	cmp	r3, r4
  2a818a:	dce5      	bgt.n	2a8158 <_ZN16PhysicAttributes10LoadArraysEPKc+0x220>
  2a818c:	464f      	mov	r7, r9
  2a818e:	4a5a      	ldr	r2, [pc, #360]	(2a82f8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3c0>)
  2a8190:	682b      	ldr	r3, [r5, #0]
  2a8192:	1c28      	adds	r0, r5, #0
  2a8194:	9210      	str	r2, [sp, #64]
  2a8196:	58b9      	ldr	r1, [r7, r2]
  2a8198:	68db      	ldr	r3, [r3, #12]
  2a819a:	2204      	movs	r2, #4
  2a819c:	4798      	blx	r3
  2a819e:	4857      	ldr	r0, [pc, #348]	(2a82fc <_ZN16PhysicAttributes10LoadArraysEPKc+0x3c4>)
  2a81a0:	682b      	ldr	r3, [r5, #0]
  2a81a2:	2204      	movs	r2, #4
  2a81a4:	900c      	str	r0, [sp, #48]
  2a81a6:	5839      	ldr	r1, [r7, r0]
  2a81a8:	68db      	ldr	r3, [r3, #12]
  2a81aa:	1c28      	adds	r0, r5, #0
  2a81ac:	4798      	blx	r3
  2a81ae:	4954      	ldr	r1, [pc, #336]	(2a8300 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3c8>)
  2a81b0:	682b      	ldr	r3, [r5, #0]
  2a81b2:	2204      	movs	r2, #4
  2a81b4:	9109      	str	r1, [sp, #36]
  2a81b6:	68db      	ldr	r3, [r3, #12]
  2a81b8:	5879      	ldr	r1, [r7, r1]
  2a81ba:	1c28      	adds	r0, r5, #0
  2a81bc:	4798      	blx	r3
  2a81be:	4a51      	ldr	r2, [pc, #324]	(2a8304 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3cc>)
  2a81c0:	682b      	ldr	r3, [r5, #0]
  2a81c2:	1c28      	adds	r0, r5, #0
  2a81c4:	920b      	str	r2, [sp, #44]
  2a81c6:	58b9      	ldr	r1, [r7, r2]
  2a81c8:	68db      	ldr	r3, [r3, #12]
  2a81ca:	2204      	movs	r2, #4
  2a81cc:	4798      	blx	r3
  2a81ce:	484e      	ldr	r0, [pc, #312]	(2a8308 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3d0>)
  2a81d0:	682b      	ldr	r3, [r5, #0]
  2a81d2:	2204      	movs	r2, #4
  2a81d4:	900e      	str	r0, [sp, #56]
  2a81d6:	5839      	ldr	r1, [r7, r0]
  2a81d8:	68db      	ldr	r3, [r3, #12]
  2a81da:	1c28      	adds	r0, r5, #0
  2a81dc:	4798      	blx	r3
  2a81de:	494b      	ldr	r1, [pc, #300]	(2a830c <_ZN16PhysicAttributes10LoadArraysEPKc+0x3d4>)
  2a81e0:	682b      	ldr	r3, [r5, #0]
  2a81e2:	2204      	movs	r2, #4
  2a81e4:	910a      	str	r1, [sp, #40]
  2a81e6:	68db      	ldr	r3, [r3, #12]
  2a81e8:	5879      	ldr	r1, [r7, r1]
  2a81ea:	1c28      	adds	r0, r5, #0
  2a81ec:	4798      	blx	r3
  2a81ee:	4a48      	ldr	r2, [pc, #288]	(2a8310 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3d8>)
  2a81f0:	682b      	ldr	r3, [r5, #0]
  2a81f2:	1c28      	adds	r0, r5, #0
  2a81f4:	920d      	str	r2, [sp, #52]
  2a81f6:	58b9      	ldr	r1, [r7, r2]
  2a81f8:	68db      	ldr	r3, [r3, #12]
  2a81fa:	2204      	movs	r2, #4
  2a81fc:	4798      	blx	r3
  2a81fe:	4845      	ldr	r0, [pc, #276]	(2a8314 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3dc>)
  2a8200:	682b      	ldr	r3, [r5, #0]
  2a8202:	2204      	movs	r2, #4
  2a8204:	900f      	str	r0, [sp, #60]
  2a8206:	5839      	ldr	r1, [r7, r0]
  2a8208:	68db      	ldr	r3, [r3, #12]
  2a820a:	1c28      	adds	r0, r5, #0
  2a820c:	4798      	blx	r3
  2a820e:	682b      	ldr	r3, [r5, #0]
  2a8210:	466c      	mov	r4, sp
  2a8212:	344e      	adds	r4, #78
  2a8214:	68db      	ldr	r3, [r3, #12]
  2a8216:	1c21      	adds	r1, r4, #0
  2a8218:	2202      	movs	r2, #2
  2a821a:	1c28      	adds	r0, r5, #0
  2a821c:	4798      	blx	r3
  2a821e:	8820      	ldrh	r0, [r4, #0]
  2a8220:	9908      	ldr	r1, [sp, #32]
  2a8222:	4a3d      	ldr	r2, [pc, #244]	(2a8318 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3e0>)
  2a8224:	2302      	movs	r3, #2
  2a8226:	19c9      	adds	r1, r1, r7
  2a8228:	0040      	lsls	r0, r0, #1
  2a822a:	4688      	mov	r8, r1
  2a822c:	f7d9 f978 	bl	281520 <_Z11CustomAllocjPKcii>
  2a8230:	4b3a      	ldr	r3, [pc, #232]	(2a831c <_ZN16PhysicAttributes10LoadArraysEPKc+0x3e4>)
  2a8232:	8822      	ldrh	r2, [r4, #0]
  2a8234:	1c01      	adds	r1, r0, #0
  2a8236:	58fb      	ldr	r3, [r7, r3]
  2a8238:	0052      	lsls	r2, r2, #1
  2a823a:	6018      	str	r0, [r3, #0]
  2a823c:	682b      	ldr	r3, [r5, #0]
  2a823e:	1c28      	adds	r0, r5, #0
  2a8240:	68db      	ldr	r3, [r3, #12]
  2a8242:	4798      	blx	r3
  2a8244:	682b      	ldr	r3, [r5, #0]
  2a8246:	1c21      	adds	r1, r4, #0
  2a8248:	2202      	movs	r2, #2
  2a824a:	68db      	ldr	r3, [r3, #12]
  2a824c:	1c28      	adds	r0, r5, #0
  2a824e:	4798      	blx	r3
  2a8250:	8820      	ldrh	r0, [r4, #0]
  2a8252:	4641      	mov	r1, r8
  2a8254:	4a32      	ldr	r2, [pc, #200]	(2a8320 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3e8>)
  2a8256:	2302      	movs	r3, #2
  2a8258:	0040      	lsls	r0, r0, #1
  2a825a:	f7d9 f961 	bl	281520 <_Z11CustomAllocjPKcii>
  2a825e:	4b31      	ldr	r3, [pc, #196]	(2a8324 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3ec>)
  2a8260:	8822      	ldrh	r2, [r4, #0]
  2a8262:	1c01      	adds	r1, r0, #0
  2a8264:	58fb      	ldr	r3, [r7, r3]
  2a8266:	0052      	lsls	r2, r2, #1
  2a8268:	6018      	str	r0, [r3, #0]
  2a826a:	682b      	ldr	r3, [r5, #0]
  2a826c:	1c28      	adds	r0, r5, #0
  2a826e:	68db      	ldr	r3, [r3, #12]
  2a8270:	4798      	blx	r3
  2a8272:	9a04      	ldr	r2, [sp, #16]
  2a8274:	58bb      	ldr	r3, [r7, r2]
  2a8276:	681b      	ldr	r3, [r3, #0]
  2a8278:	2b00      	cmp	r3, #0
  2a827a:	dc00      	bgt.n	2a827e <_ZN16PhysicAttributes10LoadArraysEPKc+0x346>
  2a827c:	e09b      	b.n	2a83b6 <_ZN16PhysicAttributes10LoadArraysEPKc+0x47e>
  2a827e:	9801      	ldr	r0, [sp, #4]
  2a8280:	2300      	movs	r3, #0
  2a8282:	4641      	mov	r1, r8
  2a8284:	5838      	ldr	r0, [r7, r0]
  2a8286:	9303      	str	r3, [sp, #12]
  2a8288:	ae13      	add	r6, sp, #76
  2a828a:	9007      	str	r0, [sp, #28]
  2a828c:	9105      	str	r1, [sp, #20]
  2a828e:	9807      	ldr	r0, [sp, #28]
  2a8290:	9a03      	ldr	r2, [sp, #12]
  2a8292:	6803      	ldr	r3, [r0, #0]
  2a8294:	0052      	lsls	r2, r2, #1
  2a8296:	4691      	mov	r9, r2
  2a8298:	5a9b      	ldrh	r3, [r3, r2]
  2a829a:	2b02      	cmp	r3, #2
  2a829c:	d800      	bhi.n	2a82a0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x368>
  2a829e:	e080      	b.n	2a83a2 <_ZN16PhysicAttributes10LoadArraysEPKc+0x46a>
  2a82a0:	9903      	ldr	r1, [sp, #12]
  2a82a2:	2400      	movs	r4, #0
  2a82a4:	0089      	lsls	r1, r1, #2
  2a82a6:	468a      	mov	sl, r1
  2a82a8:	e04b      	b.n	2a8342 <_ZN16PhysicAttributes10LoadArraysEPKc+0x40a>
  2a82aa:	46c0      	nop			(mov r8, r8)
  2a82ac:	000179bc 	.word	0x000179bc
  2a82b0:	003cbc30 	.word	0x003cbc30
  2a82b4:	00379de0 	.word	0x00379de0
  2a82b8:	0000342c 	.word	0x0000342c
  2a82bc:	fff459bc 	.word	0xfff459bc
  2a82c0:	00000aac 	.word	0x00000aac
  2a82c4:	00001d8c 	.word	0x00001d8c
  2a82c8:	00000aad 	.word	0x00000aad
  2a82cc:	00003640 	.word	0x00003640
  2a82d0:	00000aae 	.word	0x00000aae
  2a82d4:	00001f88 	.word	0x00001f88
  2a82d8:	00000aaf 	.word	0x00000aaf
  2a82dc:	00002fe0 	.word	0x00002fe0
  2a82e0:	000034dc 	.word	0x000034dc
  2a82e4:	00000ab5 	.word	0x00000ab5
  2a82e8:	00000ab6 	.word	0x00000ab6
  2a82ec:	00000ab7 	.word	0x00000ab7
  2a82f0:	00000ab8 	.word	0x00000ab8
  2a82f4:	00000abf 	.word	0x00000abf
  2a82f8:	00000f24 	.word	0x00000f24
  2a82fc:	00001b2c 	.word	0x00001b2c
  2a8300:	00000e70 	.word	0x00000e70
  2a8304:	000033f0 	.word	0x000033f0
  2a8308:	00001b10 	.word	0x00001b10
  2a830c:	000034bc 	.word	0x000034bc
  2a8310:	000033a4 	.word	0x000033a4
  2a8314:	00003674 	.word	0x00003674
  2a8318:	00000ad5 	.word	0x00000ad5
  2a831c:	00001388 	.word	0x00001388
  2a8320:	00000adb 	.word	0x00000adb
  2a8324:	000009ec 	.word	0x000009ec
  2a8328:	9901      	ldr	r1, [sp, #4]
  2a832a:	464a      	mov	r2, r9
  2a832c:	3401      	adds	r4, #1
  2a832e:	587b      	ldr	r3, [r7, r1]
  2a8330:	2103      	movs	r1, #3
  2a8332:	681b      	ldr	r3, [r3, #0]
  2a8334:	5a98      	ldrh	r0, [r3, r2]
  2a8336:	f7d6 ee94 	blx	27f060 <_stack+0x1ff060>
  2a833a:	0400      	lsls	r0, r0, #16
  2a833c:	0c00      	lsrs	r0, r0, #16
  2a833e:	42a0      	cmp	r0, r4
  2a8340:	dd2f      	ble.n	2a83a2 <_ZN16PhysicAttributes10LoadArraysEPKc+0x46a>
  2a8342:	682b      	ldr	r3, [r5, #0]
  2a8344:	1c31      	adds	r1, r6, #0
  2a8346:	2202      	movs	r2, #2
  2a8348:	68db      	ldr	r3, [r3, #12]
  2a834a:	1c28      	adds	r0, r5, #0
  2a834c:	4798      	blx	r3
  2a834e:	9802      	ldr	r0, [sp, #8]
  2a8350:	4651      	mov	r1, sl
  2a8352:	0062      	lsls	r2, r4, #1
  2a8354:	583b      	ldr	r3, [r7, r0]
  2a8356:	681b      	ldr	r3, [r3, #0]
  2a8358:	585b      	ldr	r3, [r3, r1]
  2a835a:	8831      	ldrh	r1, [r6, #0]
  2a835c:	52d1      	strh	r1, [r2, r3]
  2a835e:	8830      	ldrh	r0, [r6, #0]
  2a8360:	2800      	cmp	r0, #0
  2a8362:	d0e1      	beq.n	2a8328 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3f0>
  2a8364:	9b06      	ldr	r3, [sp, #24]
  2a8366:	00a2      	lsls	r2, r4, #2
  2a8368:	9200      	str	r2, [sp, #0]
  2a836a:	58fb      	ldr	r3, [r7, r3]
  2a836c:	4651      	mov	r1, sl
  2a836e:	0040      	lsls	r0, r0, #1
  2a8370:	4698      	mov	r8, r3
  2a8372:	681b      	ldr	r3, [r3, #0]
  2a8374:	585b      	ldr	r3, [r3, r1]
  2a8376:	9905      	ldr	r1, [sp, #20]
  2a8378:	18d2      	adds	r2, r2, r3
  2a837a:	4693      	mov	fp, r2
  2a837c:	2302      	movs	r3, #2
  2a837e:	4a92      	ldr	r2, [pc, #584]	(2a85c8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x690>)
  2a8380:	f7d9 f8ce 	bl	281520 <_Z11CustomAllocjPKcii>
  2a8384:	465a      	mov	r2, fp
  2a8386:	6010      	str	r0, [r2, #0]
  2a8388:	4640      	mov	r0, r8
  2a838a:	6802      	ldr	r2, [r0, #0]
  2a838c:	4651      	mov	r1, sl
  2a838e:	9800      	ldr	r0, [sp, #0]
  2a8390:	5852      	ldr	r2, [r2, r1]
  2a8392:	682b      	ldr	r3, [r5, #0]
  2a8394:	5811      	ldr	r1, [r2, r0]
  2a8396:	8832      	ldrh	r2, [r6, #0]
  2a8398:	68db      	ldr	r3, [r3, #12]
  2a839a:	1c28      	adds	r0, r5, #0
  2a839c:	0052      	lsls	r2, r2, #1
  2a839e:	4798      	blx	r3
  2a83a0:	e7c2      	b.n	2a8328 <_ZN16PhysicAttributes10LoadArraysEPKc+0x3f0>
  2a83a2:	9b03      	ldr	r3, [sp, #12]
  2a83a4:	9804      	ldr	r0, [sp, #16]
  2a83a6:	3301      	adds	r3, #1
  2a83a8:	9303      	str	r3, [sp, #12]
  2a83aa:	583b      	ldr	r3, [r7, r0]
  2a83ac:	9903      	ldr	r1, [sp, #12]
  2a83ae:	681b      	ldr	r3, [r3, #0]
  2a83b0:	428b      	cmp	r3, r1
  2a83b2:	dd00      	ble.n	2a83b6 <_ZN16PhysicAttributes10LoadArraysEPKc+0x47e>
  2a83b4:	e76b      	b.n	2a828e <_ZN16PhysicAttributes10LoadArraysEPKc+0x356>
  2a83b6:	466c      	mov	r4, sp
  2a83b8:	344a      	adds	r4, #74
  2a83ba:	2300      	movs	r3, #0
  2a83bc:	8023      	strh	r3, [r4, #0]
  2a83be:	682b      	ldr	r3, [r5, #0]
  2a83c0:	1c21      	adds	r1, r4, #0
  2a83c2:	2202      	movs	r2, #2
  2a83c4:	68db      	ldr	r3, [r3, #12]
  2a83c6:	1c28      	adds	r0, r5, #0
  2a83c8:	4798      	blx	r3
  2a83ca:	8823      	ldrh	r3, [r4, #0]
  2a83cc:	9a08      	ldr	r2, [sp, #32]
  2a83ce:	0058      	lsls	r0, r3, #1
  2a83d0:	19d2      	adds	r2, r2, r7
  2a83d2:	18c0      	adds	r0, r0, r3
  2a83d4:	1c11      	adds	r1, r2, #0
  2a83d6:	4692      	mov	sl, r2
  2a83d8:	2302      	movs	r3, #2
  2a83da:	4a7c      	ldr	r2, [pc, #496]	(2a85cc <_ZN16PhysicAttributes10LoadArraysEPKc+0x694>)
  2a83dc:	0040      	lsls	r0, r0, #1
  2a83de:	f7d9 f89f 	bl	281520 <_Z11CustomAllocjPKcii>
  2a83e2:	4b7b      	ldr	r3, [pc, #492]	(2a85d0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x698>)
  2a83e4:	8822      	ldrh	r2, [r4, #0]
  2a83e6:	1c01      	adds	r1, r0, #0
  2a83e8:	58fb      	ldr	r3, [r7, r3]
  2a83ea:	6018      	str	r0, [r3, #0]
  2a83ec:	682b      	ldr	r3, [r5, #0]
  2a83ee:	0050      	lsls	r0, r2, #1
  2a83f0:	1882      	adds	r2, r0, r2
  2a83f2:	0052      	lsls	r2, r2, #1
  2a83f4:	68db      	ldr	r3, [r3, #12]
  2a83f6:	1c28      	adds	r0, r5, #0
  2a83f8:	4798      	blx	r3
  2a83fa:	9b04      	ldr	r3, [sp, #16]
  2a83fc:	4651      	mov	r1, sl
  2a83fe:	4a75      	ldr	r2, [pc, #468]	(2a85d4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x69c>)
  2a8400:	58fc      	ldr	r4, [r7, r3]
  2a8402:	2302      	movs	r3, #2
  2a8404:	6820      	ldr	r0, [r4, #0]
  2a8406:	0080      	lsls	r0, r0, #2
  2a8408:	f7d9 f88a 	bl	281520 <_Z11CustomAllocjPKcii>
  2a840c:	1c06      	adds	r6, r0, #0
  2a840e:	4872      	ldr	r0, [pc, #456]	(2a85d8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x6a0>)
  2a8410:	583b      	ldr	r3, [r7, r0]
  2a8412:	4683      	mov	fp, r0
  2a8414:	601e      	str	r6, [r3, #0]
  2a8416:	6823      	ldr	r3, [r4, #0]
  2a8418:	2b00      	cmp	r3, #0
  2a841a:	dd2c      	ble.n	2a8476 <_ZN16PhysicAttributes10LoadArraysEPKc+0x53e>
  2a841c:	9a01      	ldr	r2, [sp, #4]
  2a841e:	2100      	movs	r1, #0
  2a8420:	4653      	mov	r3, sl
  2a8422:	58bc      	ldr	r4, [r7, r2]
  2a8424:	46b9      	mov	r9, r7
  2a8426:	9301      	str	r3, [sp, #4]
  2a8428:	1c0f      	adds	r7, r1, #0
  2a842a:	e000      	b.n	2a842e <_ZN16PhysicAttributes10LoadArraysEPKc+0x4f6>
  2a842c:	6836      	ldr	r6, [r6, #0]
  2a842e:	6823      	ldr	r3, [r4, #0]
  2a8430:	0079      	lsls	r1, r7, #1
  2a8432:	00b8      	lsls	r0, r7, #2
  2a8434:	4680      	mov	r8, r0
  2a8436:	5a58      	ldrh	r0, [r3, r1]
  2a8438:	468a      	mov	sl, r1
  2a843a:	4a68      	ldr	r2, [pc, #416]	(2a85dc <_ZN16PhysicAttributes10LoadArraysEPKc+0x6a4>)
  2a843c:	9901      	ldr	r1, [sp, #4]
  2a843e:	2302      	movs	r3, #2
  2a8440:	0040      	lsls	r0, r0, #1
  2a8442:	f7d9 f86d 	bl	281520 <_Z11CustomAllocjPKcii>
  2a8446:	4642      	mov	r2, r8
  2a8448:	50b0      	str	r0, [r6, r2]
  2a844a:	4648      	mov	r0, r9
  2a844c:	4458      	add	r0, fp
  2a844e:	6806      	ldr	r6, [r0, #0]
  2a8450:	4640      	mov	r0, r8
  2a8452:	682b      	ldr	r3, [r5, #0]
  2a8454:	6832      	ldr	r2, [r6, #0]
  2a8456:	3701      	adds	r7, #1
  2a8458:	68db      	ldr	r3, [r3, #12]
  2a845a:	5811      	ldr	r1, [r2, r0]
  2a845c:	6822      	ldr	r2, [r4, #0]
  2a845e:	4650      	mov	r0, sl
  2a8460:	5a12      	ldrh	r2, [r2, r0]
  2a8462:	1c28      	adds	r0, r5, #0
  2a8464:	0052      	lsls	r2, r2, #1
  2a8466:	4798      	blx	r3
  2a8468:	9a04      	ldr	r2, [sp, #16]
  2a846a:	4649      	mov	r1, r9
  2a846c:	588b      	ldr	r3, [r1, r2]
  2a846e:	681b      	ldr	r3, [r3, #0]
  2a8470:	42bb      	cmp	r3, r7
  2a8472:	dcdb      	bgt.n	2a842c <_ZN16PhysicAttributes10LoadArraysEPKc+0x4f4>
  2a8474:	464f      	mov	r7, r9
  2a8476:	9b08      	ldr	r3, [sp, #32]
  2a8478:	4a59      	ldr	r2, [pc, #356]	(2a85e0 <_ZN16PhysicAttributes10LoadArraysEPKc+0x6a8>)
  2a847a:	2008      	movs	r0, #8
  2a847c:	19db      	adds	r3, r3, r7
  2a847e:	4698      	mov	r8, r3
  2a8480:	1c19      	adds	r1, r3, #0
  2a8482:	2302      	movs	r3, #2
  2a8484:	f7d9 f84c 	bl	281520 <_Z11CustomAllocjPKcii>
  2a8488:	4b56      	ldr	r3, [pc, #344]	(2a85e4 <_ZN16PhysicAttributes10LoadArraysEPKc+0x6ac>)
  2a848a:	1c06      	adds	r6, r0, #0
  2a848c:	4641      	mov	r1, r8
  2a848e:	58fc      	ldr	r4, [r7, r3]
  2a8490:	4a55      	ldr	r2, [pc, #340]	(2a85e8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x6b0>)
  2a8492:	2302      	movs	r3, #2
  2a8494:	6020      	str	r0, [r4, #0]
  2a8496:	9804      	ldr	r0, [sp, #16]
  2a8498:	583d      	ldr	r5, [r7, r0]
  2a849a:	6828      	ldr	r0, [r5, #0]
  2a849c:	0080      	lsls	r0, r0, #2
  2a849e:	f7d9 f83f 	bl	281520 <_Z11CustomAllocjPKcii>
  2a84a2:	6030      	str	r0, [r6, #0]
  2a84a4:	6828      	ldr	r0, [r5, #0]
  2a84a6:	4641      	mov	r1, r8
  2a84a8:	4a4f      	ldr	r2, [pc, #316]	(2a85e8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x6b0>)
  2a84aa:	2302      	movs	r3, #2
  2a84ac:	0080      	lsls	r0, r0, #2
  2a84ae:	6826      	ldr	r6, [r4, #0]
  2a84b0:	f7d9 f836 	bl	281520 <_Z11CustomAllocjPKcii>
  2a84b4:	6070      	str	r0, [r6, #4]
  2a84b6:	990c      	ldr	r1, [sp, #48]
  2a84b8:	6823      	ldr	r3, [r4, #0]
  2a84ba:	22fe      	movs	r2, #254
  2a84bc:	587d      	ldr	r5, [r7, r1]
  2a84be:	681b      	ldr	r3, [r3, #0]
  2a84c0:	0592      	lsls	r2, r2, #22
  2a84c2:	6829      	ldr	r1, [r5, #0]
  2a84c4:	0089      	lsls	r1, r1, #2
  2a84c6:	50ca      	str	r2, [r1, r3]
  2a84c8:	9810      	ldr	r0, [sp, #64]
  2a84ca:	6823      	ldr	r3, [r4, #0]
  2a84cc:	583e      	ldr	r6, [r7, r0]
  2a84ce:	6819      	ldr	r1, [r3, #0]
  2a84d0:	4b46      	ldr	r3, [pc, #280]	(2a85ec <_ZN16PhysicAttributes10LoadArraysEPKc+0x6b4>)
  2a84d2:	6830      	ldr	r0, [r6, #0]
  2a84d4:	0080      	lsls	r0, r0, #2
  2a84d6:	5043      	str	r3, [r0, r1]
  2a84d8:	9a09      	ldr	r2, [sp, #36]
  2a84da:	6821      	ldr	r1, [r4, #0]
  2a84dc:	58ba      	ldr	r2, [r7, r2]
  2a84de:	6809      	ldr	r1, [r1, #0]
  2a84e0:	4694      	mov	ip, r2
  2a84e2:	6812      	ldr	r2, [r2, #0]
  2a84e4:	0090      	lsls	r0, r2, #2
  2a84e6:	22fe      	movs	r2, #254
  2a84e8:	0592      	lsls	r2, r2, #22
  2a84ea:	5042      	str	r2, [r0, r1]
  2a84ec:	980b      	ldr	r0, [sp, #44]
  2a84ee:	6821      	ldr	r1, [r4, #0]
  2a84f0:	5838      	ldr	r0, [r7, r0]
  2a84f2:	6809      	ldr	r1, [r1, #0]
  2a84f4:	6802      	ldr	r2, [r0, #0]
  2a84f6:	4680      	mov	r8, r0
  2a84f8:	0090      	lsls	r0, r2, #2
  2a84fa:	5043      	str	r3, [r0, r1]
  2a84fc:	9a0e      	ldr	r2, [sp, #56]
  2a84fe:	6821      	ldr	r1, [r4, #0]
  2a8500:	58ba      	ldr	r2, [r7, r2]
  2a8502:	6809      	ldr	r1, [r1, #0]
  2a8504:	4692      	mov	sl, r2
  2a8506:	6812      	ldr	r2, [r2, #0]
  2a8508:	0090      	lsls	r0, r2, #2
  2a850a:	5043      	str	r3, [r0, r1]
  2a850c:	990a      	ldr	r1, [sp, #40]
  2a850e:	6822      	ldr	r2, [r4, #0]
  2a8510:	5878      	ldr	r0, [r7, r1]
  2a8512:	6812      	ldr	r2, [r2, #0]
  2a8514:	6801      	ldr	r1, [r0, #0]
  2a8516:	0089      	lsls	r1, r1, #2
  2a8518:	508b      	str	r3, [r1, r2]
  2a851a:	6822      	ldr	r2, [r4, #0]
  2a851c:	4691      	mov	r9, r2
  2a851e:	9a0d      	ldr	r2, [sp, #52]
  2a8520:	58b9      	ldr	r1, [r7, r2]
  2a8522:	680a      	ldr	r2, [r1, #0]
  2a8524:	4693      	mov	fp, r2
  2a8526:	464a      	mov	r2, r9
  2a8528:	6812      	ldr	r2, [r2, #0]
  2a852a:	4691      	mov	r9, r2
  2a852c:	465a      	mov	r2, fp
  2a852e:	0092      	lsls	r2, r2, #2
  2a8530:	444a      	add	r2, r9
  2a8532:	6013      	str	r3, [r2, #0]
  2a8534:	6822      	ldr	r2, [r4, #0]
  2a8536:	4691      	mov	r9, r2
  2a8538:	9a0f      	ldr	r2, [sp, #60]
  2a853a:	58bf      	ldr	r7, [r7, r2]
  2a853c:	683a      	ldr	r2, [r7, #0]
  2a853e:	4693      	mov	fp, r2
  2a8540:	464a      	mov	r2, r9
  2a8542:	6812      	ldr	r2, [r2, #0]
  2a8544:	4691      	mov	r9, r2
  2a8546:	465a      	mov	r2, fp
  2a8548:	0092      	lsls	r2, r2, #2
  2a854a:	444a      	add	r2, r9
  2a854c:	6013      	str	r3, [r2, #0]
  2a854e:	6822      	ldr	r2, [r4, #0]
  2a8550:	682d      	ldr	r5, [r5, #0]
  2a8552:	6852      	ldr	r2, [r2, #4]
  2a8554:	00ad      	lsls	r5, r5, #2
  2a8556:	50ab      	str	r3, [r5, r2]
  2a8558:	6825      	ldr	r5, [r4, #0]
  2a855a:	6836      	ldr	r6, [r6, #0]
  2a855c:	22fe      	movs	r2, #254
  2a855e:	686d      	ldr	r5, [r5, #4]
  2a8560:	00b6      	lsls	r6, r6, #2
  2a8562:	0592      	lsls	r2, r2, #22
  2a8564:	5172      	str	r2, [r6, r5]
  2a8566:	6825      	ldr	r5, [r4, #0]
  2a8568:	4662      	mov	r2, ip
  2a856a:	6816      	ldr	r6, [r2, #0]
  2a856c:	686d      	ldr	r5, [r5, #4]
  2a856e:	4642      	mov	r2, r8
  2a8570:	00b6      	lsls	r6, r6, #2
  2a8572:	5173      	str	r3, [r6, r5]
  2a8574:	6825      	ldr	r5, [r4, #0]
  2a8576:	6816      	ldr	r6, [r2, #0]
  2a8578:	4652      	mov	r2, sl
  2a857a:	686d      	ldr	r5, [r5, #4]
  2a857c:	00b6      	lsls	r6, r6, #2
  2a857e:	5173      	str	r3, [r6, r5]
  2a8580:	6825      	ldr	r5, [r4, #0]
  2a8582:	6816      	ldr	r6, [r2, #0]
  2a8584:	22fe      	movs	r2, #254
  2a8586:	686d      	ldr	r5, [r5, #4]
  2a8588:	0592      	lsls	r2, r2, #22
  2a858a:	00b6      	lsls	r6, r6, #2
  2a858c:	5172      	str	r2, [r6, r5]
  2a858e:	6822      	ldr	r2, [r4, #0]
  2a8590:	6800      	ldr	r0, [r0, #0]
  2a8592:	6852      	ldr	r2, [r2, #4]
  2a8594:	0080      	lsls	r0, r0, #2
  2a8596:	5083      	str	r3, [r0, r2]
  2a8598:	6822      	ldr	r2, [r4, #0]
  2a859a:	6809      	ldr	r1, [r1, #0]
  2a859c:	6852      	ldr	r2, [r2, #4]
  2a859e:	0089      	lsls	r1, r1, #2
  2a85a0:	508b      	str	r3, [r1, r2]
  2a85a2:	6822      	ldr	r2, [r4, #0]
  2a85a4:	6839      	ldr	r1, [r7, #0]
  2a85a6:	6852      	ldr	r2, [r2, #4]
  2a85a8:	0089      	lsls	r1, r1, #2
  2a85aa:	508b      	str	r3, [r1, r2]
  2a85ac:	9b11      	ldr	r3, [sp, #68]
  2a85ae:	2b00      	cmp	r3, #0
  2a85b0:	d002      	beq.n	2a85b8 <_ZN16PhysicAttributes10LoadArraysEPKc+0x680>
  2a85b2:	1c18      	adds	r0, r3, #0
  2a85b4:	f7d8 fd1a 	bl	280fec <_Z8EndBlockP8MemBlock>
  2a85b8:	b015      	add	sp, #84
  2a85ba:	bc3c      	pop	{r2, r3, r4, r5}
  2a85bc:	4690      	mov	r8, r2
  2a85be:	4699      	mov	r9, r3
  2a85c0:	46a2      	mov	sl, r4
  2a85c2:	46ab      	mov	fp, r5
  2a85c4:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a85c6:	46c0      	nop			(mov r8, r8)
  2a85c8:	00000ae8 	.word	0x00000ae8
  2a85cc:	00000af1 	.word	0x00000af1
  2a85d0:	0000250c 	.word	0x0000250c
  2a85d4:	00000af4 	.word	0x00000af4
  2a85d8:	000024c4 	.word	0x000024c4
  2a85dc:	00000af8 	.word	0x00000af8
  2a85e0:	00000afc 	.word	0x00000afc
  2a85e4:	00001e34 	.word	0x00001e34
  2a85e8:	00000aff 	.word	0x00000aff
  2a85ec:	4479c000 	.word	0x4479c000
