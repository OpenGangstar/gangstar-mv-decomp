/* _ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti
 * ScriptCommands::StoryWaitEscape::hasEscapedFrom(LevelObject const&, int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61195
 * Address: 0x002f9ff9  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61195
 * Status: analysis listing
 */

002f9ff8 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti>:
  2f9ff8:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f9ffa:	4657      	mov	r7, sl
  2f9ffc:	4646      	mov	r6, r8
  2f9ffe:	b4c0      	push	{r6, r7}
  2fa000:	4b3c      	ldr	r3, [pc, #240]	(2fa0f4 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0xfc>)
  2fa002:	4692      	mov	sl, r2
  2fa004:	4a3c      	ldr	r2, [pc, #240]	(2fa0f8 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0x100>)
  2fa006:	447b      	add	r3, pc
  2fa008:	b08b      	sub	sp, #44
  2fa00a:	589b      	ldr	r3, [r3, r2]
  2fa00c:	1c0c      	adds	r4, r1, #0
  2fa00e:	681d      	ldr	r5, [r3, #0]
  2fa010:	1d2e      	adds	r6, r5, #4
  2fa012:	1c30      	adds	r0, r6, #0
  2fa014:	f794 fb9c 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  2fa018:	2800      	cmp	r0, #0
  2fa01a:	d05f      	beq.n	2fa0dc <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0xe4>
  2fa01c:	682b      	ldr	r3, [r5, #0]
  2fa01e:	1c28      	adds	r0, r5, #0
  2fa020:	ae07      	add	r6, sp, #28
  2fa022:	6c5b      	ldr	r3, [r3, #68]
  2fa024:	4798      	blx	r3
  2fa026:	6803      	ldr	r3, [r0, #0]
  2fa028:	1c01      	adds	r1, r0, #0
  2fa02a:	1c30      	adds	r0, r6, #0
  2fa02c:	6ddb      	ldr	r3, [r3, #92]
  2fa02e:	4798      	blx	r3
  2fa030:	6873      	ldr	r3, [r6, #4]
  2fa032:	9d07      	ldr	r5, [sp, #28]
  2fa034:	68b7      	ldr	r7, [r6, #8]
  2fa036:	4698      	mov	r8, r3
  2fa038:	6823      	ldr	r3, [r4, #0]
  2fa03a:	ae01      	add	r6, sp, #4
  2fa03c:	1c30      	adds	r0, r6, #0
  2fa03e:	6ddb      	ldr	r3, [r3, #92]
  2fa040:	1c21      	adds	r1, r4, #0
  2fa042:	4798      	blx	r3
  2fa044:	1c28      	adds	r0, r5, #0
  2fa046:	9901      	ldr	r1, [sp, #4]
  2fa048:	f784 ec2c 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa04c:	6871      	ldr	r1, [r6, #4]
  2fa04e:	1c05      	adds	r5, r0, #0
  2fa050:	4640      	mov	r0, r8
  2fa052:	f784 ec28 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa056:	68b1      	ldr	r1, [r6, #8]
  2fa058:	4680      	mov	r8, r0
  2fa05a:	1c38      	adds	r0, r7, #0
  2fa05c:	f784 ec22 	blx	27e8a4 <_stack+0x1fe8a4>
  2fa060:	1c06      	adds	r6, r0, #0
  2fa062:	1c20      	adds	r0, r4, #0
  2fa064:	f7a3 fb86 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2fa068:	2800      	cmp	r0, #0
  2fa06a:	d009      	beq.n	2fa080 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0x88>
  2fa06c:	4b23      	ldr	r3, [pc, #140]	(2fa0fc <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0x104>)
  2fa06e:	5ce3      	ldrb	r3, [r4, r3]
  2fa070:	2b00      	cmp	r3, #0
  2fa072:	d00c      	beq.n	2fa08e <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0x96>
  2fa074:	2001      	movs	r0, #1
  2fa076:	b00b      	add	sp, #44
  2fa078:	bc0c      	pop	{r2, r3}
  2fa07a:	4690      	mov	r8, r2
  2fa07c:	469a      	mov	sl, r3
  2fa07e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2fa080:	6822      	ldr	r2, [r4, #0]
  2fa082:	2388      	movs	r3, #136
  2fa084:	1c20      	adds	r0, r4, #0
  2fa086:	58d3      	ldr	r3, [r2, r3]
  2fa088:	4798      	blx	r3
  2fa08a:	2800      	cmp	r0, #0
  2fa08c:	d1f2      	bne.n	2fa074 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0x7c>
  2fa08e:	4653      	mov	r3, sl
  2fa090:	4650      	mov	r0, sl
  2fa092:	4358      	muls	r0, r3
  2fa094:	f784 ee7c 	blx	27ed90 <_stack+0x1fed90>
  2fa098:	1c29      	adds	r1, r5, #0
  2fa09a:	1c07      	adds	r7, r0, #0
  2fa09c:	1c28      	adds	r0, r5, #0
  2fa09e:	f785 e876 	blx	27f18c <_stack+0x1ff18c>
  2fa0a2:	4641      	mov	r1, r8
  2fa0a4:	1c05      	adds	r5, r0, #0
  2fa0a6:	4640      	mov	r0, r8
  2fa0a8:	f785 e870 	blx	27f18c <_stack+0x1ff18c>
  2fa0ac:	1c01      	adds	r1, r0, #0
  2fa0ae:	1c28      	adds	r0, r5, #0
  2fa0b0:	f784 ef94 	blx	27efdc <_stack+0x1fefdc>
  2fa0b4:	1c31      	adds	r1, r6, #0
  2fa0b6:	1c05      	adds	r5, r0, #0
  2fa0b8:	1c30      	adds	r0, r6, #0
  2fa0ba:	f785 e868 	blx	27f18c <_stack+0x1ff18c>
  2fa0be:	1c01      	adds	r1, r0, #0
  2fa0c0:	1c28      	adds	r0, r5, #0
  2fa0c2:	f784 ef8c 	blx	27efdc <_stack+0x1fefdc>
  2fa0c6:	1c01      	adds	r1, r0, #0
  2fa0c8:	1c38      	adds	r0, r7, #0
  2fa0ca:	2400      	movs	r4, #0
  2fa0cc:	f784 ed88 	blx	27ebe0 <_stack+0x1febe0>
  2fa0d0:	2800      	cmp	r0, #0
  2fa0d2:	d000      	beq.n	2fa0d6 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0xde>
  2fa0d4:	2401      	movs	r4, #1
  2fa0d6:	0624      	lsls	r4, r4, #24
  2fa0d8:	0e20      	lsrs	r0, r4, #24
  2fa0da:	e7cc      	b.n	2fa076 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0x7e>
  2fa0dc:	686b      	ldr	r3, [r5, #4]
  2fa0de:	af04      	add	r7, sp, #16
  2fa0e0:	1c38      	adds	r0, r7, #0
  2fa0e2:	6ddb      	ldr	r3, [r3, #92]
  2fa0e4:	1c31      	adds	r1, r6, #0
  2fa0e6:	4798      	blx	r3
  2fa0e8:	687b      	ldr	r3, [r7, #4]
  2fa0ea:	9d04      	ldr	r5, [sp, #16]
  2fa0ec:	68bf      	ldr	r7, [r7, #8]
  2fa0ee:	4698      	mov	r8, r3
  2fa0f0:	e7a2      	b.n	2fa038 <_ZNK14ScriptCommands15StoryWaitEscape14hasEscapedFromERK11LevelObjecti+0x40>
  2fa0f2:	46c0      	nop			(mov r8, r8)
  2fa0f4:	00379b7e 	.word	0x00379b7e
  2fa0f8:	00002844 	.word	0x00002844
  2fa0fc:	00000385 	.word	0x00000385
