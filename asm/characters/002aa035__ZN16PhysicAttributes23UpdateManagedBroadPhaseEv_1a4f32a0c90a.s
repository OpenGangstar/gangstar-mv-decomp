/* _ZN16PhysicAttributes23UpdateManagedBroadPhaseEv
 * PhysicAttributes::UpdateManagedBroadPhase()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57207
 * Address: 0x002aa035  Size: 0xae4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57207
 * Status: analysis listing
 */

002aa034 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv>:
  2aa034:	b5f0      	push	{r4, r5, r6, r7, lr}
  2aa036:	465f      	mov	r7, fp
  2aa038:	4656      	mov	r6, sl
  2aa03a:	464d      	mov	r5, r9
  2aa03c:	4644      	mov	r4, r8
  2aa03e:	b4f0      	push	{r4, r5, r6, r7}
  2aa040:	489d      	ldr	r0, [pc, #628]	(2aa2b8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x284>)
  2aa042:	499e      	ldr	r1, [pc, #632]	(2aa2bc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x288>)
  2aa044:	b0c9      	sub	sp, #292
  2aa046:	4478      	add	r0, pc
  2aa048:	5843      	ldr	r3, [r0, r1]
  2aa04a:	466a      	mov	r2, sp
  2aa04c:	9005      	str	r0, [sp, #20]
  2aa04e:	681b      	ldr	r3, [r3, #0]
  2aa050:	9107      	str	r1, [sp, #28]
  2aa052:	32c4      	adds	r2, #196
  2aa054:	681d      	ldr	r5, [r3, #0]
  2aa056:	9202      	str	r2, [sp, #8]
  2aa058:	e00f      	b.n	2aa07a <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x46>
  2aa05a:	682c      	ldr	r4, [r5, #0]
  2aa05c:	686b      	ldr	r3, [r5, #4]
  2aa05e:	601c      	str	r4, [r3, #0]
  2aa060:	6063      	str	r3, [r4, #4]
  2aa062:	9806      	ldr	r0, [sp, #24]
  2aa064:	f7f9 f8a2 	bl	2a31ac <_ZN21ManagedBroadPhasePairD1Ev>
  2aa068:	1c28      	adds	r0, r5, #0
  2aa06a:	2100      	movs	r1, #0
  2aa06c:	f7d7 f9a4 	bl	2813b8 <_Z10CustomFreePvi>
  2aa070:	9805      	ldr	r0, [sp, #20]
  2aa072:	9907      	ldr	r1, [sp, #28]
  2aa074:	1c25      	adds	r5, r4, #0
  2aa076:	5843      	ldr	r3, [r0, r1]
  2aa078:	681b      	ldr	r3, [r3, #0]
  2aa07a:	429d      	cmp	r5, r3
  2aa07c:	d100      	bne.n	2aa080 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x4c>
  2aa07e:	e201      	b.n	2aa484 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x450>
  2aa080:	1c2b      	adds	r3, r5, #0
  2aa082:	3308      	adds	r3, #8
  2aa084:	1c18      	adds	r0, r3, #0
  2aa086:	9306      	str	r3, [sp, #24]
  2aa088:	f7f9 f892 	bl	2a31b0 <_ZN21ManagedBroadPhasePair10updateAABBEv>
  2aa08c:	9806      	ldr	r0, [sp, #24]
  2aa08e:	f7f9 f921 	bl	2a32d4 <_ZN21ManagedBroadPhasePair16isIntersecting2DEv>
  2aa092:	2800      	cmp	r0, #0
  2aa094:	d0e1      	beq.n	2aa05a <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x26>
  2aa096:	68ab      	ldr	r3, [r5, #8]
  2aa098:	2090      	movs	r0, #144
  2aa09a:	68db      	ldr	r3, [r3, #12]
  2aa09c:	581b      	ldr	r3, [r3, r0]
  2aa09e:	9308      	str	r3, [sp, #32]
  2aa0a0:	68eb      	ldr	r3, [r5, #12]
  2aa0a2:	9908      	ldr	r1, [sp, #32]
  2aa0a4:	68db      	ldr	r3, [r3, #12]
  2aa0a6:	698a      	ldr	r2, [r1, #24]
  2aa0a8:	581e      	ldr	r6, [r3, r0]
  2aa0aa:	2300      	movs	r3, #0
  2aa0ac:	9304      	str	r3, [sp, #16]
  2aa0ae:	1c50      	adds	r0, r2, #1
  2aa0b0:	d00c      	beq.n	2aa0cc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x98>
  2aa0b2:	9905      	ldr	r1, [sp, #20]
  2aa0b4:	4b82      	ldr	r3, [pc, #520]	(2aa2c0 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x28c>)
  2aa0b6:	58cb      	ldr	r3, [r1, r3]
  2aa0b8:	6819      	ldr	r1, [r3, #0]
  2aa0ba:	2396      	movs	r3, #150
  2aa0bc:	005b      	lsls	r3, r3, #1
  2aa0be:	58cb      	ldr	r3, [r1, r3]
  2aa0c0:	6f19      	ldr	r1, [r3, #112]
  2aa0c2:	689b      	ldr	r3, [r3, #8]
  2aa0c4:	434a      	muls	r2, r1
  2aa0c6:	189a      	adds	r2, r3, r2
  2aa0c8:	6ad2      	ldr	r2, [r2, #44]
  2aa0ca:	9204      	str	r2, [sp, #16]
  2aa0cc:	2242      	movs	r2, #66
  2aa0ce:	5cab      	ldrb	r3, [r5, r2]
  2aa0d0:	2b00      	cmp	r3, #0
  2aa0d2:	d163      	bne.n	2aa19c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x168>
  2aa0d4:	9b04      	ldr	r3, [sp, #16]
  2aa0d6:	2b00      	cmp	r3, #0
  2aa0d8:	d003      	beq.n	2aa0e2 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xae>
  2aa0da:	2000      	movs	r0, #0
  2aa0dc:	5e1b      	ldrsh	r3, [r3, r0]
  2aa0de:	2b0a      	cmp	r3, #10
  2aa0e0:	d05c      	beq.n	2aa19c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x168>
  2aa0e2:	6831      	ldr	r1, [r6, #0]
  2aa0e4:	ac43      	add	r4, sp, #268
  2aa0e6:	1c20      	adds	r0, r4, #0
  2aa0e8:	680b      	ldr	r3, [r1, #0]
  2aa0ea:	6ddb      	ldr	r3, [r3, #92]
  2aa0ec:	4798      	blx	r3
  2aa0ee:	9806      	ldr	r0, [sp, #24]
  2aa0f0:	1c21      	adds	r1, r4, #0
  2aa0f2:	f7fc fd3d 	bl	2a6b70 <_ZN21ManagedBroadPhasePair22PointCollisionDistanceEN6glitch4core8vector3dIfEE>
  2aa0f6:	4680      	mov	r8, r0
  2aa0f8:	6830      	ldr	r0, [r6, #0]
  2aa0fa:	f7f3 fb3b 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aa0fe:	2800      	cmp	r0, #0
  2aa100:	d001      	beq.n	2aa106 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xd2>
  2aa102:	f000 fc42 	bl	2aa98a <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x956>
  2aa106:	496f      	ldr	r1, [pc, #444]	(2aa2c4 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x290>)
  2aa108:	4689      	mov	r9, r1
  2aa10a:	2041      	movs	r0, #65
  2aa10c:	5c2b      	ldrb	r3, [r5, r0]
  2aa10e:	2b00      	cmp	r3, #0
  2aa110:	d001      	beq.n	2aa116 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xe2>
  2aa112:	f000 fc3e 	bl	2aa992 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x95e>
  2aa116:	6837      	ldr	r7, [r6, #0]
  2aa118:	69bc      	ldr	r4, [r7, #24]
  2aa11a:	69a8      	ldr	r0, [r5, #24]
  2aa11c:	6921      	ldr	r1, [r4, #16]
  2aa11e:	f7d4 ed60 	blx	27ebe0 <_stack+0x1febe0>
  2aa122:	2800      	cmp	r0, #0
  2aa124:	d03c      	beq.n	2aa1a0 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x16c>
  2aa126:	ab37      	add	r3, sp, #220
  2aa128:	469a      	mov	sl, r3
  2aa12a:	683b      	ldr	r3, [r7, #0]
  2aa12c:	1c39      	adds	r1, r7, #0
  2aa12e:	4650      	mov	r0, sl
  2aa130:	6ddb      	ldr	r3, [r3, #92]
  2aa132:	4798      	blx	r3
  2aa134:	6837      	ldr	r7, [r6, #0]
  2aa136:	4651      	mov	r1, sl
  2aa138:	6888      	ldr	r0, [r1, #8]
  2aa13a:	69bc      	ldr	r4, [r7, #24]
  2aa13c:	4641      	mov	r1, r8
  2aa13e:	f7d4 ebb2 	blx	27e8a4 <_stack+0x1fe8a4>
  2aa142:	6921      	ldr	r1, [r4, #16]
  2aa144:	f7d4 ed4c 	blx	27ebe0 <_stack+0x1febe0>
  2aa148:	2800      	cmp	r0, #0
  2aa14a:	d029      	beq.n	2aa1a0 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x16c>
  2aa14c:	6bea      	ldr	r2, [r5, #60]
  2aa14e:	69a9      	ldr	r1, [r5, #24]
  2aa150:	4648      	mov	r0, r9
  2aa152:	4692      	mov	sl, r2
  2aa154:	f7d4 ef42 	blx	27efdc <_stack+0x1fefdc>
  2aa158:	4651      	mov	r1, sl
  2aa15a:	f7d4 eb6e 	blx	27e838 <_stack+0x1fe838>
  2aa15e:	2800      	cmp	r0, #0
  2aa160:	d10f      	bne.n	2aa182 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x14e>
  2aa162:	6b29      	ldr	r1, [r5, #48]
  2aa164:	4650      	mov	r0, sl
  2aa166:	f7d4 eb9e 	blx	27e8a4 <_stack+0x1fe8a4>
  2aa16a:	1c01      	adds	r1, r0, #0
  2aa16c:	4640      	mov	r0, r8
  2aa16e:	f7d4 ef36 	blx	27efdc <_stack+0x1fefdc>
  2aa172:	4649      	mov	r1, r9
  2aa174:	f7d4 eb96 	blx	27e8a4 <_stack+0x1fe8a4>
  2aa178:	2100      	movs	r1, #0
  2aa17a:	f7d4 ee28 	blx	27edcc <_stack+0x1fedcc>
  2aa17e:	2800      	cmp	r0, #0
  2aa180:	d00e      	beq.n	2aa1a0 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x16c>
  2aa182:	ab34      	add	r3, sp, #208
  2aa184:	469a      	mov	sl, r3
  2aa186:	683b      	ldr	r3, [r7, #0]
  2aa188:	4650      	mov	r0, sl
  2aa18a:	1c39      	adds	r1, r7, #0
  2aa18c:	6ddb      	ldr	r3, [r3, #92]
  2aa18e:	4798      	blx	r3
  2aa190:	4651      	mov	r1, sl
  2aa192:	6888      	ldr	r0, [r1, #8]
  2aa194:	4641      	mov	r1, r8
  2aa196:	f7d4 eb86 	blx	27e8a4 <_stack+0x1fe8a4>
  2aa19a:	6120      	str	r0, [r4, #16]
  2aa19c:	6833      	ldr	r3, [r6, #0]
  2aa19e:	699c      	ldr	r4, [r3, #24]
  2aa1a0:	1c20      	adds	r0, r4, #0
  2aa1a2:	f7f9 fb5b 	bl	2a385c <_ZN16PhysicAttributes18GetPhysicInfoCountEv>
  2aa1a6:	af11      	add	r7, sp, #68
  2aa1a8:	2300      	movs	r3, #0
  2aa1aa:	9003      	str	r0, [sp, #12]
  2aa1ac:	9311      	str	r3, [sp, #68]
  2aa1ae:	607b      	str	r3, [r7, #4]
  2aa1b0:	60bb      	str	r3, [r7, #8]
  2aa1b2:	2800      	cmp	r0, #0
  2aa1b4:	dc00      	bgt.n	2aa1b8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x184>
  2aa1b6:	e151      	b.n	2aa45c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x428>
  2aa1b8:	228c      	movs	r2, #140
  2aa1ba:	0052      	lsls	r2, r2, #1
  2aa1bc:	446a      	add	r2, sp
  2aa1be:	469b      	mov	fp, r3
  2aa1c0:	2400      	movs	r4, #0
  2aa1c2:	4690      	mov	r8, r2
  2aa1c4:	e05a      	b.n	2aa27c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x248>
  2aa1c6:	6831      	ldr	r1, [r6, #0]
  2aa1c8:	9802      	ldr	r0, [sp, #8]
  2aa1ca:	680b      	ldr	r3, [r1, #0]
  2aa1cc:	6ddb      	ldr	r3, [r3, #92]
  2aa1ce:	4798      	blx	r3
  2aa1d0:	9b02      	ldr	r3, [sp, #8]
  2aa1d2:	493d      	ldr	r1, [pc, #244]	(2aa2c8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x294>)
  2aa1d4:	6818      	ldr	r0, [r3, #0]
  2aa1d6:	f7d4 efda 	blx	27f18c <_stack+0x1ff18c>
  2aa1da:	9902      	ldr	r1, [sp, #8]
  2aa1dc:	4682      	mov	sl, r0
  2aa1de:	6848      	ldr	r0, [r1, #4]
  2aa1e0:	4939      	ldr	r1, [pc, #228]	(2aa2c8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x294>)
  2aa1e2:	f7d4 efd4 	blx	27f18c <_stack+0x1ff18c>
  2aa1e6:	9a02      	ldr	r2, [sp, #8]
  2aa1e8:	4681      	mov	r9, r0
  2aa1ea:	4937      	ldr	r1, [pc, #220]	(2aa2c8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x294>)
  2aa1ec:	6890      	ldr	r0, [r2, #8]
  2aa1ee:	f7d4 efce 	blx	27f18c <_stack+0x1ff18c>
  2aa1f2:	4653      	mov	r3, sl
  2aa1f4:	4649      	mov	r1, r9
  2aa1f6:	603b      	str	r3, [r7, #0]
  2aa1f8:	6079      	str	r1, [r7, #4]
  2aa1fa:	60b8      	str	r0, [r7, #8]
  2aa1fc:	6833      	ldr	r3, [r6, #0]
  2aa1fe:	4652      	mov	r2, sl
  2aa200:	699b      	ldr	r3, [r3, #24]
  2aa202:	6b1b      	ldr	r3, [r3, #48]
  2aa204:	9301      	str	r3, [sp, #4]
  2aa206:	68a8      	ldr	r0, [r5, #8]
  2aa208:	6803      	ldr	r3, [r0, #0]
  2aa20a:	68c1      	ldr	r1, [r0, #12]
  2aa20c:	681b      	ldr	r3, [r3, #0]
  2aa20e:	3104      	adds	r1, #4
  2aa210:	469c      	mov	ip, r3
  2aa212:	4643      	mov	r3, r8
  2aa214:	601a      	str	r2, [r3, #0]
  2aa216:	464a      	mov	r2, r9
  2aa218:	605a      	str	r2, [r3, #4]
  2aa21a:	4642      	mov	r2, r8
  2aa21c:	47e0      	blx	ip
  2aa21e:	2800      	cmp	r0, #0
  2aa220:	d025      	beq.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa222:	9b04      	ldr	r3, [sp, #16]
  2aa224:	2b00      	cmp	r3, #0
  2aa226:	d004      	beq.n	2aa232 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x1fe>
  2aa228:	2000      	movs	r0, #0
  2aa22a:	5e1b      	ldrsh	r3, [r3, r0]
  2aa22c:	2b0a      	cmp	r3, #10
  2aa22e:	d100      	bne.n	2aa232 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x1fe>
  2aa230:	e0e7      	b.n	2aa402 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x3ce>
  2aa232:	2142      	movs	r1, #66
  2aa234:	5c6b      	ldrb	r3, [r5, r1]
  2aa236:	2b00      	cmp	r3, #0
  2aa238:	d100      	bne.n	2aa23c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x208>
  2aa23a:	e11d      	b.n	2aa478 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x444>
  2aa23c:	6a6a      	ldr	r2, [r5, #36]
  2aa23e:	4691      	mov	r9, r2
  2aa240:	9b01      	ldr	r3, [sp, #4]
  2aa242:	6830      	ldr	r0, [r6, #0]
  2aa244:	469a      	mov	sl, r3
  2aa246:	f7f3 fa95 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aa24a:	2041      	movs	r0, #65
  2aa24c:	5c2b      	ldrb	r3, [r5, r0]
  2aa24e:	44da      	add	sl, fp
  2aa250:	2b00      	cmp	r3, #0
  2aa252:	d13b      	bne.n	2aa2cc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x298>
  2aa254:	2142      	movs	r1, #66
  2aa256:	5c6b      	ldrb	r3, [r5, r1]
  2aa258:	2b00      	cmp	r3, #0
  2aa25a:	d137      	bne.n	2aa2cc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x298>
  2aa25c:	2394      	movs	r3, #148
  2aa25e:	4652      	mov	r2, sl
  2aa260:	4648      	mov	r0, r9
  2aa262:	58d1      	ldr	r1, [r2, r3]
  2aa264:	f7d4 ecbc 	blx	27ebe0 <_stack+0x1febe0>
  2aa268:	2800      	cmp	r0, #0
  2aa26a:	d000      	beq.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa26c:	e271      	b.n	2aa752 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x71e>
  2aa26e:	9b03      	ldr	r3, [sp, #12]
  2aa270:	22d0      	movs	r2, #208
  2aa272:	3401      	adds	r4, #1
  2aa274:	4493      	add	fp, r2
  2aa276:	42a3      	cmp	r3, r4
  2aa278:	dc00      	bgt.n	2aa27c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x248>
  2aa27a:	e0ef      	b.n	2aa45c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x428>
  2aa27c:	2c00      	cmp	r4, #0
  2aa27e:	d0a2      	beq.n	2aa1c6 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x192>
  2aa280:	1e61      	subs	r1, r4, #1
  2aa282:	6830      	ldr	r0, [r6, #0]
  2aa284:	f09c f992 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  2aa288:	9001      	str	r0, [sp, #4]
  2aa28a:	68c0      	ldr	r0, [r0, #12]
  2aa28c:	490e      	ldr	r1, [pc, #56]	(2aa2c8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x294>)
  2aa28e:	f7d4 ef7e 	blx	27f18c <_stack+0x1ff18c>
  2aa292:	9a01      	ldr	r2, [sp, #4]
  2aa294:	4682      	mov	sl, r0
  2aa296:	490c      	ldr	r1, [pc, #48]	(2aa2c8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x294>)
  2aa298:	6910      	ldr	r0, [r2, #16]
  2aa29a:	f7d4 ef78 	blx	27f18c <_stack+0x1ff18c>
  2aa29e:	9b01      	ldr	r3, [sp, #4]
  2aa2a0:	4681      	mov	r9, r0
  2aa2a2:	4909      	ldr	r1, [pc, #36]	(2aa2c8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x294>)
  2aa2a4:	6958      	ldr	r0, [r3, #20]
  2aa2a6:	f7d4 ef72 	blx	27f18c <_stack+0x1ff18c>
  2aa2aa:	4651      	mov	r1, sl
  2aa2ac:	464a      	mov	r2, r9
  2aa2ae:	6039      	str	r1, [r7, #0]
  2aa2b0:	607a      	str	r2, [r7, #4]
  2aa2b2:	60b8      	str	r0, [r7, #8]
  2aa2b4:	e7a2      	b.n	2aa1fc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x1c8>
  2aa2b6:	46c0      	nop			(mov r8, r8)
  2aa2b8:	003c9b3e 	.word	0x003c9b3e
  2aa2bc:	00001794 	.word	0x00001794
  2aa2c0:	000029ec 	.word	0x000029ec
  2aa2c4:	42200000 	.word	0x42200000
  2aa2c8:	3c23d70a 	.word	0x3c23d70a
  2aa2cc:	4652      	mov	r2, sl
  2aa2ce:	2390      	movs	r3, #144
  2aa2d0:	4648      	mov	r0, r9
  2aa2d2:	58d1      	ldr	r1, [r2, r3]
  2aa2d4:	f7d4 eab0 	blx	27e838 <_stack+0x1fe838>
  2aa2d8:	2800      	cmp	r0, #0
  2aa2da:	d0c8      	beq.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa2dc:	6830      	ldr	r0, [r6, #0]
  2aa2de:	f7f3 fa49 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aa2e2:	2800      	cmp	r0, #0
  2aa2e4:	d100      	bne.n	2aa2e8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x2b4>
  2aa2e6:	e22a      	b.n	2aa73e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x70a>
  2aa2e8:	4986      	ldr	r1, [pc, #536]	(2aa504 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x4d0>)
  2aa2ea:	68b8      	ldr	r0, [r7, #8]
  2aa2ec:	f7d4 ef4e 	blx	27f18c <_stack+0x1ff18c>
  2aa2f0:	4984      	ldr	r1, [pc, #528]	(2aa504 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x4d0>)
  2aa2f2:	f7d4 ee74 	blx	27efdc <_stack+0x1fefdc>
  2aa2f6:	1c01      	adds	r1, r0, #0
  2aa2f8:	4648      	mov	r0, r9
  2aa2fa:	f7d4 ec72 	blx	27ebe0 <_stack+0x1febe0>
  2aa2fe:	2800      	cmp	r0, #0
  2aa300:	d0b5      	beq.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa302:	6830      	ldr	r0, [r6, #0]
  2aa304:	f7f3 fa36 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aa308:	2800      	cmp	r0, #0
  2aa30a:	d100      	bne.n	2aa30e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x2da>
  2aa30c:	e1f8      	b.n	2aa700 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6cc>
  2aa30e:	68a8      	ldr	r0, [r5, #8]
  2aa310:	68c0      	ldr	r0, [r0, #12]
  2aa312:	9000      	str	r0, [sp, #0]
  2aa314:	6841      	ldr	r1, [r0, #4]
  2aa316:	9109      	str	r1, [sp, #36]
  2aa318:	68aa      	ldr	r2, [r5, #8]
  2aa31a:	1c08      	adds	r0, r1, #0
  2aa31c:	6d91      	ldr	r1, [r2, #88]
  2aa31e:	f7d4 ee5e 	blx	27efdc <_stack+0x1fefdc>
  2aa322:	9b00      	ldr	r3, [sp, #0]
  2aa324:	900c      	str	r0, [sp, #48]
  2aa326:	689b      	ldr	r3, [r3, #8]
  2aa328:	930a      	str	r3, [sp, #40]
  2aa32a:	68aa      	ldr	r2, [r5, #8]
  2aa32c:	1c18      	adds	r0, r3, #0
  2aa32e:	6dd1      	ldr	r1, [r2, #92]
  2aa330:	f7d4 ee54 	blx	27efdc <_stack+0x1fefdc>
  2aa334:	900d      	str	r0, [sp, #52]
  2aa336:	68ab      	ldr	r3, [r5, #8]
  2aa338:	9809      	ldr	r0, [sp, #36]
  2aa33a:	3360      	adds	r3, #96
  2aa33c:	930b      	str	r3, [sp, #44]
  2aa33e:	68aa      	ldr	r2, [r5, #8]
  2aa340:	6e11      	ldr	r1, [r2, #96]
  2aa342:	f7d4 ee4c 	blx	27efdc <_stack+0x1fefdc>
  2aa346:	9b0b      	ldr	r3, [sp, #44]
  2aa348:	900e      	str	r0, [sp, #56]
  2aa34a:	980a      	ldr	r0, [sp, #40]
  2aa34c:	6859      	ldr	r1, [r3, #4]
  2aa34e:	f7d4 ee46 	blx	27efdc <_stack+0x1fefdc>
  2aa352:	900f      	str	r0, [sp, #60]
  2aa354:	68a8      	ldr	r0, [r5, #8]
  2aa356:	3068      	adds	r0, #104
  2aa358:	900b      	str	r0, [sp, #44]
  2aa35a:	68aa      	ldr	r2, [r5, #8]
  2aa35c:	9809      	ldr	r0, [sp, #36]
  2aa35e:	6e91      	ldr	r1, [r2, #104]
  2aa360:	f7d4 ee3c 	blx	27efdc <_stack+0x1fefdc>
  2aa364:	9b0b      	ldr	r3, [sp, #44]
  2aa366:	9001      	str	r0, [sp, #4]
  2aa368:	980a      	ldr	r0, [sp, #40]
  2aa36a:	6859      	ldr	r1, [r3, #4]
  2aa36c:	f7d4 ee36 	blx	27efdc <_stack+0x1fefdc>
  2aa370:	9908      	ldr	r1, [sp, #32]
  2aa372:	4652      	mov	r2, sl
  2aa374:	23a4      	movs	r3, #164
  2aa376:	68c9      	ldr	r1, [r1, #12]
  2aa378:	468c      	mov	ip, r1
  2aa37a:	990c      	ldr	r1, [sp, #48]
  2aa37c:	50d1      	str	r1, [r2, r3]
  2aa37e:	990d      	ldr	r1, [sp, #52]
  2aa380:	23a8      	movs	r3, #168
  2aa382:	50d1      	str	r1, [r2, r3]
  2aa384:	4661      	mov	r1, ip
  2aa386:	23ac      	movs	r3, #172
  2aa388:	50d1      	str	r1, [r2, r3]
  2aa38a:	9a08      	ldr	r2, [sp, #32]
  2aa38c:	4651      	mov	r1, sl
  2aa38e:	23b0      	movs	r3, #176
  2aa390:	6912      	ldr	r2, [r2, #16]
  2aa392:	4694      	mov	ip, r2
  2aa394:	9a0e      	ldr	r2, [sp, #56]
  2aa396:	50ca      	str	r2, [r1, r3]
  2aa398:	9a0f      	ldr	r2, [sp, #60]
  2aa39a:	23b4      	movs	r3, #180
  2aa39c:	50ca      	str	r2, [r1, r3]
  2aa39e:	4662      	mov	r2, ip
  2aa3a0:	23b8      	movs	r3, #184
  2aa3a2:	50ca      	str	r2, [r1, r3]
  2aa3a4:	9b08      	ldr	r3, [sp, #32]
  2aa3a6:	9a01      	ldr	r2, [sp, #4]
  2aa3a8:	69db      	ldr	r3, [r3, #28]
  2aa3aa:	469c      	mov	ip, r3
  2aa3ac:	23bc      	movs	r3, #188
  2aa3ae:	50ca      	str	r2, [r1, r3]
  2aa3b0:	23c0      	movs	r3, #192
  2aa3b2:	50c8      	str	r0, [r1, r3]
  2aa3b4:	4660      	mov	r0, ip
  2aa3b6:	23c4      	movs	r3, #196
  2aa3b8:	50c8      	str	r0, [r1, r3]
  2aa3ba:	2142      	movs	r1, #66
  2aa3bc:	5c6a      	ldrb	r2, [r5, r1]
  2aa3be:	4650      	mov	r0, sl
  2aa3c0:	23c8      	movs	r3, #200
  2aa3c2:	54c2      	strb	r2, [r0, r3]
  2aa3c4:	2190      	movs	r1, #144
  2aa3c6:	464a      	mov	r2, r9
  2aa3c8:	5042      	str	r2, [r0, r1]
  2aa3ca:	ab2e      	add	r3, sp, #184
  2aa3cc:	1c18      	adds	r0, r3, #0
  2aa3ce:	9906      	ldr	r1, [sp, #24]
  2aa3d0:	4699      	mov	r9, r3
  2aa3d2:	f7fc faf7 	bl	2a69c4 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv>
  2aa3d6:	9b2e      	ldr	r3, [sp, #184]
  2aa3d8:	4650      	mov	r0, sl
  2aa3da:	4649      	mov	r1, r9
  2aa3dc:	6283      	str	r3, [r0, #40]
  2aa3de:	684b      	ldr	r3, [r1, #4]
  2aa3e0:	62c3      	str	r3, [r0, #44]
  2aa3e2:	688b      	ldr	r3, [r1, #8]
  2aa3e4:	2190      	movs	r1, #144
  2aa3e6:	5842      	ldr	r2, [r0, r1]
  2aa3e8:	6303      	str	r3, [r0, #48]
  2aa3ea:	6833      	ldr	r3, [r6, #0]
  2aa3ec:	699b      	ldr	r3, [r3, #24]
  2aa3ee:	60da      	str	r2, [r3, #12]
  2aa3f0:	6833      	ldr	r3, [r6, #0]
  2aa3f2:	6a82      	ldr	r2, [r0, #40]
  2aa3f4:	699b      	ldr	r3, [r3, #24]
  2aa3f6:	615a      	str	r2, [r3, #20]
  2aa3f8:	6ac2      	ldr	r2, [r0, #44]
  2aa3fa:	619a      	str	r2, [r3, #24]
  2aa3fc:	6b02      	ldr	r2, [r0, #48]
  2aa3fe:	61da      	str	r2, [r3, #28]
  2aa400:	e735      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa402:	6830      	ldr	r0, [r6, #0]
  2aa404:	f7f3 fa1c 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2aa408:	2800      	cmp	r0, #0
  2aa40a:	d129      	bne.n	2aa460 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x42c>
  2aa40c:	6830      	ldr	r0, [r6, #0]
  2aa40e:	f7f3 f9b1 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aa412:	2800      	cmp	r0, #0
  2aa414:	d100      	bne.n	2aa418 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x3e4>
  2aa416:	e72a      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa418:	6830      	ldr	r0, [r6, #0]
  2aa41a:	f09c f8d5 	bl	3465c8 <_ZNK7Vehicle9isOnWaterEv>
  2aa41e:	2800      	cmp	r0, #0
  2aa420:	d100      	bne.n	2aa424 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x3f0>
  2aa422:	e724      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa424:	6833      	ldr	r3, [r6, #0]
  2aa426:	aa25      	add	r2, sp, #148
  2aa428:	4692      	mov	sl, r2
  2aa42a:	699b      	ldr	r3, [r3, #24]
  2aa42c:	4699      	mov	r9, r3
  2aa42e:	9805      	ldr	r0, [sp, #20]
  2aa430:	4b35      	ldr	r3, [pc, #212]	(2aa508 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x4d4>)
  2aa432:	3401      	adds	r4, #1
  2aa434:	58c3      	ldr	r3, [r0, r3]
  2aa436:	4650      	mov	r0, sl
  2aa438:	681a      	ldr	r2, [r3, #0]
  2aa43a:	2396      	movs	r3, #150
  2aa43c:	005b      	lsls	r3, r3, #1
  2aa43e:	58d1      	ldr	r1, [r2, r3]
  2aa440:	9b08      	ldr	r3, [sp, #32]
  2aa442:	699a      	ldr	r2, [r3, #24]
  2aa444:	f7fe fc50 	bl	2a8ce8 <_ZNK6glitch5scene10CBatchMesh16getSegmentCenterEPv>
  2aa448:	4650      	mov	r0, sl
  2aa44a:	6883      	ldr	r3, [r0, #8]
  2aa44c:	4649      	mov	r1, r9
  2aa44e:	22d0      	movs	r2, #208
  2aa450:	608b      	str	r3, [r1, #8]
  2aa452:	9b03      	ldr	r3, [sp, #12]
  2aa454:	4493      	add	fp, r2
  2aa456:	42a3      	cmp	r3, r4
  2aa458:	dd00      	ble.n	2aa45c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x428>
  2aa45a:	e70f      	b.n	2aa27c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x248>
  2aa45c:	682c      	ldr	r4, [r5, #0]
  2aa45e:	e607      	b.n	2aa070 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x3c>
  2aa460:	6830      	ldr	r0, [r6, #0]
  2aa462:	f061 fe6f 	bl	30c144 <_ZNK9Character9isInWaterEv>
  2aa466:	2800      	cmp	r0, #0
  2aa468:	d100      	bne.n	2aa46c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x438>
  2aa46a:	e700      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa46c:	6833      	ldr	r3, [r6, #0]
  2aa46e:	699b      	ldr	r3, [r3, #24]
  2aa470:	4699      	mov	r9, r3
  2aa472:	ab28      	add	r3, sp, #160
  2aa474:	469a      	mov	sl, r3
  2aa476:	e7da      	b.n	2aa42e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x3fa>
  2aa478:	9806      	ldr	r0, [sp, #24]
  2aa47a:	1c39      	adds	r1, r7, #0
  2aa47c:	f7f8 ff5a 	bl	2a3334 <_ZN21ManagedBroadPhasePair15getGroundHeightERKN6glitch4core8vector3dIfEE>
  2aa480:	4681      	mov	r9, r0
  2aa482:	e6dd      	b.n	2aa240 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x20c>
  2aa484:	4a21      	ldr	r2, [pc, #132]	(2aa50c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x4d8>)
  2aa486:	9b05      	ldr	r3, [sp, #20]
  2aa488:	9201      	str	r2, [sp, #4]
  2aa48a:	589a      	ldr	r2, [r3, r2]
  2aa48c:	6813      	ldr	r3, [r2, #0]
  2aa48e:	6852      	ldr	r2, [r2, #4]
  2aa490:	1ad2      	subs	r2, r2, r3
  2aa492:	1092      	asrs	r2, r2, #2
  2aa494:	2a00      	cmp	r2, #0
  2aa496:	d079      	beq.n	2aa58c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x558>
  2aa498:	2090      	movs	r0, #144
  2aa49a:	4683      	mov	fp, r0
  2aa49c:	466a      	mov	r2, sp
  2aa49e:	2093      	movs	r0, #147
  2aa4a0:	2100      	movs	r1, #0
  2aa4a2:	3244      	adds	r2, #68
  2aa4a4:	0080      	lsls	r0, r0, #2
  2aa4a6:	9102      	str	r1, [sp, #8]
  2aa4a8:	2684      	movs	r6, #132
  2aa4aa:	9203      	str	r2, [sp, #12]
  2aa4ac:	9004      	str	r0, [sp, #16]
  2aa4ae:	0089      	lsls	r1, r1, #2
  2aa4b0:	58cc      	ldr	r4, [r1, r3]
  2aa4b2:	69a3      	ldr	r3, [r4, #24]
  2aa4b4:	2b00      	cmp	r3, #0
  2aa4b6:	d05c      	beq.n	2aa572 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x53e>
  2aa4b8:	27d0      	movs	r7, #208
  2aa4ba:	2500      	movs	r5, #0
  2aa4bc:	e001      	b.n	2aa4c2 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x48e>
  2aa4be:	37d0      	adds	r7, #208
  2aa4c0:	464d      	mov	r5, r9
  2aa4c2:	59a3      	ldr	r3, [r4, r6]
  2aa4c4:	429d      	cmp	r5, r3
  2aa4c6:	da23      	bge.n	2aa510 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x4dc>
  2aa4c8:	69a3      	ldr	r3, [r4, #24]
  2aa4ca:	1c69      	adds	r1, r5, #1
  2aa4cc:	4689      	mov	r9, r1
  2aa4ce:	6b1b      	ldr	r3, [r3, #48]
  2aa4d0:	1c29      	adds	r1, r5, #0
  2aa4d2:	1c20      	adds	r0, r4, #0
  2aa4d4:	19db      	adds	r3, r3, r7
  2aa4d6:	1c1a      	adds	r2, r3, #0
  2aa4d8:	445a      	add	r2, fp
  2aa4da:	6812      	ldr	r2, [r2, #0]
  2aa4dc:	4698      	mov	r8, r3
  2aa4de:	4692      	mov	sl, r2
  2aa4e0:	f09c f864 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  2aa4e4:	1c03      	adds	r3, r0, #0
  2aa4e6:	6959      	ldr	r1, [r3, #20]
  2aa4e8:	4650      	mov	r0, sl
  2aa4ea:	f7d4 e9a6 	blx	27e838 <_stack+0x1fe838>
  2aa4ee:	2800      	cmp	r0, #0
  2aa4f0:	d0e5      	beq.n	2aa4be <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x48a>
  2aa4f2:	1c29      	adds	r1, r5, #0
  2aa4f4:	1c20      	adds	r0, r4, #0
  2aa4f6:	f09c f859 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  2aa4fa:	4641      	mov	r1, r8
  2aa4fc:	4459      	add	r1, fp
  2aa4fe:	680b      	ldr	r3, [r1, #0]
  2aa500:	6143      	str	r3, [r0, #20]
  2aa502:	e7dc      	b.n	2aa4be <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x48a>
  2aa504:	42c80000 	.word	0x42c80000
  2aa508:	000029ec 	.word	0x000029ec
  2aa50c:	0000254c 	.word	0x0000254c
  2aa510:	6823      	ldr	r3, [r4, #0]
  2aa512:	9803      	ldr	r0, [sp, #12]
  2aa514:	1c21      	adds	r1, r4, #0
  2aa516:	6ddb      	ldr	r3, [r3, #92]
  2aa518:	4798      	blx	r3
  2aa51a:	2284      	movs	r2, #132
  2aa51c:	58a0      	ldr	r0, [r4, r2]
  2aa51e:	2700      	movs	r7, #0
  2aa520:	2800      	cmp	r0, #0
  2aa522:	dd0f      	ble.n	2aa544 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x510>
  2aa524:	2500      	movs	r5, #0
  2aa526:	2700      	movs	r7, #0
  2aa528:	1c29      	adds	r1, r5, #0
  2aa52a:	1c20      	adds	r0, r4, #0
  2aa52c:	f09c f83e 	bl	3465ac <_ZN7Vehicle8getWheelEi>
  2aa530:	1c03      	adds	r3, r0, #0
  2aa532:	6959      	ldr	r1, [r3, #20]
  2aa534:	1c38      	adds	r0, r7, #0
  2aa536:	f7d4 ed52 	blx	27efdc <_stack+0x1fefdc>
  2aa53a:	1c07      	adds	r7, r0, #0
  2aa53c:	59a0      	ldr	r0, [r4, r6]
  2aa53e:	3501      	adds	r5, #1
  2aa540:	4285      	cmp	r5, r0
  2aa542:	dbf1      	blt.n	2aa528 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x4f4>
  2aa544:	f7d4 ec24 	blx	27ed90 <_stack+0x1fed90>
  2aa548:	1c01      	adds	r1, r0, #0
  2aa54a:	1c38      	adds	r0, r7, #0
  2aa54c:	f7d4 edb2 	blx	27f0b4 <_stack+0x1ff0b4>
  2aa550:	9b04      	ldr	r3, [sp, #16]
  2aa552:	58e1      	ldr	r1, [r4, r3]
  2aa554:	f7d4 e9a6 	blx	27e8a4 <_stack+0x1fe8a4>
  2aa558:	9903      	ldr	r1, [sp, #12]
  2aa55a:	23a4      	movs	r3, #164
  2aa55c:	6088      	str	r0, [r1, #8]
  2aa55e:	6920      	ldr	r0, [r4, #16]
  2aa560:	6802      	ldr	r2, [r0, #0]
  2aa562:	58d3      	ldr	r3, [r2, r3]
  2aa564:	4798      	blx	r3
  2aa566:	6920      	ldr	r0, [r4, #16]
  2aa568:	23b8      	movs	r3, #184
  2aa56a:	2100      	movs	r1, #0
  2aa56c:	6802      	ldr	r2, [r0, #0]
  2aa56e:	58d3      	ldr	r3, [r2, r3]
  2aa570:	4798      	blx	r3
  2aa572:	9a02      	ldr	r2, [sp, #8]
  2aa574:	9b05      	ldr	r3, [sp, #20]
  2aa576:	9801      	ldr	r0, [sp, #4]
  2aa578:	3201      	adds	r2, #1
  2aa57a:	9202      	str	r2, [sp, #8]
  2aa57c:	1c11      	adds	r1, r2, #0
  2aa57e:	581a      	ldr	r2, [r3, r0]
  2aa580:	6813      	ldr	r3, [r2, #0]
  2aa582:	6852      	ldr	r2, [r2, #4]
  2aa584:	1ad2      	subs	r2, r2, r3
  2aa586:	1092      	asrs	r2, r2, #2
  2aa588:	4291      	cmp	r1, r2
  2aa58a:	d390      	bcc.n	2aa4ae <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x47a>
  2aa58c:	9905      	ldr	r1, [sp, #20]
  2aa58e:	9a07      	ldr	r2, [sp, #28]
  2aa590:	2090      	movs	r0, #144
  2aa592:	4680      	mov	r8, r0
  2aa594:	588b      	ldr	r3, [r1, r2]
  2aa596:	48ad      	ldr	r0, [pc, #692]	(2aa84c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x818>)
  2aa598:	4aad      	ldr	r2, [pc, #692]	(2aa850 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x81c>)
  2aa59a:	681b      	ldr	r3, [r3, #0]
  2aa59c:	2796      	movs	r7, #150
  2aa59e:	007f      	lsls	r7, r7, #1
  2aa5a0:	681c      	ldr	r4, [r3, #0]
  2aa5a2:	2101      	movs	r1, #1
  2aa5a4:	46ba      	mov	sl, r7
  2aa5a6:	468b      	mov	fp, r1
  2aa5a8:	2640      	movs	r6, #64
  2aa5aa:	9002      	str	r0, [sp, #8]
  2aa5ac:	4691      	mov	r9, r2
  2aa5ae:	9f05      	ldr	r7, [sp, #20]
  2aa5b0:	429c      	cmp	r4, r3
  2aa5b2:	d02c      	beq.n	2aa60e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5da>
  2aa5b4:	68a3      	ldr	r3, [r4, #8]
  2aa5b6:	4640      	mov	r0, r8
  2aa5b8:	68db      	ldr	r3, [r3, #12]
  2aa5ba:	581b      	ldr	r3, [r3, r0]
  2aa5bc:	699b      	ldr	r3, [r3, #24]
  2aa5be:	1c59      	adds	r1, r3, #1
  2aa5c0:	d010      	beq.n	2aa5e4 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5b0>
  2aa5c2:	4648      	mov	r0, r9
  2aa5c4:	583a      	ldr	r2, [r7, r0]
  2aa5c6:	4651      	mov	r1, sl
  2aa5c8:	6812      	ldr	r2, [r2, #0]
  2aa5ca:	5852      	ldr	r2, [r2, r1]
  2aa5cc:	6f11      	ldr	r1, [r2, #112]
  2aa5ce:	6892      	ldr	r2, [r2, #8]
  2aa5d0:	434b      	muls	r3, r1
  2aa5d2:	18d3      	adds	r3, r2, r3
  2aa5d4:	6adb      	ldr	r3, [r3, #44]
  2aa5d6:	2b00      	cmp	r3, #0
  2aa5d8:	d004      	beq.n	2aa5e4 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5b0>
  2aa5da:	2200      	movs	r2, #0
  2aa5dc:	5e9b      	ldrsh	r3, [r3, r2]
  2aa5de:	2b0a      	cmp	r3, #10
  2aa5e0:	d100      	bne.n	2aa5e4 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5b0>
  2aa5e2:	e074      	b.n	2aa6ce <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x69a>
  2aa5e4:	1c20      	adds	r0, r4, #0
  2aa5e6:	3008      	adds	r0, #8
  2aa5e8:	f7fc fcec 	bl	2a6fc4 <_ZN21ManagedBroadPhasePair15isIntersectingZEv>
  2aa5ec:	2500      	movs	r5, #0
  2aa5ee:	2800      	cmp	r0, #0
  2aa5f0:	d000      	beq.n	2aa5f4 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5c0>
  2aa5f2:	e06c      	b.n	2aa6ce <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x69a>
  2aa5f4:	5da3      	ldrb	r3, [r4, r6]
  2aa5f6:	2b00      	cmp	r3, #0
  2aa5f8:	d000      	beq.n	2aa5fc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5c8>
  2aa5fa:	e06d      	b.n	2aa6d8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6a4>
  2aa5fc:	2d00      	cmp	r5, #0
  2aa5fe:	d000      	beq.n	2aa602 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5ce>
  2aa600:	e075      	b.n	2aa6ee <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6ba>
  2aa602:	9807      	ldr	r0, [sp, #28]
  2aa604:	6824      	ldr	r4, [r4, #0]
  2aa606:	583b      	ldr	r3, [r7, r0]
  2aa608:	681b      	ldr	r3, [r3, #0]
  2aa60a:	429c      	cmp	r4, r3
  2aa60c:	d1d2      	bne.n	2aa5b4 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x580>
  2aa60e:	9b01      	ldr	r3, [sp, #4]
  2aa610:	9905      	ldr	r1, [sp, #20]
  2aa612:	58ca      	ldr	r2, [r1, r3]
  2aa614:	6813      	ldr	r3, [r2, #0]
  2aa616:	6852      	ldr	r2, [r2, #4]
  2aa618:	1ad2      	subs	r2, r2, r3
  2aa61a:	1092      	asrs	r2, r2, #2
  2aa61c:	2a00      	cmp	r2, #0
  2aa61e:	d040      	beq.n	2aa6a2 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x66e>
  2aa620:	20d1      	movs	r0, #209
  2aa622:	0081      	lsls	r1, r0, #2
  2aa624:	20fe      	movs	r0, #254
  2aa626:	2240      	movs	r2, #64
  2aa628:	0580      	lsls	r0, r0, #22
  2aa62a:	2700      	movs	r7, #0
  2aa62c:	4688      	mov	r8, r1
  2aa62e:	ac11      	add	r4, sp, #68
  2aa630:	4693      	mov	fp, r2
  2aa632:	4682      	mov	sl, r0
  2aa634:	00ba      	lsls	r2, r7, #2
  2aa636:	58d5      	ldr	r5, [r2, r3]
  2aa638:	2d00      	cmp	r5, #0
  2aa63a:	d028      	beq.n	2aa68e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x65a>
  2aa63c:	4641      	mov	r1, r8
  2aa63e:	586b      	ldr	r3, [r5, r1]
  2aa640:	2b00      	cmp	r3, #0
  2aa642:	d024      	beq.n	2aa68e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x65a>
  2aa644:	2100      	movs	r1, #0
  2aa646:	2240      	movs	r2, #64
  2aa648:	1c20      	adds	r0, r4, #0
  2aa64a:	f7d4 e986 	blx	27e958 <_stack+0x1fe958>
  2aa64e:	4652      	mov	r2, sl
  2aa650:	465b      	mov	r3, fp
  2aa652:	2001      	movs	r0, #1
  2aa654:	6022      	str	r2, [r4, #0]
  2aa656:	6162      	str	r2, [r4, #20]
  2aa658:	62a2      	str	r2, [r4, #40]
  2aa65a:	63e2      	str	r2, [r4, #60]
  2aa65c:	4641      	mov	r1, r8
  2aa65e:	54e0      	strb	r0, [r4, r3]
  2aa660:	586e      	ldr	r6, [r5, r1]
  2aa662:	1c30      	adds	r0, r6, #0
  2aa664:	f13f f804 	bl	3e9670 <_ZNK6glitch5scene10ISceneNode9getParentEv>
  2aa668:	6803      	ldr	r3, [r0, #0]
  2aa66a:	6b9b      	ldr	r3, [r3, #56]
  2aa66c:	4798      	blx	r3
  2aa66e:	6833      	ldr	r3, [r6, #0]
  2aa670:	4681      	mov	r9, r0
  2aa672:	1c30      	adds	r0, r6, #0
  2aa674:	6c1b      	ldr	r3, [r3, #64]
  2aa676:	4798      	blx	r3
  2aa678:	1c22      	adds	r2, r4, #0
  2aa67a:	1c01      	adds	r1, r0, #0
  2aa67c:	4648      	mov	r0, r9
  2aa67e:	f7fa fdf5 	bl	2a526c <_ZNK6glitch4core6detail12CMatrix4BaseIfE6mult34ERKS3_RS3_>
  2aa682:	22d2      	movs	r2, #210
  2aa684:	0092      	lsls	r2, r2, #2
  2aa686:	18a8      	adds	r0, r5, r2
  2aa688:	1c21      	adds	r1, r4, #0
  2aa68a:	f7f9 f919 	bl	2a38c0 <_ZN13CollisionMesh9transformERKN6glitch4core8CMatrix4IfEE>
  2aa68e:	9b05      	ldr	r3, [sp, #20]
  2aa690:	9801      	ldr	r0, [sp, #4]
  2aa692:	3701      	adds	r7, #1
  2aa694:	581a      	ldr	r2, [r3, r0]
  2aa696:	6813      	ldr	r3, [r2, #0]
  2aa698:	6852      	ldr	r2, [r2, #4]
  2aa69a:	1ad2      	subs	r2, r2, r3
  2aa69c:	1092      	asrs	r2, r2, #2
  2aa69e:	4297      	cmp	r7, r2
  2aa6a0:	d3c8      	bcc.n	2aa634 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x600>
  2aa6a2:	4b6c      	ldr	r3, [pc, #432]	(2aa854 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x820>)
  2aa6a4:	9905      	ldr	r1, [sp, #20]
  2aa6a6:	58cc      	ldr	r4, [r1, r3]
  2aa6a8:	6820      	ldr	r0, [r4, #0]
  2aa6aa:	3004      	adds	r0, #4
  2aa6ac:	f7e4 f850 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2aa6b0:	2800      	cmp	r0, #0
  2aa6b2:	d100      	bne.n	2aa6b6 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x682>
  2aa6b4:	e099      	b.n	2aa7ea <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x7b6>
  2aa6b6:	9905      	ldr	r1, [sp, #20]
  2aa6b8:	4b67      	ldr	r3, [pc, #412]	(2aa858 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x824>)
  2aa6ba:	2200      	movs	r2, #0
  2aa6bc:	b049      	add	sp, #292
  2aa6be:	18cb      	adds	r3, r1, r3
  2aa6c0:	625a      	str	r2, [r3, #36]
  2aa6c2:	bc3c      	pop	{r2, r3, r4, r5}
  2aa6c4:	4690      	mov	r8, r2
  2aa6c6:	4699      	mov	r9, r3
  2aa6c8:	46a2      	mov	sl, r4
  2aa6ca:	46ab      	mov	fp, r5
  2aa6cc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2aa6ce:	5da3      	ldrb	r3, [r4, r6]
  2aa6d0:	2501      	movs	r5, #1
  2aa6d2:	2b00      	cmp	r3, #0
  2aa6d4:	d100      	bne.n	2aa6d8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6a4>
  2aa6d6:	e791      	b.n	2aa5fc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5c8>
  2aa6d8:	2d00      	cmp	r5, #0
  2aa6da:	d000      	beq.n	2aa6de <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6aa>
  2aa6dc:	e791      	b.n	2aa602 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5ce>
  2aa6de:	9802      	ldr	r0, [sp, #8]
  2aa6e0:	68a1      	ldr	r1, [r4, #8]
  2aa6e2:	583b      	ldr	r3, [r7, r0]
  2aa6e4:	6818      	ldr	r0, [r3, #0]
  2aa6e6:	f2c2 f965 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  2aa6ea:	55a5      	strb	r5, [r4, r6]
  2aa6ec:	e789      	b.n	2aa602 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5ce>
  2aa6ee:	9902      	ldr	r1, [sp, #8]
  2aa6f0:	587b      	ldr	r3, [r7, r1]
  2aa6f2:	68a1      	ldr	r1, [r4, #8]
  2aa6f4:	6818      	ldr	r0, [r3, #0]
  2aa6f6:	f2c2 f95d 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  2aa6fa:	465a      	mov	r2, fp
  2aa6fc:	55a2      	strb	r2, [r4, r6]
  2aa6fe:	e780      	b.n	2aa602 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x5ce>
  2aa700:	6830      	ldr	r0, [r6, #0]
  2aa702:	f7f3 f89d 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2aa706:	2800      	cmp	r0, #0
  2aa708:	d100      	bne.n	2aa70c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6d8>
  2aa70a:	e137      	b.n	2aa97c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x948>
  2aa70c:	6830      	ldr	r0, [r6, #0]
  2aa70e:	4b53      	ldr	r3, [pc, #332]	(2aa85c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x828>)
  2aa710:	5cc3      	ldrb	r3, [r0, r3]
  2aa712:	2b00      	cmp	r3, #0
  2aa714:	d10d      	bne.n	2aa732 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6fe>
  2aa716:	4b52      	ldr	r3, [pc, #328]	(2aa860 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x82c>)
  2aa718:	5cc3      	ldrb	r3, [r0, r3]
  2aa71a:	2b00      	cmp	r3, #0
  2aa71c:	d109      	bne.n	2aa732 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6fe>
  2aa71e:	238b      	movs	r3, #139
  2aa720:	00db      	lsls	r3, r3, #3
  2aa722:	5cc3      	ldrb	r3, [r0, r3]
  2aa724:	2b00      	cmp	r3, #0
  2aa726:	d104      	bne.n	2aa732 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6fe>
  2aa728:	4b4e      	ldr	r3, [pc, #312]	(2aa864 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x830>)
  2aa72a:	5cc3      	ldrb	r3, [r0, r3]
  2aa72c:	2b00      	cmp	r3, #0
  2aa72e:	d100      	bne.n	2aa732 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x6fe>
  2aa730:	e5ed      	b.n	2aa30e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x2da>
  2aa732:	f7f3 f89f 	bl	29d874 <_ZN17GameObjectManager12isProjectileEPK11LevelObject>
  2aa736:	2800      	cmp	r0, #0
  2aa738:	d100      	bne.n	2aa73c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x708>
  2aa73a:	e598      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa73c:	e5e7      	b.n	2aa30e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x2da>
  2aa73e:	6be9      	ldr	r1, [r5, #60]
  2aa740:	6b28      	ldr	r0, [r5, #48]
  2aa742:	f7d4 ec4c 	blx	27efdc <_stack+0x1fefdc>
  2aa746:	21fc      	movs	r1, #252
  2aa748:	0589      	lsls	r1, r1, #22
  2aa74a:	f7d4 ed20 	blx	27f18c <_stack+0x1ff18c>
  2aa74e:	1c01      	adds	r1, r0, #0
  2aa750:	e5d2      	b.n	2aa2f8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x2c4>
  2aa752:	6830      	ldr	r0, [r6, #0]
  2aa754:	f7f3 f80e 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2aa758:	2800      	cmp	r0, #0
  2aa75a:	d100      	bne.n	2aa75e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x72a>
  2aa75c:	e140      	b.n	2aa9e0 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9ac>
  2aa75e:	68bb      	ldr	r3, [r7, #8]
  2aa760:	4941      	ldr	r1, [pc, #260]	(2aa868 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x834>)
  2aa762:	1c18      	adds	r0, r3, #0
  2aa764:	9301      	str	r3, [sp, #4]
  2aa766:	f7d4 ed12 	blx	27f18c <_stack+0x1ff18c>
  2aa76a:	1c01      	adds	r1, r0, #0
  2aa76c:	4648      	mov	r0, r9
  2aa76e:	f7d4 e864 	blx	27e838 <_stack+0x1fe838>
  2aa772:	2800      	cmp	r0, #0
  2aa774:	d100      	bne.n	2aa778 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x744>
  2aa776:	e57a      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa778:	4b3c      	ldr	r3, [pc, #240]	(2aa86c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x838>)
  2aa77a:	9805      	ldr	r0, [sp, #20]
  2aa77c:	6832      	ldr	r2, [r6, #0]
  2aa77e:	58c1      	ldr	r1, [r0, r3]
  2aa780:	2324      	movs	r3, #36
  2aa782:	5cd3      	ldrb	r3, [r2, r3]
  2aa784:	5ccb      	ldrb	r3, [r1, r3]
  2aa786:	061b      	lsls	r3, r3, #24
  2aa788:	161b      	asrs	r3, r3, #24
  2aa78a:	9309      	str	r3, [sp, #36]
  2aa78c:	2b05      	cmp	r3, #5
  2aa78e:	d100      	bne.n	2aa792 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x75e>
  2aa790:	e1aa      	b.n	2aaae8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xab4>
  2aa792:	4937      	ldr	r1, [pc, #220]	(2aa870 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x83c>)
  2aa794:	9801      	ldr	r0, [sp, #4]
  2aa796:	f7d4 ecfa 	blx	27f18c <_stack+0x1ff18c>
  2aa79a:	6be9      	ldr	r1, [r5, #60]
  2aa79c:	f7d4 ec1e 	blx	27efdc <_stack+0x1fefdc>
  2aa7a0:	9a09      	ldr	r2, [sp, #36]
  2aa7a2:	2100      	movs	r1, #0
  2aa7a4:	2a06      	cmp	r2, #6
  2aa7a6:	d000      	beq.n	2aa7aa <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x776>
  2aa7a8:	4932      	ldr	r1, [pc, #200]	(2aa874 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x840>)
  2aa7aa:	f7d4 ec18 	blx	27efdc <_stack+0x1fefdc>
  2aa7ae:	1c01      	adds	r1, r0, #0
  2aa7b0:	4648      	mov	r0, r9
  2aa7b2:	f7d4 e878 	blx	27e8a4 <_stack+0x1fe8a4>
  2aa7b6:	2394      	movs	r3, #148
  2aa7b8:	4651      	mov	r1, sl
  2aa7ba:	50c8      	str	r0, [r1, r3]
  2aa7bc:	466a      	mov	r2, sp
  2aa7be:	32ac      	adds	r2, #172
  2aa7c0:	1c10      	adds	r0, r2, #0
  2aa7c2:	9906      	ldr	r1, [sp, #24]
  2aa7c4:	9201      	str	r2, [sp, #4]
  2aa7c6:	f7fc f8fd 	bl	2a69c4 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv>
  2aa7ca:	9a2b      	ldr	r2, [sp, #172]
  2aa7cc:	4650      	mov	r0, sl
  2aa7ce:	2398      	movs	r3, #152
  2aa7d0:	50c2      	str	r2, [r0, r3]
  2aa7d2:	9901      	ldr	r1, [sp, #4]
  2aa7d4:	239c      	movs	r3, #156
  2aa7d6:	684a      	ldr	r2, [r1, #4]
  2aa7d8:	50c2      	str	r2, [r0, r3]
  2aa7da:	688a      	ldr	r2, [r1, #8]
  2aa7dc:	23a0      	movs	r3, #160
  2aa7de:	50c2      	str	r2, [r0, r3]
  2aa7e0:	6833      	ldr	r3, [r6, #0]
  2aa7e2:	464a      	mov	r2, r9
  2aa7e4:	699b      	ldr	r3, [r3, #24]
  2aa7e6:	611a      	str	r2, [r3, #16]
  2aa7e8:	e541      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa7ea:	6823      	ldr	r3, [r4, #0]
  2aa7ec:	1d18      	adds	r0, r3, #4
  2aa7ee:	685b      	ldr	r3, [r3, #4]
  2aa7f0:	6fdb      	ldr	r3, [r3, #124]
  2aa7f2:	4798      	blx	r3
  2aa7f4:	2800      	cmp	r0, #0
  2aa7f6:	d100      	bne.n	2aa7fa <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x7c6>
  2aa7f8:	e75d      	b.n	2aa6b6 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x682>
  2aa7fa:	6826      	ldr	r6, [r4, #0]
  2aa7fc:	69f0      	ldr	r0, [r6, #28]
  2aa7fe:	f7f9 f82d 	bl	2a385c <_ZN16PhysicAttributes18GetPhysicInfoCountEv>
  2aa802:	2800      	cmp	r0, #0
  2aa804:	dd0b      	ble.n	2aa81e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x7ea>
  2aa806:	4c1c      	ldr	r4, [pc, #112]	(2aa878 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x844>)
  2aa808:	2200      	movs	r2, #0
  2aa80a:	2300      	movs	r3, #0
  2aa80c:	69f1      	ldr	r1, [r6, #28]
  2aa80e:	3301      	adds	r3, #1
  2aa810:	6b09      	ldr	r1, [r1, #48]
  2aa812:	1889      	adds	r1, r1, r2
  2aa814:	31cc      	adds	r1, #204
  2aa816:	600c      	str	r4, [r1, #0]
  2aa818:	32d0      	adds	r2, #208
  2aa81a:	4283      	cmp	r3, r0
  2aa81c:	d1f6      	bne.n	2aa80c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x7d8>
  2aa81e:	9b05      	ldr	r3, [sp, #20]
  2aa820:	9801      	ldr	r0, [sp, #4]
  2aa822:	581a      	ldr	r2, [r3, r0]
  2aa824:	6813      	ldr	r3, [r2, #0]
  2aa826:	6852      	ldr	r2, [r2, #4]
  2aa828:	1ad2      	subs	r2, r2, r3
  2aa82a:	1092      	asrs	r2, r2, #2
  2aa82c:	2a00      	cmp	r2, #0
  2aa82e:	d100      	bne.n	2aa832 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x7fe>
  2aa830:	e741      	b.n	2aa6b6 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x682>
  2aa832:	1d31      	adds	r1, r6, #4
  2aa834:	4a11      	ldr	r2, [pc, #68]	(2aa87c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x848>)
  2aa836:	9103      	str	r1, [sp, #12]
  2aa838:	2098      	movs	r0, #152
  2aa83a:	4669      	mov	r1, sp
  2aa83c:	00c0      	lsls	r0, r0, #3
  2aa83e:	3188      	adds	r1, #136
  2aa840:	2500      	movs	r5, #0
  2aa842:	4693      	mov	fp, r2
  2aa844:	9002      	str	r0, [sp, #8]
  2aa846:	9106      	str	r1, [sp, #24]
  2aa848:	e025      	b.n	2aa896 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x862>
  2aa84a:	46c0      	nop			(mov r8, r8)
  2aa84c:	000012ac 	.word	0x000012ac
  2aa850:	000029ec 	.word	0x000029ec
  2aa854:	00002844 	.word	0x00002844
  2aa858:	0042dde0 	.word	0x0042dde0
  2aa85c:	00000455 	.word	0x00000455
  2aa860:	00000457 	.word	0x00000457
  2aa864:	00000459 	.word	0x00000459
  2aa868:	42c80000 	.word	0x42c80000
  2aa86c:	000005a4 	.word	0x000005a4
  2aa870:	c2c80000 	.word	0xc2c80000
  2aa874:	41700000 	.word	0x41700000
  2aa878:	c97423f0 	.word	0xc97423f0
  2aa87c:	000006f5 	.word	0x000006f5
  2aa880:	9b05      	ldr	r3, [sp, #20]
  2aa882:	9801      	ldr	r0, [sp, #4]
  2aa884:	3501      	adds	r5, #1
  2aa886:	581a      	ldr	r2, [r3, r0]
  2aa888:	6813      	ldr	r3, [r2, #0]
  2aa88a:	6852      	ldr	r2, [r2, #4]
  2aa88c:	1ad2      	subs	r2, r2, r3
  2aa88e:	1092      	asrs	r2, r2, #2
  2aa890:	4295      	cmp	r5, r2
  2aa892:	d300      	bcc.n	2aa896 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x862>
  2aa894:	e70f      	b.n	2aa6b6 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x682>
  2aa896:	00aa      	lsls	r2, r5, #2
  2aa898:	58d4      	ldr	r4, [r2, r3]
  2aa89a:	2c00      	cmp	r4, #0
  2aa89c:	d0f0      	beq.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa89e:	23d1      	movs	r3, #209
  2aa8a0:	009b      	lsls	r3, r3, #2
  2aa8a2:	58e3      	ldr	r3, [r4, r3]
  2aa8a4:	2b00      	cmp	r3, #0
  2aa8a6:	d0eb      	beq.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa8a8:	6823      	ldr	r3, [r4, #0]
  2aa8aa:	1c20      	adds	r0, r4, #0
  2aa8ac:	6fdb      	ldr	r3, [r3, #124]
  2aa8ae:	4798      	blx	r3
  2aa8b0:	2800      	cmp	r0, #0
  2aa8b2:	d0e5      	beq.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa8b4:	23a0      	movs	r3, #160
  2aa8b6:	009b      	lsls	r3, r3, #2
  2aa8b8:	58e3      	ldr	r3, [r4, r3]
  2aa8ba:	2b00      	cmp	r3, #0
  2aa8bc:	d1e0      	bne.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa8be:	6873      	ldr	r3, [r6, #4]
  2aa8c0:	9803      	ldr	r0, [sp, #12]
  2aa8c2:	6fdb      	ldr	r3, [r3, #124]
  2aa8c4:	4798      	blx	r3
  2aa8c6:	2390      	movs	r3, #144
  2aa8c8:	58c7      	ldr	r7, [r0, r3]
  2aa8ca:	6823      	ldr	r3, [r4, #0]
  2aa8cc:	1c20      	adds	r0, r4, #0
  2aa8ce:	6fdb      	ldr	r3, [r3, #124]
  2aa8d0:	4798      	blx	r3
  2aa8d2:	6838      	ldr	r0, [r7, #0]
  2aa8d4:	239c      	movs	r3, #156
  2aa8d6:	6802      	ldr	r2, [r0, #0]
  2aa8d8:	58d3      	ldr	r3, [r2, r3]
  2aa8da:	4798      	blx	r3
  2aa8dc:	6901      	ldr	r1, [r0, #16]
  2aa8de:	6802      	ldr	r2, [r0, #0]
  2aa8e0:	6843      	ldr	r3, [r0, #4]
  2aa8e2:	68c7      	ldr	r7, [r0, #12]
  2aa8e4:	910a      	str	r1, [sp, #40]
  2aa8e6:	6940      	ldr	r0, [r0, #20]
  2aa8e8:	4692      	mov	sl, r2
  2aa8ea:	22d2      	movs	r2, #210
  2aa8ec:	0092      	lsls	r2, r2, #2
  2aa8ee:	9009      	str	r0, [sp, #36]
  2aa8f0:	18a0      	adds	r0, r4, r2
  2aa8f2:	4699      	mov	r9, r3
  2aa8f4:	f7f9 f8a4 	bl	2a3a40 <_ZNK13CollisionMesh7getAABBEv>
  2aa8f8:	1c03      	adds	r3, r0, #0
  2aa8fa:	6859      	ldr	r1, [r3, #4]
  2aa8fc:	6800      	ldr	r0, [r0, #0]
  2aa8fe:	9108      	str	r1, [sp, #32]
  2aa900:	689a      	ldr	r2, [r3, #8]
  2aa902:	4680      	mov	r8, r0
  2aa904:	9207      	str	r2, [sp, #28]
  2aa906:	6918      	ldr	r0, [r3, #16]
  2aa908:	9004      	str	r0, [sp, #16]
  2aa90a:	68d9      	ldr	r1, [r3, #12]
  2aa90c:	4650      	mov	r0, sl
  2aa90e:	f7d4 ea5e 	blx	27edcc <_stack+0x1fedcc>
  2aa912:	2800      	cmp	r0, #0
  2aa914:	d0b4      	beq.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa916:	1c38      	adds	r0, r7, #0
  2aa918:	4641      	mov	r1, r8
  2aa91a:	f7d4 e830 	blx	27e97c <_stack+0x1fe97c>
  2aa91e:	2800      	cmp	r0, #0
  2aa920:	d0ae      	beq.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa922:	4648      	mov	r0, r9
  2aa924:	9904      	ldr	r1, [sp, #16]
  2aa926:	f7d4 ea52 	blx	27edcc <_stack+0x1fedcc>
  2aa92a:	2800      	cmp	r0, #0
  2aa92c:	d0a8      	beq.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa92e:	980a      	ldr	r0, [sp, #40]
  2aa930:	9908      	ldr	r1, [sp, #32]
  2aa932:	f7d4 e824 	blx	27e97c <_stack+0x1fe97c>
  2aa936:	2800      	cmp	r0, #0
  2aa938:	d0a2      	beq.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa93a:	69f0      	ldr	r0, [r6, #28]
  2aa93c:	f7f8 ff8e 	bl	2a385c <_ZN16PhysicAttributes18GetPhysicInfoCountEv>
  2aa940:	4682      	mov	sl, r0
  2aa942:	2800      	cmp	r0, #0
  2aa944:	dd9c      	ble.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa946:	4a6d      	ldr	r2, [pc, #436]	(2aaafc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xac8>)
  2aa948:	2100      	movs	r1, #0
  2aa94a:	46a1      	mov	r9, r4
  2aa94c:	2700      	movs	r7, #0
  2aa94e:	9208      	str	r2, [sp, #32]
  2aa950:	1c0c      	adds	r4, r1, #0
  2aa952:	9504      	str	r5, [sp, #16]
  2aa954:	69f3      	ldr	r3, [r6, #28]
  2aa956:	4658      	mov	r0, fp
  2aa958:	6b1d      	ldr	r5, [r3, #48]
  2aa95a:	5c33      	ldrb	r3, [r6, r0]
  2aa95c:	2b00      	cmp	r3, #0
  2aa95e:	d007      	beq.n	2aa970 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x93c>
  2aa960:	4967      	ldr	r1, [pc, #412]	(2aab00 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xacc>)
  2aa962:	5c73      	ldrb	r3, [r6, r1]
  2aa964:	2b00      	cmp	r3, #0
  2aa966:	d103      	bne.n	2aa970 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x93c>
  2aa968:	9a02      	ldr	r2, [sp, #8]
  2aa96a:	58b3      	ldr	r3, [r6, r2]
  2aa96c:	454b      	cmp	r3, r9
  2aa96e:	d055      	beq.n	2aaa1c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9e8>
  2aa970:	3701      	adds	r7, #1
  2aa972:	34d0      	adds	r4, #208
  2aa974:	45ba      	cmp	sl, r7
  2aa976:	dced      	bgt.n	2aa954 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x920>
  2aa978:	9d04      	ldr	r5, [sp, #16]
  2aa97a:	e781      	b.n	2aa880 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x84c>
  2aa97c:	6830      	ldr	r0, [r6, #0]
  2aa97e:	f7f2 ff79 	bl	29d874 <_ZN17GameObjectManager12isProjectileEPK11LevelObject>
  2aa982:	2800      	cmp	r0, #0
  2aa984:	d100      	bne.n	2aa988 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x954>
  2aa986:	e472      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aa988:	e4c1      	b.n	2aa30e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x2da>
  2aa98a:	4a5e      	ldr	r2, [pc, #376]	(2aab04 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xad0>)
  2aa98c:	4691      	mov	r9, r2
  2aa98e:	f7ff fbbc 	bl	2aa10a <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xd6>
  2aa992:	6837      	ldr	r7, [r6, #0]
  2aa994:	6a68      	ldr	r0, [r5, #36]
  2aa996:	69bb      	ldr	r3, [r7, #24]
  2aa998:	68d9      	ldr	r1, [r3, #12]
  2aa99a:	f7d3 ef4e 	blx	27e838 <_stack+0x1fe838>
  2aa99e:	2800      	cmp	r0, #0
  2aa9a0:	d102      	bne.n	2aa9a8 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x974>
  2aa9a2:	69bc      	ldr	r4, [r7, #24]
  2aa9a4:	f7ff fbfc 	bl	2aa1a0 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x16c>
  2aa9a8:	683b      	ldr	r3, [r7, #0]
  2aa9aa:	ac40      	add	r4, sp, #256
  2aa9ac:	1c39      	adds	r1, r7, #0
  2aa9ae:	6ddb      	ldr	r3, [r3, #92]
  2aa9b0:	1c20      	adds	r0, r4, #0
  2aa9b2:	4798      	blx	r3
  2aa9b4:	6837      	ldr	r7, [r6, #0]
  2aa9b6:	68a0      	ldr	r0, [r4, #8]
  2aa9b8:	69b9      	ldr	r1, [r7, #24]
  2aa9ba:	468a      	mov	sl, r1
  2aa9bc:	4641      	mov	r1, r8
  2aa9be:	f7d3 ef72 	blx	27e8a4 <_stack+0x1fe8a4>
  2aa9c2:	4652      	mov	r2, sl
  2aa9c4:	68d1      	ldr	r1, [r2, #12]
  2aa9c6:	f7d3 ef38 	blx	27e838 <_stack+0x1fe838>
  2aa9ca:	2800      	cmp	r0, #0
  2aa9cc:	d15e      	bne.n	2aaa8c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xa58>
  2aa9ce:	2041      	movs	r0, #65
  2aa9d0:	5c2b      	ldrb	r3, [r5, r0]
  2aa9d2:	2b00      	cmp	r3, #0
  2aa9d4:	d101      	bne.n	2aa9da <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9a6>
  2aa9d6:	f7ff fb9f 	bl	2aa118 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xe4>
  2aa9da:	69bc      	ldr	r4, [r7, #24]
  2aa9dc:	f7ff fbe0 	bl	2aa1a0 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x16c>
  2aa9e0:	6830      	ldr	r0, [r6, #0]
  2aa9e2:	f7f2 ff2d 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2aa9e6:	2800      	cmp	r0, #0
  2aa9e8:	d07c      	beq.n	2aaae4 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xab0>
  2aa9ea:	6830      	ldr	r0, [r6, #0]
  2aa9ec:	4b46      	ldr	r3, [pc, #280]	(2aab08 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xad4>)
  2aa9ee:	5cc3      	ldrb	r3, [r0, r3]
  2aa9f0:	2b00      	cmp	r3, #0
  2aa9f2:	d10d      	bne.n	2aaa10 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9dc>
  2aa9f4:	4b45      	ldr	r3, [pc, #276]	(2aab0c <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xad8>)
  2aa9f6:	5cc3      	ldrb	r3, [r0, r3]
  2aa9f8:	2b00      	cmp	r3, #0
  2aa9fa:	d109      	bne.n	2aaa10 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9dc>
  2aa9fc:	238b      	movs	r3, #139
  2aa9fe:	00db      	lsls	r3, r3, #3
  2aaa00:	5cc3      	ldrb	r3, [r0, r3]
  2aaa02:	2b00      	cmp	r3, #0
  2aaa04:	d104      	bne.n	2aaa10 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9dc>
  2aaa06:	4b42      	ldr	r3, [pc, #264]	(2aab10 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xadc>)
  2aaa08:	5cc3      	ldrb	r3, [r0, r3]
  2aaa0a:	2b00      	cmp	r3, #0
  2aaa0c:	d100      	bne.n	2aaa10 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9dc>
  2aaa0e:	e6a6      	b.n	2aa75e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x72a>
  2aaa10:	f7f2 ff30 	bl	29d874 <_ZN17GameObjectManager12isProjectileEPK11LevelObject>
  2aaa14:	2800      	cmp	r0, #0
  2aaa16:	d100      	bne.n	2aaa1a <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9e6>
  2aaa18:	e429      	b.n	2aa26e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x23a>
  2aaa1a:	e6a0      	b.n	2aa75e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x72a>
  2aaa1c:	6873      	ldr	r3, [r6, #4]
  2aaa1e:	9806      	ldr	r0, [sp, #24]
  2aaa20:	9903      	ldr	r1, [sp, #12]
  2aaa22:	6ddb      	ldr	r3, [r3, #92]
  2aaa24:	4798      	blx	r3
  2aaa26:	9909      	ldr	r1, [sp, #36]
  2aaa28:	9806      	ldr	r0, [sp, #24]
  2aaa2a:	464a      	mov	r2, r9
  2aaa2c:	9b07      	ldr	r3, [sp, #28]
  2aaa2e:	f7ff fa9f 	bl	2a9f70 <_ZN16PhysicAttributes12getCarHeightERKN6glitch4core8vector3dIfEEfP7Vehiclef>
  2aaa32:	4938      	ldr	r1, [pc, #224]	(2aab14 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xae0>)
  2aaa34:	4680      	mov	r8, r0
  2aaa36:	f7d3 eda4 	blx	27e580 <_stack+0x1fe580>
  2aaa3a:	2800      	cmp	r0, #0
  2aaa3c:	d01c      	beq.n	2aaa78 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xa44>
  2aaa3e:	4830      	ldr	r0, [pc, #192]	(2aab00 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xacc>)
  2aaa40:	5c33      	ldrb	r3, [r6, r0]
  2aaa42:	2b00      	cmp	r3, #0
  2aaa44:	d194      	bne.n	2aa970 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x93c>
  2aaa46:	4659      	mov	r1, fp
  2aaa48:	5473      	strb	r3, [r6, r1]
  2aaa4a:	9a02      	ldr	r2, [sp, #8]
  2aaa4c:	50b3      	str	r3, [r6, r2]
  2aaa4e:	6873      	ldr	r3, [r6, #4]
  2aaa50:	9803      	ldr	r0, [sp, #12]
  2aaa52:	6fdb      	ldr	r3, [r3, #124]
  2aaa54:	4798      	blx	r3
  2aaa56:	6e45      	ldr	r5, [r0, #100]
  2aaa58:	2d00      	cmp	r5, #0
  2aaa5a:	d089      	beq.n	2aa970 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x93c>
  2aaa5c:	9b05      	ldr	r3, [sp, #20]
  2aaa5e:	9808      	ldr	r0, [sp, #32]
  2aaa60:	46a0      	mov	r8, r4
  2aaa62:	581b      	ldr	r3, [r3, r0]
  2aaa64:	1c1c      	adds	r4, r3, #0
  2aaa66:	1c29      	adds	r1, r5, #0
  2aaa68:	6820      	ldr	r0, [r4, #0]
  2aaa6a:	f2c1 ffa3 	bl	56c9b4 <_ZN7b2World8RefilterEP7b2Shape>
  2aaa6e:	68ad      	ldr	r5, [r5, #8]
  2aaa70:	2d00      	cmp	r5, #0
  2aaa72:	d1f8      	bne.n	2aaa66 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xa32>
  2aaa74:	4644      	mov	r4, r8
  2aaa76:	e77b      	b.n	2aa970 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x93c>
  2aaa78:	4821      	ldr	r0, [pc, #132]	(2aab00 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xacc>)
  2aaa7a:	5c33      	ldrb	r3, [r6, r0]
  2aaa7c:	2b00      	cmp	r3, #0
  2aaa7e:	d000      	beq.n	2aaa82 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xa4e>
  2aaa80:	e776      	b.n	2aa970 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x93c>
  2aaa82:	192d      	adds	r5, r5, r4
  2aaa84:	35cc      	adds	r5, #204
  2aaa86:	4641      	mov	r1, r8
  2aaa88:	6029      	str	r1, [r5, #0]
  2aaa8a:	e771      	b.n	2aa970 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x93c>
  2aaa8c:	4649      	mov	r1, r9
  2aaa8e:	6a68      	ldr	r0, [r5, #36]
  2aaa90:	f7d3 ef08 	blx	27e8a4 <_stack+0x1fe8a4>
  2aaa94:	6b29      	ldr	r1, [r5, #48]
  2aaa96:	f7d4 e8a4 	blx	27ebe0 <_stack+0x1febe0>
  2aaa9a:	2800      	cmp	r0, #0
  2aaa9c:	d019      	beq.n	2aaad2 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xa9e>
  2aaa9e:	683b      	ldr	r3, [r7, #0]
  2aaaa0:	ac3d      	add	r4, sp, #244
  2aaaa2:	1c20      	adds	r0, r4, #0
  2aaaa4:	1c39      	adds	r1, r7, #0
  2aaaa6:	6ddb      	ldr	r3, [r3, #92]
  2aaaa8:	4798      	blx	r3
  2aaaaa:	68a3      	ldr	r3, [r4, #8]
  2aaaac:	4652      	mov	r2, sl
  2aaaae:	ac3a      	add	r4, sp, #232
  2aaab0:	60d3      	str	r3, [r2, #12]
  2aaab2:	6833      	ldr	r3, [r6, #0]
  2aaab4:	1c20      	adds	r0, r4, #0
  2aaab6:	9906      	ldr	r1, [sp, #24]
  2aaab8:	699f      	ldr	r7, [r3, #24]
  2aaaba:	f7fb ff83 	bl	2a69c4 <_ZN21ManagedBroadPhasePair24GetStaticCollisionNormalEv>
  2aaabe:	9b3a      	ldr	r3, [sp, #232]
  2aaac0:	617b      	str	r3, [r7, #20]
  2aaac2:	6863      	ldr	r3, [r4, #4]
  2aaac4:	61bb      	str	r3, [r7, #24]
  2aaac6:	68a3      	ldr	r3, [r4, #8]
  2aaac8:	61fb      	str	r3, [r7, #28]
  2aaaca:	6833      	ldr	r3, [r6, #0]
  2aaacc:	699c      	ldr	r4, [r3, #24]
  2aaace:	f7ff fb67 	bl	2aa1a0 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x16c>
  2aaad2:	4640      	mov	r0, r8
  2aaad4:	2100      	movs	r1, #0
  2aaad6:	f7d3 ef52 	blx	27e97c <_stack+0x1fe97c>
  2aaada:	2800      	cmp	r0, #0
  2aaadc:	d1df      	bne.n	2aaa9e <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0xa6a>
  2aaade:	2141      	movs	r1, #65
  2aaae0:	5c6b      	ldrb	r3, [r5, r1]
  2aaae2:	e776      	b.n	2aa9d2 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x99e>
  2aaae4:	6830      	ldr	r0, [r6, #0]
  2aaae6:	e793      	b.n	2aaa10 <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x9dc>
  2aaae8:	238b      	movs	r3, #139
  2aaaea:	00db      	lsls	r3, r3, #3
  2aaaec:	58d1      	ldr	r1, [r2, r3]
  2aaaee:	4648      	mov	r0, r9
  2aaaf0:	f7d3 eed8 	blx	27e8a4 <_stack+0x1fe8a4>
  2aaaf4:	2394      	movs	r3, #148
  2aaaf6:	4651      	mov	r1, sl
  2aaaf8:	50c8      	str	r0, [r1, r3]
  2aaafa:	e65f      	b.n	2aa7bc <_ZN16PhysicAttributes23UpdateManagedBroadPhaseEv+0x788>
  2aaafc:	000012ac 	.word	0x000012ac
  2aab00:	0000045a 	.word	0x0000045a
  2aab04:	41f00000 	.word	0x41f00000
  2aab08:	00000455 	.word	0x00000455
  2aab0c:	00000457 	.word	0x00000457
  2aab10:	00000459 	.word	0x00000459
  2aab14:	c97423f0 	.word	0xc97423f0
