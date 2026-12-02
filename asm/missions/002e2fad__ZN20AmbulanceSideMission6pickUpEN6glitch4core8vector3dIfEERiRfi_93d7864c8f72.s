/* _ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi
 * AmbulanceSideMission::pickUp(glitch::core::vector3d<float>, int&, float&, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60840
 * Address: 0x002e2fad  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:AmbulanceSideMission
 * Source file candidate: AmbulanceSideMission.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60840
 * Status: analysis listing
 */

002e2fac <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi>:
  2e2fac:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e2fae:	4657      	mov	r7, sl
  2e2fb0:	464e      	mov	r6, r9
  2e2fb2:	4645      	mov	r5, r8
  2e2fb4:	b4e0      	push	{r5, r6, r7}
  2e2fb6:	4e4f      	ldr	r6, [pc, #316]	(2e30f4 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x148>)
  2e2fb8:	1c0d      	adds	r5, r1, #0
  2e2fba:	6a01      	ldr	r1, [r0, #32]
  2e2fbc:	1c17      	adds	r7, r2, #0
  2e2fbe:	4698      	mov	r8, r3
  2e2fc0:	2201      	movs	r2, #1
  2e2fc2:	2334      	movs	r3, #52
  2e2fc4:	447e      	add	r6, pc
  2e2fc6:	b092      	sub	sp, #72
  2e2fc8:	1c04      	adds	r4, r0, #0
  2e2fca:	54c2      	strb	r2, [r0, r3]
  2e2fcc:	2900      	cmp	r1, #0
  2e2fce:	d010      	beq.n	2e2ff2 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x46>
  2e2fd0:	682b      	ldr	r3, [r5, #0]
  2e2fd2:	a80f      	add	r0, sp, #60
  2e2fd4:	930f      	str	r3, [sp, #60]
  2e2fd6:	686b      	ldr	r3, [r5, #4]
  2e2fd8:	6043      	str	r3, [r0, #4]
  2e2fda:	68ab      	ldr	r3, [r5, #8]
  2e2fdc:	6083      	str	r3, [r0, #8]
  2e2fde:	f001 f81d 	bl	2e401c <_ZN11SideMission19isInCheckpointRangeEN6glitch4core8vector3dIfEEP10Checkpoint>
  2e2fe2:	2800      	cmp	r0, #0
  2e2fe4:	d105      	bne.n	2e2ff2 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x46>
  2e2fe6:	6a23      	ldr	r3, [r4, #32]
  2e2fe8:	2b00      	cmp	r3, #0
  2e2fea:	d002      	beq.n	2e2ff2 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x46>
  2e2fec:	6b23      	ldr	r3, [r4, #48]
  2e2fee:	2b00      	cmp	r3, #0
  2e2ff0:	dd0f      	ble.n	2e3012 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x66>
  2e2ff2:	4b41      	ldr	r3, [pc, #260]	(2e30f8 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x14c>)
  2e2ff4:	58f6      	ldr	r6, [r6, r3]
  2e2ff6:	6830      	ldr	r0, [r6, #0]
  2e2ff8:	6803      	ldr	r3, [r0, #0]
  2e2ffa:	6c5b      	ldr	r3, [r3, #68]
  2e2ffc:	4798      	blx	r3
  2e2ffe:	4b3f      	ldr	r3, [pc, #252]	(2e30fc <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x150>)
  2e3000:	5cc3      	ldrb	r3, [r0, r3]
  2e3002:	2b00      	cmp	r3, #0
  2e3004:	d01f      	beq.n	2e3046 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x9a>
  2e3006:	6b22      	ldr	r2, [r4, #48]
  2e3008:	9b1a      	ldr	r3, [sp, #104]
  2e300a:	1ad3      	subs	r3, r2, r3
  2e300c:	6323      	str	r3, [r4, #48]
  2e300e:	2b00      	cmp	r3, #0
  2e3010:	dd06      	ble.n	2e3020 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x74>
  2e3012:	2000      	movs	r0, #0
  2e3014:	b012      	add	sp, #72
  2e3016:	bc1c      	pop	{r2, r3, r4}
  2e3018:	4690      	mov	r8, r2
  2e301a:	4699      	mov	r9, r3
  2e301c:	46a2      	mov	sl, r4
  2e301e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e3020:	f025 feb2 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e3024:	214e      	movs	r1, #78
  2e3026:	2200      	movs	r2, #0
  2e3028:	f023 fe7c 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2e302c:	f004 fdd8 	bl	2e7be0 <_ZN6Script3runEv>
  2e3030:	6830      	ldr	r0, [r6, #0]
  2e3032:	6803      	ldr	r3, [r0, #0]
  2e3034:	6c5b      	ldr	r3, [r3, #68]
  2e3036:	4798      	blx	r3
  2e3038:	f064 fec4 	bl	347dc4 <_ZN7Vehicle8mobilizeEv>
  2e303c:	69a0      	ldr	r0, [r4, #24]
  2e303e:	f7ad f8a3 	bl	290188 <_ZN9GS3DStuff12forceDespawnEP11LevelObject>
  2e3042:	2001      	movs	r0, #1
  2e3044:	e7e6      	b.n	2e3014 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x68>
  2e3046:	f025 fe9f 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2e304a:	2200      	movs	r2, #0
  2e304c:	214f      	movs	r1, #79
  2e304e:	f023 fe69 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  2e3052:	f004 fdc5 	bl	2e7be0 <_ZN6Script3runEv>
  2e3056:	6830      	ldr	r0, [r6, #0]
  2e3058:	6803      	ldr	r3, [r0, #0]
  2e305a:	6c5b      	ldr	r3, [r3, #68]
  2e305c:	4798      	blx	r3
  2e305e:	f064 fe7d 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  2e3062:	2396      	movs	r3, #150
  2e3064:	005b      	lsls	r3, r3, #1
  2e3066:	1c20      	adds	r0, r4, #0
  2e3068:	6323      	str	r3, [r4, #48]
  2e306a:	3020      	adds	r0, #32
  2e306c:	f000 fef2 	bl	2e3e54 <_ZN11SideMission16removeCheckpointERP10Checkpoint>
  2e3070:	682b      	ldr	r3, [r5, #0]
  2e3072:	a90c      	add	r1, sp, #48
  2e3074:	1c20      	adds	r0, r4, #0
  2e3076:	930c      	str	r3, [sp, #48]
  2e3078:	686b      	ldr	r3, [r5, #4]
  2e307a:	3024      	adds	r0, #36
  2e307c:	604b      	str	r3, [r1, #4]
  2e307e:	68ab      	ldr	r3, [r5, #8]
  2e3080:	608b      	str	r3, [r1, #8]
  2e3082:	f000 fe37 	bl	2e3cf4 <_ZN11SideMission17enableCheckpointsERSt6vectorIP10CheckpointSaIS2_EEN6glitch4core8vector3dIfEE>
  2e3086:	682b      	ldr	r3, [r5, #0]
  2e3088:	aa06      	add	r2, sp, #24
  2e308a:	1c06      	adds	r6, r0, #0
  2e308c:	9306      	str	r3, [sp, #24]
  2e308e:	686b      	ldr	r3, [r5, #4]
  2e3090:	4692      	mov	sl, r2
  2e3092:	1c31      	adds	r1, r6, #0
  2e3094:	6053      	str	r3, [r2, #4]
  2e3096:	68ab      	ldr	r3, [r5, #8]
  2e3098:	6093      	str	r3, [r2, #8]
  2e309a:	ab09      	add	r3, sp, #36
  2e309c:	4699      	mov	r9, r3
  2e309e:	6803      	ldr	r3, [r0, #0]
  2e30a0:	4648      	mov	r0, r9
  2e30a2:	6ddb      	ldr	r3, [r3, #92]
  2e30a4:	4798      	blx	r3
  2e30a6:	4649      	mov	r1, r9
  2e30a8:	68a3      	ldr	r3, [r4, #8]
  2e30aa:	2250      	movs	r2, #80
  2e30ac:	4650      	mov	r0, sl
  2e30ae:	f001 f879 	bl	2e41a4 <_ZN11SideMission13calculateTimeEN6glitch4core8vector3dIfEES3_ii>
  2e30b2:	682b      	ldr	r3, [r5, #0]
  2e30b4:	466a      	mov	r2, sp
  2e30b6:	4681      	mov	r9, r0
  2e30b8:	9300      	str	r3, [sp, #0]
  2e30ba:	686b      	ldr	r3, [r5, #4]
  2e30bc:	1c31      	adds	r1, r6, #0
  2e30be:	6053      	str	r3, [r2, #4]
  2e30c0:	68ab      	ldr	r3, [r5, #8]
  2e30c2:	ad03      	add	r5, sp, #12
  2e30c4:	1c28      	adds	r0, r5, #0
  2e30c6:	6093      	str	r3, [r2, #8]
  2e30c8:	6833      	ldr	r3, [r6, #0]
  2e30ca:	6ddb      	ldr	r3, [r3, #92]
  2e30cc:	4798      	blx	r3
  2e30ce:	224b      	movs	r2, #75
  2e30d0:	68a3      	ldr	r3, [r4, #8]
  2e30d2:	1c29      	adds	r1, r5, #0
  2e30d4:	4668      	mov	r0, sp
  2e30d6:	f001 f815 	bl	2e4104 <_ZN11SideMission14calculateMoneyEN6glitch4core8vector3dIfEES3_ii>
  2e30da:	683b      	ldr	r3, [r7, #0]
  2e30dc:	1c01      	adds	r1, r0, #0
  2e30de:	444b      	add	r3, r9
  2e30e0:	603b      	str	r3, [r7, #0]
  2e30e2:	4643      	mov	r3, r8
  2e30e4:	6818      	ldr	r0, [r3, #0]
  2e30e6:	f79b ef7a 	blx	27efdc <_stack+0x1fefdc>
  2e30ea:	4642      	mov	r2, r8
  2e30ec:	6010      	str	r0, [r2, #0]
  2e30ee:	2000      	movs	r0, #0
  2e30f0:	e790      	b.n	2e3014 <_ZN20AmbulanceSideMission6pickUpEN6glitch4core8vector3dIfEERiRfi+0x68>
  2e30f2:	46c0      	nop			(mov r8, r8)
  2e30f4:	00390bc0 	.word	0x00390bc0
  2e30f8:	00002844 	.word	0x00002844
  2e30fc:	000003fb 	.word	0x000003fb
