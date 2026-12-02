/* _ZN14ScriptCommands12ScriptAssign5setupEv
 * ScriptCommands::ScriptAssign::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71965
 * Address: 0x002f2a55  Size: 0x17c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71965
 * Status: analysis listing
 */

002f2a54 <_ZN14ScriptCommands12ScriptAssign5setupEv>:
  2f2a54:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f2a56:	4647      	mov	r7, r8
  2f2a58:	b480      	push	{r7}
  2f2a5a:	1c05      	adds	r5, r0, #0
  2f2a5c:	6969      	ldr	r1, [r5, #20]
  2f2a5e:	b086      	sub	sp, #24
  2f2a60:	6840      	ldr	r0, [r0, #4]
  2f2a62:	f7f5 fa09 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2a66:	4c50      	ldr	r4, [pc, #320]	(2f2ba8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x154>)
  2f2a68:	69ee      	ldr	r6, [r5, #28]
  2f2a6a:	4950      	ldr	r1, [pc, #320]	(2f2bac <_ZN14ScriptCommands12ScriptAssign5setupEv+0x158>)
  2f2a6c:	447c      	add	r4, pc
  2f2a6e:	4680      	mov	r8, r0
  2f2a70:	1861      	adds	r1, r4, r1
  2f2a72:	1c30      	adds	r0, r6, #0
  2f2a74:	f78b eef2 	blx	27e85c <_stack+0x1fe85c>
  2f2a78:	2800      	cmp	r0, #0
  2f2a7a:	d021      	beq.n	2f2ac0 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x6c>
  2f2a7c:	686b      	ldr	r3, [r5, #4]
  2f2a7e:	695f      	ldr	r7, [r3, #20]
  2f2a80:	2f00      	cmp	r7, #0
  2f2a82:	d019      	beq.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2a84:	494a      	ldr	r1, [pc, #296]	(2f2bb0 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x15c>)
  2f2a86:	1c30      	adds	r0, r6, #0
  2f2a88:	1861      	adds	r1, r4, r1
  2f2a8a:	f78b eee8 	blx	27e85c <_stack+0x1fe85c>
  2f2a8e:	2800      	cmp	r0, #0
  2f2a90:	d048      	beq.n	2f2b24 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xd0>
  2f2a92:	4948      	ldr	r1, [pc, #288]	(2f2bb4 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x160>)
  2f2a94:	1c30      	adds	r0, r6, #0
  2f2a96:	1861      	adds	r1, r4, r1
  2f2a98:	f78b eee0 	blx	27e85c <_stack+0x1fe85c>
  2f2a9c:	2800      	cmp	r0, #0
  2f2a9e:	d113      	bne.n	2f2ac8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x74>
  2f2aa0:	4945      	ldr	r1, [pc, #276]	(2f2bb8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x164>)
  2f2aa2:	6968      	ldr	r0, [r5, #20]
  2f2aa4:	1861      	adds	r1, r4, r1
  2f2aa6:	f78b eeda 	blx	27e85c <_stack+0x1fe85c>
  2f2aaa:	2800      	cmp	r0, #0
  2f2aac:	d140      	bne.n	2f2b30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xdc>
  2f2aae:	1c38      	adds	r0, r7, #0
  2f2ab0:	f7aa fec6 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2ab4:	2800      	cmp	r0, #0
  2f2ab6:	d150      	bne.n	2f2b5a <_ZN14ScriptCommands12ScriptAssign5setupEv+0x106>
  2f2ab8:	b006      	add	sp, #24
  2f2aba:	bc04      	pop	{r2}
  2f2abc:	4690      	mov	r8, r2
  2f2abe:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f2ac0:	686b      	ldr	r3, [r5, #4]
  2f2ac2:	4642      	mov	r2, r8
  2f2ac4:	615a      	str	r2, [r3, #20]
  2f2ac6:	e7f7      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2ac8:	493c      	ldr	r1, [pc, #240]	(2f2bbc <_ZN14ScriptCommands12ScriptAssign5setupEv+0x168>)
  2f2aca:	1c30      	adds	r0, r6, #0
  2f2acc:	1861      	adds	r1, r4, r1
  2f2ace:	f78b eec6 	blx	27e85c <_stack+0x1fe85c>
  2f2ad2:	2800      	cmp	r0, #0
  2f2ad4:	d02c      	beq.n	2f2b30 <_ZN14ScriptCommands12ScriptAssign5setupEv+0xdc>
  2f2ad6:	4938      	ldr	r1, [pc, #224]	(2f2bb8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x164>)
  2f2ad8:	1c30      	adds	r0, r6, #0
  2f2ada:	1861      	adds	r1, r4, r1
  2f2adc:	f78b eebe 	blx	27e85c <_stack+0x1fe85c>
  2f2ae0:	2800      	cmp	r0, #0
  2f2ae2:	d02b      	beq.n	2f2b3c <_ZN14ScriptCommands12ScriptAssign5setupEv+0xe8>
  2f2ae4:	4936      	ldr	r1, [pc, #216]	(2f2bc0 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x16c>)
  2f2ae6:	1c30      	adds	r0, r6, #0
  2f2ae8:	1861      	adds	r1, r4, r1
  2f2aea:	f78b eeb8 	blx	27e85c <_stack+0x1fe85c>
  2f2aee:	2800      	cmp	r0, #0
  2f2af0:	d047      	beq.n	2f2b82 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x12e>
  2f2af2:	4934      	ldr	r1, [pc, #208]	(2f2bc4 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x170>)
  2f2af4:	1c30      	adds	r0, r6, #0
  2f2af6:	1861      	adds	r1, r4, r1
  2f2af8:	f78b eeb0 	blx	27e85c <_stack+0x1fe85c>
  2f2afc:	2800      	cmp	r0, #0
  2f2afe:	d037      	beq.n	2f2b70 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x11c>
  2f2b00:	4931      	ldr	r1, [pc, #196]	(2f2bc8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x174>)
  2f2b02:	1c30      	adds	r0, r6, #0
  2f2b04:	1861      	adds	r1, r4, r1
  2f2b06:	f78b eeaa 	blx	27e85c <_stack+0x1fe85c>
  2f2b0a:	2800      	cmp	r0, #0
  2f2b0c:	d1d4      	bne.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b0e:	4640      	mov	r0, r8
  2f2b10:	f7aa fe96 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2b14:	2800      	cmp	r0, #0
  2f2b16:	d13a      	bne.n	2f2b8e <_ZN14ScriptCommands12ScriptAssign5setupEv+0x13a>
  2f2b18:	683b      	ldr	r3, [r7, #0]
  2f2b1a:	1c38      	adds	r0, r7, #0
  2f2b1c:	4641      	mov	r1, r8
  2f2b1e:	6adb      	ldr	r3, [r3, #44]
  2f2b20:	4798      	blx	r3
  2f2b22:	e7c9      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b24:	683b      	ldr	r3, [r7, #0]
  2f2b26:	1c38      	adds	r0, r7, #0
  2f2b28:	4641      	mov	r1, r8
  2f2b2a:	695b      	ldr	r3, [r3, #20]
  2f2b2c:	4798      	blx	r3
  2f2b2e:	e7c3      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b30:	683b      	ldr	r3, [r7, #0]
  2f2b32:	1c38      	adds	r0, r7, #0
  2f2b34:	4641      	mov	r1, r8
  2f2b36:	69db      	ldr	r3, [r3, #28]
  2f2b38:	4798      	blx	r3
  2f2b3a:	e7bd      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b3c:	1c38      	adds	r0, r7, #0
  2f2b3e:	f7aa fe7f 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2b42:	2800      	cmp	r0, #0
  2f2b44:	d0b8      	beq.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b46:	4668      	mov	r0, sp
  2f2b48:	1c39      	adds	r1, r7, #0
  2f2b4a:	f019 fcd3 	bl	30c4f4 <_ZNK9Character19getCoverDestinationEv>
  2f2b4e:	1c38      	adds	r0, r7, #0
  2f2b50:	4669      	mov	r1, sp
  2f2b52:	221f      	movs	r2, #31
  2f2b54:	f019 fd8c 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  2f2b58:	e7ae      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b5a:	ac03      	add	r4, sp, #12
  2f2b5c:	1c20      	adds	r0, r4, #0
  2f2b5e:	1c39      	adds	r1, r7, #0
  2f2b60:	f019 fcc8 	bl	30c4f4 <_ZNK9Character19getCoverDestinationEv>
  2f2b64:	1c38      	adds	r0, r7, #0
  2f2b66:	1c21      	adds	r1, r4, #0
  2f2b68:	221f      	movs	r2, #31
  2f2b6a:	f019 fd81 	bl	30c670 <_ZN9Character14setDestinationERKN6glitch4core8vector3dIfEEi>
  2f2b6e:	e7a3      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b70:	1c38      	adds	r0, r7, #0
  2f2b72:	f7aa fe65 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2b76:	2800      	cmp	r0, #0
  2f2b78:	d09e      	beq.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b7a:	4b14      	ldr	r3, [pc, #80]	(2f2bcc <_ZN14ScriptCommands12ScriptAssign5setupEv+0x178>)
  2f2b7c:	4642      	mov	r2, r8
  2f2b7e:	50fa      	str	r2, [r7, r3]
  2f2b80:	e79a      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b82:	683b      	ldr	r3, [r7, #0]
  2f2b84:	1c38      	adds	r0, r7, #0
  2f2b86:	4641      	mov	r1, r8
  2f2b88:	6a5b      	ldr	r3, [r3, #36]
  2f2b8a:	4798      	blx	r3
  2f2b8c:	e794      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2b8e:	683b      	ldr	r3, [r7, #0]
  2f2b90:	4640      	mov	r0, r8
  2f2b92:	6adc      	ldr	r4, [r3, #44]
  2f2b94:	4643      	mov	r3, r8
  2f2b96:	681a      	ldr	r2, [r3, #0]
  2f2b98:	2386      	movs	r3, #134
  2f2b9a:	005b      	lsls	r3, r3, #1
  2f2b9c:	58d3      	ldr	r3, [r2, r3]
  2f2b9e:	4798      	blx	r3
  2f2ba0:	1c01      	adds	r1, r0, #0
  2f2ba2:	1c38      	adds	r0, r7, #0
  2f2ba4:	47a0      	blx	r4
  2f2ba6:	e787      	b.n	2f2ab8 <_ZN14ScriptCommands12ScriptAssign5setupEv+0x64>
  2f2ba8:	00381118 	.word	0x00381118
  2f2bac:	fff48a60 	.word	0xfff48a60
  2f2bb0:	fff48a68 	.word	0xfff48a68
  2f2bb4:	fff48a70 	.word	0xfff48a70
  2f2bb8:	fff440dc 	.word	0xfff440dc
  2f2bbc:	fff48a7c 	.word	0xfff48a7c
  2f2bc0:	fff43d18 	.word	0xfff43d18
  2f2bc4:	fff48c18 	.word	0xfff48c18
  2f2bc8:	fff48a94 	.word	0xfff48a94
  2f2bcc:	0000064c 	.word	0x0000064c
