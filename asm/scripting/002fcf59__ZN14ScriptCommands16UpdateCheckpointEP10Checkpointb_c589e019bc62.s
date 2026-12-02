/* _ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb
 * ScriptCommands::UpdateCheckpoint(Checkpoint*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60236
 * Address: 0x002fcf59  Size: 0x288
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60236
 * Status: analysis listing
 */

002fcf58 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb>:
  2fcf58:	b5f0      	push	{r4, r5, r6, r7, lr}
  2fcf5a:	465f      	mov	r7, fp
  2fcf5c:	4656      	mov	r6, sl
  2fcf5e:	464d      	mov	r5, r9
  2fcf60:	4644      	mov	r4, r8
  2fcf62:	b4f0      	push	{r4, r5, r6, r7}
  2fcf64:	4c94      	ldr	r4, [pc, #592]	(2fd1b8 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x260>)
  2fcf66:	4a95      	ldr	r2, [pc, #596]	(2fd1bc <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x264>)
  2fcf68:	1c05      	adds	r5, r0, #0
  2fcf6a:	447c      	add	r4, pc
  2fcf6c:	58a3      	ldr	r3, [r4, r2]
  2fcf6e:	b089      	sub	sp, #36
  2fcf70:	468b      	mov	fp, r1
  2fcf72:	6818      	ldr	r0, [r3, #0]
  2fcf74:	4691      	mov	r9, r2
  2fcf76:	2800      	cmp	r0, #0
  2fcf78:	d100      	bne.n	2fcf7c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x24>
  2fcf7a:	e0d9      	b.n	2fd130 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x1d8>
  2fcf7c:	3004      	adds	r0, #4
  2fcf7e:	1c06      	adds	r6, r0, #0
  2fcf80:	f791 fbe6 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fcf84:	2800      	cmp	r0, #0
  2fcf86:	d000      	beq.n	2fcf8a <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x32>
  2fcf88:	e0af      	b.n	2fd0ea <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x192>
  2fcf8a:	6833      	ldr	r3, [r6, #0]
  2fcf8c:	af05      	add	r7, sp, #20
  2fcf8e:	1c38      	adds	r0, r7, #0
  2fcf90:	1c31      	adds	r1, r6, #0
  2fcf92:	6ddb      	ldr	r3, [r3, #92]
  2fcf94:	4798      	blx	r3
  2fcf96:	682b      	ldr	r3, [r5, #0]
  2fcf98:	ae02      	add	r6, sp, #8
  2fcf9a:	1c30      	adds	r0, r6, #0
  2fcf9c:	6ddb      	ldr	r3, [r3, #92]
  2fcf9e:	1c29      	adds	r1, r5, #0
  2fcfa0:	4798      	blx	r3
  2fcfa2:	9902      	ldr	r1, [sp, #8]
  2fcfa4:	9805      	ldr	r0, [sp, #20]
  2fcfa6:	f781 ec7e 	blx	27e8a4 <_stack+0x1fe8a4>
  2fcfaa:	6871      	ldr	r1, [r6, #4]
  2fcfac:	4680      	mov	r8, r0
  2fcfae:	6878      	ldr	r0, [r7, #4]
  2fcfb0:	f781 ec78 	blx	27e8a4 <_stack+0x1fe8a4>
  2fcfb4:	68b1      	ldr	r1, [r6, #8]
  2fcfb6:	4682      	mov	sl, r0
  2fcfb8:	68b8      	ldr	r0, [r7, #8]
  2fcfba:	f781 ec74 	blx	27e8a4 <_stack+0x1fe8a4>
  2fcfbe:	4641      	mov	r1, r8
  2fcfc0:	1c06      	adds	r6, r0, #0
  2fcfc2:	4640      	mov	r0, r8
  2fcfc4:	f782 e8e2 	blx	27f18c <_stack+0x1ff18c>
  2fcfc8:	4651      	mov	r1, sl
  2fcfca:	1c07      	adds	r7, r0, #0
  2fcfcc:	4650      	mov	r0, sl
  2fcfce:	f782 e8de 	blx	27f18c <_stack+0x1ff18c>
  2fcfd2:	1c01      	adds	r1, r0, #0
  2fcfd4:	1c38      	adds	r0, r7, #0
  2fcfd6:	f782 e802 	blx	27efdc <_stack+0x1fefdc>
  2fcfda:	1c31      	adds	r1, r6, #0
  2fcfdc:	1c07      	adds	r7, r0, #0
  2fcfde:	1c30      	adds	r0, r6, #0
  2fcfe0:	f782 e8d4 	blx	27f18c <_stack+0x1ff18c>
  2fcfe4:	1c01      	adds	r1, r0, #0
  2fcfe6:	1c38      	adds	r0, r7, #0
  2fcfe8:	f781 eff8 	blx	27efdc <_stack+0x1fefdc>
  2fcfec:	f781 ee76 	blx	27ecdc <_stack+0x1fecdc>
  2fcff0:	f781 eb9e 	blx	27e730 <_stack+0x1fe730>
  2fcff4:	4e72      	ldr	r6, [pc, #456]	(2fd1c0 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x268>)
  2fcff6:	9000      	str	r0, [sp, #0]
  2fcff8:	9101      	str	r1, [sp, #4]
  2fcffa:	2324      	movs	r3, #36
  2fcffc:	59a2      	ldr	r2, [r4, r6]
  2fcffe:	5ceb      	ldrb	r3, [r5, r3]
  2fd000:	56d3      	ldrsb	r3, [r2, r3]
  2fd002:	2b15      	cmp	r3, #21
  2fd004:	d100      	bne.n	2fd008 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0xb0>
  2fd006:	e078      	b.n	2fd0fa <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x1a2>
  2fd008:	1c28      	adds	r0, r5, #0
  2fd00a:	f7a4 fe49 	bl	2a1ca0 <_ZN11LevelObject11GetMetatypeEv>
  2fd00e:	2300      	movs	r3, #0
  2fd010:	1c07      	adds	r7, r0, #0
  2fd012:	6ce8      	ldr	r0, [r5, #76]
  2fd014:	4698      	mov	r8, r3
  2fd016:	f781 eebc 	blx	27ed90 <_stack+0x1fed90>
  2fd01a:	4682      	mov	sl, r0
  2fd01c:	9800      	ldr	r0, [sp, #0]
  2fd01e:	9901      	ldr	r1, [sp, #4]
  2fd020:	f781 edc0 	blx	27eba4 <_stack+0x1feba4>
  2fd024:	1c01      	adds	r1, r0, #0
  2fd026:	4650      	mov	r0, sl
  2fd028:	f781 ec06 	blx	27e838 <_stack+0x1fe838>
  2fd02c:	2800      	cmp	r0, #0
  2fd02e:	d11f      	bne.n	2fd070 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x118>
  2fd030:	4642      	mov	r2, r8
  2fd032:	0613      	lsls	r3, r2, #24
  2fd034:	0e1b      	lsrs	r3, r3, #24
  2fd036:	4698      	mov	r8, r3
  2fd038:	2f2c      	cmp	r7, #44
  2fd03a:	d021      	beq.n	2fd080 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x128>
  2fd03c:	2f39      	cmp	r7, #57
  2fd03e:	d02c      	beq.n	2fd09a <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x142>
  2fd040:	4642      	mov	r2, r8
  2fd042:	2a00      	cmp	r2, #0
  2fd044:	d039      	beq.n	2fd0ba <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x162>
  2fd046:	464a      	mov	r2, r9
  2fd048:	58a3      	ldr	r3, [r4, r2]
  2fd04a:	4a5e      	ldr	r2, [pc, #376]	(2fd1c4 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x26c>)
  2fd04c:	681b      	ldr	r3, [r3, #0]
  2fd04e:	5c9a      	ldrb	r2, [r3, r2]
  2fd050:	2a00      	cmp	r2, #0
  2fd052:	d132      	bne.n	2fd0ba <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x162>
  2fd054:	4a5c      	ldr	r2, [pc, #368]	(2fd1c8 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x270>)
  2fd056:	5c9b      	ldrb	r3, [r3, r2]
  2fd058:	2b00      	cmp	r3, #0
  2fd05a:	d12e      	bne.n	2fd0ba <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x162>
  2fd05c:	465b      	mov	r3, fp
  2fd05e:	2b00      	cmp	r3, #0
  2fd060:	d169      	bne.n	2fd136 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x1de>
  2fd062:	1c28      	adds	r0, r5, #0
  2fd064:	2101      	movs	r1, #1
  2fd066:	2201      	movs	r2, #1
  2fd068:	f7b9 fc68 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2fd06c:	2501      	movs	r5, #1
  2fd06e:	e034      	b.n	2fd0da <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x182>
  2fd070:	2201      	movs	r2, #1
  2fd072:	4690      	mov	r8, r2
  2fd074:	4642      	mov	r2, r8
  2fd076:	0613      	lsls	r3, r2, #24
  2fd078:	0e1b      	lsrs	r3, r3, #24
  2fd07a:	4698      	mov	r8, r3
  2fd07c:	2f2c      	cmp	r7, #44
  2fd07e:	d1dd      	bne.n	2fd03c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0xe4>
  2fd080:	464a      	mov	r2, r9
  2fd082:	58a3      	ldr	r3, [r4, r2]
  2fd084:	6818      	ldr	r0, [r3, #0]
  2fd086:	3004      	adds	r0, #4
  2fd088:	f791 fb62 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fd08c:	2800      	cmp	r0, #0
  2fd08e:	d1d7      	bne.n	2fd040 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0xe8>
  2fd090:	4643      	mov	r3, r8
  2fd092:	2b00      	cmp	r3, #0
  2fd094:	d011      	beq.n	2fd0ba <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x162>
  2fd096:	4f4d      	ldr	r7, [pc, #308]	(2fd1cc <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x274>)
  2fd098:	e011      	b.n	2fd0be <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x166>
  2fd09a:	464a      	mov	r2, r9
  2fd09c:	58a3      	ldr	r3, [r4, r2]
  2fd09e:	6818      	ldr	r0, [r3, #0]
  2fd0a0:	3004      	adds	r0, #4
  2fd0a2:	f791 fb55 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fd0a6:	2301      	movs	r3, #1
  2fd0a8:	4058      	eors	r0, r3
  2fd0aa:	0600      	lsls	r0, r0, #24
  2fd0ac:	2800      	cmp	r0, #0
  2fd0ae:	d1c7      	bne.n	2fd040 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0xe8>
  2fd0b0:	4643      	mov	r3, r8
  2fd0b2:	2b00      	cmp	r3, #0
  2fd0b4:	d001      	beq.n	2fd0ba <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x162>
  2fd0b6:	4f46      	ldr	r7, [pc, #280]	(2fd1d0 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x278>)
  2fd0b8:	e001      	b.n	2fd0be <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x166>
  2fd0ba:	2701      	movs	r7, #1
  2fd0bc:	427f      	negs	r7, r7
  2fd0be:	1c28      	adds	r0, r5, #0
  2fd0c0:	2101      	movs	r1, #1
  2fd0c2:	2201      	movs	r2, #1
  2fd0c4:	f7b9 fc3a 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2fd0c8:	2500      	movs	r5, #0
  2fd0ca:	1c7a      	adds	r2, r7, #1
  2fd0cc:	d005      	beq.n	2fd0da <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x182>
  2fd0ce:	f00b fe5b 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd0d2:	1c39      	adds	r1, r7, #0
  2fd0d4:	f00b f806 	bl	3080e4 <_ZN13ScriptManager7messageEi>
  2fd0d8:	2500      	movs	r5, #0
  2fd0da:	b009      	add	sp, #36
  2fd0dc:	1c28      	adds	r0, r5, #0
  2fd0de:	bc3c      	pop	{r2, r3, r4, r5}
  2fd0e0:	4690      	mov	r8, r2
  2fd0e2:	4699      	mov	r9, r3
  2fd0e4:	46a2      	mov	sl, r4
  2fd0e6:	46ab      	mov	fp, r5
  2fd0e8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fd0ea:	464a      	mov	r2, r9
  2fd0ec:	58a3      	ldr	r3, [r4, r2]
  2fd0ee:	6818      	ldr	r0, [r3, #0]
  2fd0f0:	6803      	ldr	r3, [r0, #0]
  2fd0f2:	6c5b      	ldr	r3, [r3, #68]
  2fd0f4:	4798      	blx	r3
  2fd0f6:	1c06      	adds	r6, r0, #0
  2fd0f8:	e747      	b.n	2fcf8a <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x32>
  2fd0fa:	1c28      	adds	r0, r5, #0
  2fd0fc:	f02e fdd4 	bl	32bca8 <_ZN4Shop6unlockEv>
  2fd100:	1c28      	adds	r0, r5, #0
  2fd102:	f02e fbff 	bl	32b904 <_ZNK4Shop9triggeredEv>
  2fd106:	1e05      	subs	r5, r0, #0
  2fd108:	d0e7      	beq.n	2fd0da <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x182>
  2fd10a:	465b      	mov	r3, fp
  2fd10c:	2b00      	cmp	r3, #0
  2fd10e:	d0e4      	beq.n	2fd0da <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x182>
  2fd110:	f00b fe3a 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd114:	464a      	mov	r2, r9
  2fd116:	58a1      	ldr	r1, [r4, r2]
  2fd118:	2301      	movs	r3, #1
  2fd11a:	425b      	negs	r3, r3
  2fd11c:	6043      	str	r3, [r0, #4]
  2fd11e:	6808      	ldr	r0, [r1, #0]
  2fd120:	23e2      	movs	r3, #226
  2fd122:	00db      	lsls	r3, r3, #3
  2fd124:	2200      	movs	r2, #0
  2fd126:	50c2      	str	r2, [r0, r3]
  2fd128:	6809      	ldr	r1, [r1, #0]
  2fd12a:	4b2a      	ldr	r3, [pc, #168]	(2fd1d4 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x27c>)
  2fd12c:	50ca      	str	r2, [r1, r3]
  2fd12e:	e7d4      	b.n	2fd0da <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x182>
  2fd130:	2600      	movs	r6, #0
  2fd132:	2004      	movs	r0, #4
  2fd134:	e724      	b.n	2fcf80 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x28>
  2fd136:	6d2a      	ldr	r2, [r5, #80]
  2fd138:	6d6f      	ldr	r7, [r5, #84]
  2fd13a:	4690      	mov	r8, r2
  2fd13c:	f78b fa6e 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  2fd140:	6843      	ldr	r3, [r0, #4]
  2fd142:	429f      	cmp	r7, r3
  2fd144:	da0b      	bge.n	2fd15e <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x206>
  2fd146:	1c7a      	adds	r2, r7, #1
  2fd148:	d009      	beq.n	2fd15e <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x206>
  2fd14a:	4598      	cmp	r8, r3
  2fd14c:	dc0c      	bgt.n	2fd168 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x210>
  2fd14e:	17f9      	asrs	r1, r7, #31
  2fd150:	0fda      	lsrs	r2, r3, #31
  2fd152:	429f      	cmp	r7, r3
  2fd154:	4151      	adcs	r1, r2
  2fd156:	4a20      	ldr	r2, [pc, #128]	(2fd1d8 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x280>)
  2fd158:	424f      	negs	r7, r1
  2fd15a:	4317      	orrs	r7, r2
  2fd15c:	e7af      	b.n	2fd0be <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x166>
  2fd15e:	4598      	cmp	r8, r3
  2fd160:	dd04      	ble.n	2fd16c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x214>
  2fd162:	4643      	mov	r3, r8
  2fd164:	3301      	adds	r3, #1
  2fd166:	d001      	beq.n	2fd16c <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x214>
  2fd168:	4f1c      	ldr	r7, [pc, #112]	(2fd1dc <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x284>)
  2fd16a:	e7a8      	b.n	2fd0be <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x166>
  2fd16c:	1c28      	adds	r0, r5, #0
  2fd16e:	2100      	movs	r1, #0
  2fd170:	2201      	movs	r2, #1
  2fd172:	f7b9 fbe3 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  2fd176:	2358      	movs	r3, #88
  2fd178:	5ceb      	ldrb	r3, [r5, r3]
  2fd17a:	2b00      	cmp	r3, #0
  2fd17c:	d005      	beq.n	2fd18a <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x232>
  2fd17e:	464a      	mov	r2, r9
  2fd180:	58a3      	ldr	r3, [r4, r2]
  2fd182:	6818      	ldr	r0, [r3, #0]
  2fd184:	6803      	ldr	r3, [r0, #0]
  2fd186:	6a1b      	ldr	r3, [r3, #32]
  2fd188:	4798      	blx	r3
  2fd18a:	2324      	movs	r3, #36
  2fd18c:	59a2      	ldr	r2, [r4, r6]
  2fd18e:	5ceb      	ldrb	r3, [r5, r3]
  2fd190:	5cd3      	ldrb	r3, [r2, r3]
  2fd192:	061b      	lsls	r3, r3, #24
  2fd194:	161b      	asrs	r3, r3, #24
  2fd196:	2b15      	cmp	r3, #21
  2fd198:	d006      	beq.n	2fd1a8 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x250>
  2fd19a:	2b16      	cmp	r3, #22
  2fd19c:	d004      	beq.n	2fd1a8 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x250>
  2fd19e:	682a      	ldr	r2, [r5, #0]
  2fd1a0:	23ac      	movs	r3, #172
  2fd1a2:	1c28      	adds	r0, r5, #0
  2fd1a4:	58d3      	ldr	r3, [r2, r3]
  2fd1a6:	4798      	blx	r3
  2fd1a8:	f00b fdee 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2fd1ac:	2101      	movs	r1, #1
  2fd1ae:	4249      	negs	r1, r1
  2fd1b0:	f00a ff98 	bl	3080e4 <_ZN13ScriptManager7messageEi>
  2fd1b4:	2501      	movs	r5, #1
  2fd1b6:	e7ab      	b.n	2fd110 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb+0x1b8>
  2fd1b8:	00376c1a 	.word	0x00376c1a
  2fd1bc:	00002844 	.word	0x00002844
  2fd1c0:	000005a4 	.word	0x000005a4
  2fd1c4:	00000459 	.word	0x00000459
  2fd1c8:	0000045f 	.word	0x0000045f
  2fd1cc:	0000301a 	.word	0x0000301a
  2fd1d0:	0000301b 	.word	0x0000301b
  2fd1d4:	00000704 	.word	0x00000704
  2fd1d8:	00003018 	.word	0x00003018
  2fd1dc:	00003019 	.word	0x00003019
