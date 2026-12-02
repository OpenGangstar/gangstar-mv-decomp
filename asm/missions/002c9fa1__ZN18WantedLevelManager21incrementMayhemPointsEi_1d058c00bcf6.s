/* _ZN18WantedLevelManager21incrementMayhemPointsEi
 * WantedLevelManager::incrementMayhemPoints(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51480
 * Address: 0x002c9fa1  Size: 0xd0
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:WantedLevelManager
 * Source file candidate: WantedLevelManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51480
 * Status: analysis listing
 */

002c9fa0 <_ZN18WantedLevelManager21incrementMayhemPointsEi>:
  2c9fa0:	b570      	push	{r4, r5, r6, lr}
  2c9fa2:	4d2f      	ldr	r5, [pc, #188]	(2ca060 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xc0>)
  2c9fa4:	6846      	ldr	r6, [r0, #4]
  2c9fa6:	1c04      	adds	r4, r0, #0
  2c9fa8:	447d      	add	r5, pc
  2c9faa:	2e04      	cmp	r6, #4
  2c9fac:	dc25      	bgt.n	2c9ffa <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x5a>
  2c9fae:	2362      	movs	r3, #98
  2c9fb0:	5cc3      	ldrb	r3, [r0, r3]
  2c9fb2:	2b00      	cmp	r3, #0
  2c9fb4:	d121      	bne.n	2c9ffa <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x5a>
  2c9fb6:	6942      	ldr	r2, [r0, #20]
  2c9fb8:	0089      	lsls	r1, r1, #2
  2c9fba:	588a      	ldr	r2, [r1, r2]
  2c9fbc:	00b1      	lsls	r1, r6, #2
  2c9fbe:	6852      	ldr	r2, [r2, #4]
  2c9fc0:	5888      	ldr	r0, [r1, r2]
  2c9fc2:	68e2      	ldr	r2, [r4, #12]
  2c9fc4:	1880      	adds	r0, r0, r2
  2c9fc6:	60e0      	str	r0, [r4, #12]
  2c9fc8:	2800      	cmp	r0, #0
  2c9fca:	db17      	blt.n	2c9ffc <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x5c>
  2c9fcc:	33f4      	adds	r3, #244
  2c9fce:	33ff      	adds	r3, #255
  2c9fd0:	4298      	cmp	r0, r3
  2c9fd2:	dd38      	ble.n	2ca046 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xa6>
  2c9fd4:	23fa      	movs	r3, #250
  2c9fd6:	005b      	lsls	r3, r3, #1
  2c9fd8:	60e3      	str	r3, [r4, #12]
  2c9fda:	2005      	movs	r0, #5
  2c9fdc:	6060      	str	r0, [r4, #4]
  2c9fde:	42b0      	cmp	r0, r6
  2c9fe0:	d00d      	beq.n	2c9ffe <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x5e>
  2c9fe2:	4e20      	ldr	r6, [pc, #128]	(2ca064 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xc4>)
  2c9fe4:	59ab      	ldr	r3, [r5, r6]
  2c9fe6:	781b      	ldrb	r3, [r3, #0]
  2c9fe8:	2b00      	cmp	r3, #0
  2c9fea:	d00d      	beq.n	2ca008 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x68>
  2c9fec:	2364      	movs	r3, #100
  2c9fee:	4358      	muls	r0, r3
  2c9ff0:	4b1a      	ldr	r3, [pc, #104]	(2ca05c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xbc>)
  2c9ff2:	4a19      	ldr	r2, [pc, #100]	(2ca058 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xb8>)
  2c9ff4:	6522      	str	r2, [r4, #80]
  2c9ff6:	6563      	str	r3, [r4, #84]
  2c9ff8:	60e0      	str	r0, [r4, #12]
  2c9ffa:	bd70      	pop	{r4, r5, r6, pc}
  2c9ffc:	60e3      	str	r3, [r4, #12]
  2c9ffe:	4b17      	ldr	r3, [pc, #92]	(2ca05c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xbc>)
  2ca000:	4a15      	ldr	r2, [pc, #84]	(2ca058 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xb8>)
  2ca002:	6522      	str	r2, [r4, #80]
  2ca004:	6563      	str	r3, [r4, #84]
  2ca006:	e7f8      	b.n	2c9ffa <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x5a>
  2ca008:	f003 fea6 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2ca00c:	6803      	ldr	r3, [r0, #0]
  2ca00e:	07da      	lsls	r2, r3, #31
  2ca010:	d517      	bpl.n	2ca042 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xa2>
  2ca012:	f08b ff63 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2ca016:	4914      	ldr	r1, [pc, #80]	(2ca068 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xc8>)
  2ca018:	4a14      	ldr	r2, [pc, #80]	(2ca06c <_ZN18WantedLevelManager21incrementMayhemPointsEi+0xcc>)
  2ca01a:	f08a fc5d 	bl	3548d8 <_ZN11MenuManager14setTutorialIdsEii>
  2ca01e:	f08b ff5d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2ca022:	f08a fca9 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2ca026:	2800      	cmp	r0, #0
  2ca028:	dd04      	ble.n	2ca034 <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x94>
  2ca02a:	f08b ff57 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2ca02e:	2100      	movs	r1, #0
  2ca030:	f08b fa66 	bl	355500 <_ZN11MenuManager6popAllEb>
  2ca034:	f7ba ffd0 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  2ca038:	f7ff ff98 	bl	2c9f6c <_ZN12StateMachine9pushStateI18GSBlockingTutorialEEPT_v>
  2ca03c:	59ab      	ldr	r3, [r5, r6]
  2ca03e:	2201      	movs	r2, #1
  2ca040:	701a      	strb	r2, [r3, #0]
  2ca042:	6860      	ldr	r0, [r4, #4]
  2ca044:	e7d2      	b.n	2c9fec <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x4c>
  2ca046:	2863      	cmp	r0, #99
  2ca048:	ddd9      	ble.n	2c9ffe <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x5e>
  2ca04a:	2164      	movs	r1, #100
  2ca04c:	f7b4 ebd6 	blx	27e7fc <_stack+0x1fe7fc>
  2ca050:	e7c4      	b.n	2c9fdc <_ZN18WantedLevelManager21incrementMayhemPointsEi+0x3c>
  2ca052:	46c0      	nop			(mov r8, r8)
  2ca054:	46c0      	nop			(mov r8, r8)
  2ca056:	46c0      	nop			(mov r8, r8)
  2ca058:	00000000 	.word	0x00000000
  2ca05c:	00000000 	.word	0x00000000
  2ca060:	003a9bdc 	.word	0x003a9bdc
  2ca064:	00001fc0 	.word	0x00001fc0
  2ca068:	00003097 	.word	0x00003097
  2ca06c:	00003098 	.word	0x00003098
