/* _ZN12StoryManager9gameResetEbi
 * StoryManager::gameReset(bool, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68533
 * Address: 0x002ce029  Size: 0x1a8
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68533
 * Status: analysis listing
 */

002ce028 <_ZN12StoryManager9gameResetEbi>:
  2ce028:	b5f0      	push	{r4, r5, r6, r7, lr}
  2ce02a:	4657      	mov	r7, sl
  2ce02c:	464e      	mov	r6, r9
  2ce02e:	4645      	mov	r5, r8
  2ce030:	b4e0      	push	{r5, r6, r7}
  2ce032:	b082      	sub	sp, #8
  2ce034:	468a      	mov	sl, r1
  2ce036:	4691      	mov	r9, r2
  2ce038:	4680      	mov	r8, r0
  2ce03a:	f7ff fe8d 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2ce03e:	4d52      	ldr	r5, [pc, #328]	(2ce188 <_ZN12StoryManager9gameResetEbi+0x160>)
  2ce040:	6840      	ldr	r0, [r0, #4]
  2ce042:	f016 ff2d 	bl	2e4ea0 <_ZN7Mission4idleEv>
  2ce046:	4b51      	ldr	r3, [pc, #324]	(2ce18c <_ZN12StoryManager9gameResetEbi+0x164>)
  2ce048:	447d      	add	r5, pc
  2ce04a:	2100      	movs	r1, #0
  2ce04c:	58eb      	ldr	r3, [r5, r3]
  2ce04e:	6818      	ldr	r0, [r3, #0]
  2ce050:	f7cf fd06 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  2ce054:	1e04      	subs	r4, r0, #0
  2ce056:	d01e      	beq.n	2ce096 <_ZN12StoryManager9gameResetEbi+0x6e>
  2ce058:	4b4d      	ldr	r3, [pc, #308]	(2ce190 <_ZN12StoryManager9gameResetEbi+0x168>)
  2ce05a:	2724      	movs	r7, #36
  2ce05c:	58ee      	ldr	r6, [r5, r3]
  2ce05e:	e007      	b.n	2ce070 <_ZN12StoryManager9gameResetEbi+0x48>
  2ce060:	2b15      	cmp	r3, #21
  2ce062:	d102      	bne.n	2ce06a <_ZN12StoryManager9gameResetEbi+0x42>
  2ce064:	1c20      	adds	r0, r4, #0
  2ce066:	f05d fe8d 	bl	32bd84 <_ZN4Shop4lockEv>
  2ce06a:	68e4      	ldr	r4, [r4, #12]
  2ce06c:	2c00      	cmp	r4, #0
  2ce06e:	d012      	beq.n	2ce096 <_ZN12StoryManager9gameResetEbi+0x6e>
  2ce070:	5de3      	ldrb	r3, [r4, r7]
  2ce072:	5cf3      	ldrb	r3, [r6, r3]
  2ce074:	061b      	lsls	r3, r3, #24
  2ce076:	161b      	asrs	r3, r3, #24
  2ce078:	2b09      	cmp	r3, #9
  2ce07a:	d1f1      	bne.n	2ce060 <_ZN12StoryManager9gameResetEbi+0x38>
  2ce07c:	1c20      	adds	r0, r4, #0
  2ce07e:	2100      	movs	r1, #0
  2ce080:	2201      	movs	r2, #1
  2ce082:	f7e8 fc5b 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2ce086:	6920      	ldr	r0, [r4, #16]
  2ce088:	2100      	movs	r1, #0
  2ce08a:	6803      	ldr	r3, [r0, #0]
  2ce08c:	6c9b      	ldr	r3, [r3, #72]
  2ce08e:	4798      	blx	r3
  2ce090:	68e4      	ldr	r4, [r4, #12]
  2ce092:	2c00      	cmp	r4, #0
  2ce094:	d1ec      	bne.n	2ce070 <_ZN12StoryManager9gameResetEbi+0x48>
  2ce096:	4b3f      	ldr	r3, [pc, #252]	(2ce194 <_ZN12StoryManager9gameResetEbi+0x16c>)
  2ce098:	2400      	movs	r4, #0
  2ce09a:	58ef      	ldr	r7, [r5, r3]
  2ce09c:	2380      	movs	r3, #128
  2ce09e:	683e      	ldr	r6, [r7, #0]
  2ce0a0:	6872      	ldr	r2, [r6, #4]
  2ce0a2:	1d30      	adds	r0, r6, #4
  2ce0a4:	58d3      	ldr	r3, [r2, r3]
  2ce0a6:	4798      	blx	r3
  2ce0a8:	4b3b      	ldr	r3, [pc, #236]	(2ce198 <_ZN12StoryManager9gameResetEbi+0x170>)
  2ce0aa:	2100      	movs	r1, #0
  2ce0ac:	50f0      	str	r0, [r6, r3]
  2ce0ae:	1c30      	adds	r0, r6, #0
  2ce0b0:	f059 fae6 	bl	327680 <_ZN6Player7setCashEi>
  2ce0b4:	23b0      	movs	r3, #176
  2ce0b6:	00db      	lsls	r3, r3, #3
  2ce0b8:	50f4      	str	r4, [r6, r3]
  2ce0ba:	1c30      	adds	r0, r6, #0
  2ce0bc:	2100      	movs	r1, #0
  2ce0be:	f05a f8e5 	bl	32828c <_ZN6Player8addArmorEi>
  2ce0c2:	f7ba faab 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2ce0c6:	2100      	movs	r1, #0
  2ce0c8:	f7fb fee8 	bl	2c9e9c <_ZN18WantedLevelManager16forceWantedLevelEi>
  2ce0cc:	4b33      	ldr	r3, [pc, #204]	(2ce19c <_ZN12StoryManager9gameResetEbi+0x174>)
  2ce0ce:	6838      	ldr	r0, [r7, #0]
  2ce0d0:	58eb      	ldr	r3, [r5, r3]
  2ce0d2:	701c      	strb	r4, [r3, #0]
  2ce0d4:	4b32      	ldr	r3, [pc, #200]	(2ce1a0 <_ZN12StoryManager9gameResetEbi+0x178>)
  2ce0d6:	6802      	ldr	r2, [r0, #0]
  2ce0d8:	58eb      	ldr	r3, [r5, r3]
  2ce0da:	681e      	ldr	r6, [r3, #0]
  2ce0dc:	2390      	movs	r3, #144
  2ce0de:	58d3      	ldr	r3, [r2, r3]
  2ce0e0:	4798      	blx	r3
  2ce0e2:	1c01      	adds	r1, r0, #0
  2ce0e4:	1c30      	adds	r0, r6, #0
  2ce0e6:	f7f9 ffbf 	bl	2c8068 <_ZN13WeaponManager14lockAllWeaponsER11WeaponInfos>
  2ce0ea:	4b2e      	ldr	r3, [pc, #184]	(2ce1a4 <_ZN12StoryManager9gameResetEbi+0x17c>)
  2ce0ec:	58eb      	ldr	r3, [r5, r3]
  2ce0ee:	701c      	strb	r4, [r3, #0]
  2ce0f0:	4b2d      	ldr	r3, [pc, #180]	(2ce1a8 <_ZN12StoryManager9gameResetEbi+0x180>)
  2ce0f2:	58eb      	ldr	r3, [r5, r3]
  2ce0f4:	701c      	strb	r4, [r3, #0]
  2ce0f6:	4b2d      	ldr	r3, [pc, #180]	(2ce1ac <_ZN12StoryManager9gameResetEbi+0x184>)
  2ce0f8:	58eb      	ldr	r3, [r5, r3]
  2ce0fa:	701c      	strb	r4, [r3, #0]
  2ce0fc:	4b2c      	ldr	r3, [pc, #176]	(2ce1b0 <_ZN12StoryManager9gameResetEbi+0x188>)
  2ce0fe:	58eb      	ldr	r3, [r5, r3]
  2ce100:	6818      	ldr	r0, [r3, #0]
  2ce102:	f7fe fe95 	bl	2cce30 <_ZN18AchievementManager19resetNumMissionStatEv>
  2ce106:	4b2b      	ldr	r3, [pc, #172]	(2ce1b4 <_ZN12StoryManager9gameResetEbi+0x18c>)
  2ce108:	58eb      	ldr	r3, [r5, r3]
  2ce10a:	701c      	strb	r4, [r3, #0]
  2ce10c:	4b2a      	ldr	r3, [pc, #168]	(2ce1b8 <_ZN12StoryManager9gameResetEbi+0x190>)
  2ce10e:	58eb      	ldr	r3, [r5, r3]
  2ce110:	701c      	strb	r4, [r3, #0]
  2ce112:	4b2a      	ldr	r3, [pc, #168]	(2ce1bc <_ZN12StoryManager9gameResetEbi+0x194>)
  2ce114:	58eb      	ldr	r3, [r5, r3]
  2ce116:	701c      	strb	r4, [r3, #0]
  2ce118:	4b29      	ldr	r3, [pc, #164]	(2ce1c0 <_ZN12StoryManager9gameResetEbi+0x198>)
  2ce11a:	58eb      	ldr	r3, [r5, r3]
  2ce11c:	701c      	strb	r4, [r3, #0]
  2ce11e:	f03a fe33 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2ce122:	4651      	mov	r1, sl
  2ce124:	464a      	mov	r2, r9
  2ce126:	f03b fb13 	bl	309750 <_ZN13ScriptManager17resetStoryScriptsEbi>
  2ce12a:	4b26      	ldr	r3, [pc, #152]	(2ce1c4 <_ZN12StoryManager9gameResetEbi+0x19c>)
  2ce12c:	4a26      	ldr	r2, [pc, #152]	(2ce1c8 <_ZN12StoryManager9gameResetEbi+0x1a0>)
  2ce12e:	58eb      	ldr	r3, [r5, r3]
  2ce130:	601a      	str	r2, [r3, #0]
  2ce132:	4643      	mov	r3, r8
  2ce134:	6858      	ldr	r0, [r3, #4]
  2ce136:	f016 fe1f 	bl	2e4d78 <_ZN7Mission15getMissionMasksEv>
  2ce13a:	1c03      	adds	r3, r0, #0
  2ce13c:	c310      	stmia	r3!, {r4}
  2ce13e:	3304      	adds	r3, #4
  2ce140:	6044      	str	r4, [r0, #4]
  2ce142:	c310      	stmia	r3!, {r4}
  2ce144:	c310      	stmia	r3!, {r4}
  2ce146:	c310      	stmia	r3!, {r4}
  2ce148:	c310      	stmia	r3!, {r4}
  2ce14a:	c310      	stmia	r3!, {r4}
  2ce14c:	601c      	str	r4, [r3, #0]
  2ce14e:	4668      	mov	r0, sp
  2ce150:	f7fd fe7a 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2ce154:	4668      	mov	r0, sp
  2ce156:	f7fd f8f3 	bl	2cb340 <_ZN8SaveGame13MiniSaveEraseEv>
  2ce15a:	4b1c      	ldr	r3, [pc, #112]	(2ce1cc <_ZN12StoryManager9gameResetEbi+0x1a4>)
  2ce15c:	58eb      	ldr	r3, [r5, r3]
  2ce15e:	6818      	ldr	r0, [r3, #0]
  2ce160:	f7e8 faea 	bl	2b6738 <_ZN11CHudManager12hideMinisaveEv>
  2ce164:	f03a fe10 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2ce168:	23ef      	movs	r3, #239
  2ce16a:	009b      	lsls	r3, r3, #2
  2ce16c:	18c0      	adds	r0, r0, r3
  2ce16e:	2100      	movs	r1, #0
  2ce170:	2248      	movs	r2, #72
  2ce172:	f7b0 ebf2 	blx	27e958 <_stack+0x1fe958>
  2ce176:	4668      	mov	r0, sp
  2ce178:	f7fd fe3c 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2ce17c:	b002      	add	sp, #8
  2ce17e:	bc1c      	pop	{r2, r3, r4}
  2ce180:	4690      	mov	r8, r2
  2ce182:	4699      	mov	r9, r3
  2ce184:	46a2      	mov	sl, r4
  2ce186:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2ce188:	003a5b3c 	.word	0x003a5b3c
  2ce18c:	000021ac 	.word	0x000021ac
  2ce190:	000005a4 	.word	0x000005a4
  2ce194:	00002844 	.word	0x00002844
  2ce198:	0000057c 	.word	0x0000057c
  2ce19c:	00001fc0 	.word	0x00001fc0
  2ce1a0:	00001224 	.word	0x00001224
  2ce1a4:	0000358c 	.word	0x0000358c
  2ce1a8:	00003650 	.word	0x00003650
  2ce1ac:	00003064 	.word	0x00003064
  2ce1b0:	00000950 	.word	0x00000950
  2ce1b4:	00002d08 	.word	0x00002d08
  2ce1b8:	000007ac 	.word	0x000007ac
  2ce1bc:	00001824 	.word	0x00001824
  2ce1c0:	00001560 	.word	0x00001560
  2ce1c4:	00001d40 	.word	0x00001d40
  2ce1c8:	ffffd8f1 	.word	0xffffd8f1
  2ce1cc:	000034a4 	.word	0x000034a4
