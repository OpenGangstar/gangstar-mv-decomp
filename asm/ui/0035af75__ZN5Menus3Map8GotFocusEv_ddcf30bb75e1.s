/* _ZN5Menus3Map8GotFocusEv
 * Menus::Map::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71886
 * Address: 0x0035af75  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71886
 * Status: analysis listing
 */

0035af74 <_ZN5Menus3Map8GotFocusEv>:
  35af74:	b5f0      	push	{r4, r5, r6, r7, lr}
  35af76:	4647      	mov	r7, r8
  35af78:	b480      	push	{r7}
  35af7a:	1c04      	adds	r4, r0, #0
  35af7c:	f7ff fbb0 	bl	35a6e0 <_ZN5Menus10InGameMenu8GotFocusEv>
  35af80:	23fa      	movs	r3, #250
  35af82:	6763      	str	r3, [r4, #116]
  35af84:	2201      	movs	r2, #1
  35af86:	2371      	movs	r3, #113
  35af88:	54e2      	strb	r2, [r4, r3]
  35af8a:	f7fa ffa7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35af8e:	23f6      	movs	r3, #246
  35af90:	005b      	lsls	r3, r3, #1
  35af92:	4e39      	ldr	r6, [pc, #228]	(35b078 <_ZN5Menus3Map8GotFocusEv+0x104>)
  35af94:	58c3      	ldr	r3, [r0, r3]
  35af96:	1c05      	adds	r5, r0, #0
  35af98:	447e      	add	r6, pc
  35af9a:	2400      	movs	r4, #0
  35af9c:	2b01      	cmp	r3, #1
  35af9e:	dd03      	ble.n	35afa8 <_ZN5Menus3Map8GotFocusEv+0x34>
  35afa0:	23f4      	movs	r3, #244
  35afa2:	005b      	lsls	r3, r3, #1
  35afa4:	58c3      	ldr	r3, [r0, r3]
  35afa6:	685c      	ldr	r4, [r3, #4]
  35afa8:	1c20      	adds	r0, r4, #0
  35afaa:	2100      	movs	r1, #0
  35afac:	4a33      	ldr	r2, [pc, #204]	(35b07c <_ZN5Menus3Map8GotFocusEv+0x108>)
  35afae:	2301      	movs	r3, #1
  35afb0:	f003 fe38 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35afb4:	1c20      	adds	r0, r4, #0
  35afb6:	2101      	movs	r1, #1
  35afb8:	4a31      	ldr	r2, [pc, #196]	(35b080 <_ZN5Menus3Map8GotFocusEv+0x10c>)
  35afba:	2301      	movs	r3, #1
  35afbc:	f003 fe32 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35afc0:	1c20      	adds	r0, r4, #0
  35afc2:	2102      	movs	r1, #2
  35afc4:	4a2f      	ldr	r2, [pc, #188]	(35b084 <_ZN5Menus3Map8GotFocusEv+0x110>)
  35afc6:	2301      	movs	r3, #1
  35afc8:	f003 fe2c 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35afcc:	4a2e      	ldr	r2, [pc, #184]	(35b088 <_ZN5Menus3Map8GotFocusEv+0x114>)
  35afce:	2301      	movs	r3, #1
  35afd0:	1c20      	adds	r0, r4, #0
  35afd2:	2103      	movs	r1, #3
  35afd4:	f003 fe26 	bl	35ec24 <_ZN7Widgets6IGMenu13SetButtonInfoENS0_7eButtonEib>
  35afd8:	1c20      	adds	r0, r4, #0
  35afda:	492c      	ldr	r1, [pc, #176]	(35b08c <_ZN5Menus3Map8GotFocusEv+0x118>)
  35afdc:	f003 f86a 	bl	35e0b4 <_ZN7Widgets6IGMenu12SetTitleTextEi>
  35afe0:	1c20      	adds	r0, r4, #0
  35afe2:	492b      	ldr	r1, [pc, #172]	(35b090 <_ZN5Menus3Map8GotFocusEv+0x11c>)
  35afe4:	f003 f868 	bl	35e0b8 <_ZN7Widgets6IGMenu17SetBackButtonTextEi>
  35afe8:	492a      	ldr	r1, [pc, #168]	(35b094 <_ZN5Menus3Map8GotFocusEv+0x120>)
  35afea:	1c20      	adds	r0, r4, #0
  35afec:	1871      	adds	r1, r6, r1
  35afee:	f005 fa15 	bl	36041c <_ZN7Widgets6IGMenu9GoToFrameEPKc>
  35aff2:	23f6      	movs	r3, #246
  35aff4:	005b      	lsls	r3, r3, #1
  35aff6:	58eb      	ldr	r3, [r5, r3]
  35aff8:	2200      	movs	r2, #0
  35affa:	4690      	mov	r8, r2
  35affc:	2b02      	cmp	r3, #2
  35affe:	dd04      	ble.n	35b00a <_ZN5Menus3Map8GotFocusEv+0x96>
  35b000:	23f4      	movs	r3, #244
  35b002:	005b      	lsls	r3, r3, #1
  35b004:	58eb      	ldr	r3, [r5, r3]
  35b006:	689b      	ldr	r3, [r3, #8]
  35b008:	4698      	mov	r8, r3
  35b00a:	f772 fea5 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35b00e:	6840      	ldr	r0, [r0, #4]
  35b010:	f789 fe48 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  35b014:	1c07      	adds	r7, r0, #0
  35b016:	f7ad feb7 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35b01a:	2380      	movs	r3, #128
  35b01c:	00db      	lsls	r3, r3, #3
  35b01e:	58c3      	ldr	r3, [r0, r3]
  35b020:	2b00      	cmp	r3, #0
  35b022:	d121      	bne.n	35b068 <_ZN5Menus3Map8GotFocusEv+0xf4>
  35b024:	1c7b      	adds	r3, r7, #1
  35b026:	d024      	beq.n	35b072 <_ZN5Menus3Map8GotFocusEv+0xfe>
  35b028:	4640      	mov	r0, r8
  35b02a:	1c39      	adds	r1, r7, #0
  35b02c:	f003 f848 	bl	35e0c0 <_ZN7Widgets9Objective16SetObjectiveTextEi>
  35b030:	1c28      	adds	r0, r5, #0
  35b032:	f7fd f9cd 	bl	3583d0 <_ZN11MenuManager7initMapEv>
  35b036:	23f6      	movs	r3, #246
  35b038:	005b      	lsls	r3, r3, #1
  35b03a:	58eb      	ldr	r3, [r5, r3]
  35b03c:	2000      	movs	r0, #0
  35b03e:	2b1d      	cmp	r3, #29
  35b040:	dd03      	ble.n	35b04a <_ZN5Menus3Map8GotFocusEv+0xd6>
  35b042:	23f4      	movs	r3, #244
  35b044:	005b      	lsls	r3, r3, #1
  35b046:	58eb      	ldr	r3, [r5, r3]
  35b048:	6f58      	ldr	r0, [r3, #116]
  35b04a:	2101      	movs	r1, #1
  35b04c:	f007 f8aa 	bl	3621a4 <_ZN7Widgets8BlackBox8SetStateENS0_6eStateE>
  35b050:	1c20      	adds	r0, r4, #0
  35b052:	2105      	movs	r1, #5
  35b054:	2200      	movs	r2, #0
  35b056:	f006 ff45 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35b05a:	4b0f      	ldr	r3, [pc, #60]	(35b098 <_ZN5Menus3Map8GotFocusEv+0x124>)
  35b05c:	2201      	movs	r2, #1
  35b05e:	58f3      	ldr	r3, [r6, r3]
  35b060:	701a      	strb	r2, [r3, #0]
  35b062:	bc04      	pop	{r2}
  35b064:	4690      	mov	r8, r2
  35b066:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35b068:	4640      	mov	r0, r8
  35b06a:	490c      	ldr	r1, [pc, #48]	(35b09c <_ZN5Menus3Map8GotFocusEv+0x128>)
  35b06c:	f003 f828 	bl	35e0c0 <_ZN7Widgets9Objective16SetObjectiveTextEi>
  35b070:	e7de      	b.n	35b030 <_ZN5Menus3Map8GotFocusEv+0xbc>
  35b072:	4f0b      	ldr	r7, [pc, #44]	(35b0a0 <_ZN5Menus3Map8GotFocusEv+0x12c>)
  35b074:	e7d8      	b.n	35b028 <_ZN5Menus3Map8GotFocusEv+0xb4>
  35b076:	46c0      	nop			(mov r8, r8)
  35b078:	00318bec 	.word	0x00318bec
  35b07c:	00001032 	.word	0x00001032
  35b080:	00001033 	.word	0x00001033
  35b084:	00001034 	.word	0x00001034
  35b088:	0000100f 	.word	0x0000100f
  35b08c:	0000105b 	.word	0x0000105b
  35b090:	0000102b 	.word	0x0000102b
  35b094:	fff4fe1c 	.word	0xfff4fe1c
  35b098:	0000129c 	.word	0x0000129c
  35b09c:	00003150 	.word	0x00003150
  35b0a0:	0000105f 	.word	0x0000105f
