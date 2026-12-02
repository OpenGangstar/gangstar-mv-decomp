/* _ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream
 * Structs::CommonCharacterSoundFX::Read(DataStream&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65612
 * Address: 0x0036bc3d  Size: 0x3f0
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Structs; source-marker subsystem differs:audio
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65612
 * Status: analysis listing
 */

0036bc3c <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream>:
  36bc3c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36bc3e:	4657      	mov	r7, sl
  36bc40:	4646      	mov	r6, r8
  36bc42:	b4c0      	push	{r6, r7}
  36bc44:	4ad0      	ldr	r2, [pc, #832]	(36bf88 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x34c>)
  36bc46:	1c04      	adds	r4, r0, #0
  36bc48:	1c08      	adds	r0, r1, #0
  36bc4a:	4690      	mov	r8, r2
  36bc4c:	1c0d      	adds	r5, r1, #0
  36bc4e:	f7fd fd09 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bc52:	4bce      	ldr	r3, [pc, #824]	(36bf8c <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x350>)
  36bc54:	44f8      	add	r8, pc
  36bc56:	4641      	mov	r1, r8
  36bc58:	469a      	mov	sl, r3
  36bc5a:	6020      	str	r0, [r4, #0]
  36bc5c:	2302      	movs	r3, #2
  36bc5e:	0080      	lsls	r0, r0, #2
  36bc60:	4451      	add	r1, sl
  36bc62:	2297      	movs	r2, #151
  36bc64:	f715 fc5c 	bl	281520 <_Z11CustomAllocjPKcii>
  36bc68:	6823      	ldr	r3, [r4, #0]
  36bc6a:	1c07      	adds	r7, r0, #0
  36bc6c:	6060      	str	r0, [r4, #4]
  36bc6e:	2b00      	cmp	r3, #0
  36bc70:	dd0b      	ble.n	36bc8a <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x4e>
  36bc72:	2600      	movs	r6, #0
  36bc74:	e000      	b.n	36bc78 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x3c>
  36bc76:	6867      	ldr	r7, [r4, #4]
  36bc78:	1c28      	adds	r0, r5, #0
  36bc7a:	f7fd fcf3 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bc7e:	00b3      	lsls	r3, r6, #2
  36bc80:	51d8      	str	r0, [r3, r7]
  36bc82:	6823      	ldr	r3, [r4, #0]
  36bc84:	3601      	adds	r6, #1
  36bc86:	42b3      	cmp	r3, r6
  36bc88:	dcf5      	bgt.n	36bc76 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x3a>
  36bc8a:	1c28      	adds	r0, r5, #0
  36bc8c:	f7fd fcea 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bc90:	4641      	mov	r1, r8
  36bc92:	60a0      	str	r0, [r4, #8]
  36bc94:	2302      	movs	r3, #2
  36bc96:	0080      	lsls	r0, r0, #2
  36bc98:	4451      	add	r1, sl
  36bc9a:	229d      	movs	r2, #157
  36bc9c:	f715 fc40 	bl	281520 <_Z11CustomAllocjPKcii>
  36bca0:	68a3      	ldr	r3, [r4, #8]
  36bca2:	1c07      	adds	r7, r0, #0
  36bca4:	60e0      	str	r0, [r4, #12]
  36bca6:	2b00      	cmp	r3, #0
  36bca8:	dd0b      	ble.n	36bcc2 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x86>
  36bcaa:	2600      	movs	r6, #0
  36bcac:	e000      	b.n	36bcb0 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x74>
  36bcae:	68e7      	ldr	r7, [r4, #12]
  36bcb0:	1c28      	adds	r0, r5, #0
  36bcb2:	f7fd fcd7 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bcb6:	00b3      	lsls	r3, r6, #2
  36bcb8:	51d8      	str	r0, [r3, r7]
  36bcba:	68a3      	ldr	r3, [r4, #8]
  36bcbc:	3601      	adds	r6, #1
  36bcbe:	42b3      	cmp	r3, r6
  36bcc0:	dcf5      	bgt.n	36bcae <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x72>
  36bcc2:	1c28      	adds	r0, r5, #0
  36bcc4:	f7fd fcce 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bcc8:	4641      	mov	r1, r8
  36bcca:	6120      	str	r0, [r4, #16]
  36bccc:	2302      	movs	r3, #2
  36bcce:	0080      	lsls	r0, r0, #2
  36bcd0:	4451      	add	r1, sl
  36bcd2:	22a3      	movs	r2, #163
  36bcd4:	f715 fc24 	bl	281520 <_Z11CustomAllocjPKcii>
  36bcd8:	6923      	ldr	r3, [r4, #16]
  36bcda:	1c07      	adds	r7, r0, #0
  36bcdc:	6160      	str	r0, [r4, #20]
  36bcde:	2b00      	cmp	r3, #0
  36bce0:	dd0b      	ble.n	36bcfa <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0xbe>
  36bce2:	2600      	movs	r6, #0
  36bce4:	e000      	b.n	36bce8 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0xac>
  36bce6:	6967      	ldr	r7, [r4, #20]
  36bce8:	1c28      	adds	r0, r5, #0
  36bcea:	f7fd fcbb 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bcee:	00b3      	lsls	r3, r6, #2
  36bcf0:	51d8      	str	r0, [r3, r7]
  36bcf2:	6923      	ldr	r3, [r4, #16]
  36bcf4:	3601      	adds	r6, #1
  36bcf6:	42b3      	cmp	r3, r6
  36bcf8:	dcf5      	bgt.n	36bce6 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0xaa>
  36bcfa:	1c28      	adds	r0, r5, #0
  36bcfc:	f7fd fcb2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bd00:	4641      	mov	r1, r8
  36bd02:	61a0      	str	r0, [r4, #24]
  36bd04:	2302      	movs	r3, #2
  36bd06:	0080      	lsls	r0, r0, #2
  36bd08:	4451      	add	r1, sl
  36bd0a:	22a9      	movs	r2, #169
  36bd0c:	f715 fc08 	bl	281520 <_Z11CustomAllocjPKcii>
  36bd10:	69a3      	ldr	r3, [r4, #24]
  36bd12:	1c07      	adds	r7, r0, #0
  36bd14:	61e0      	str	r0, [r4, #28]
  36bd16:	2b00      	cmp	r3, #0
  36bd18:	dd0b      	ble.n	36bd32 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0xf6>
  36bd1a:	2600      	movs	r6, #0
  36bd1c:	e000      	b.n	36bd20 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0xe4>
  36bd1e:	69e7      	ldr	r7, [r4, #28]
  36bd20:	1c28      	adds	r0, r5, #0
  36bd22:	f7fd fc9f 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bd26:	00b3      	lsls	r3, r6, #2
  36bd28:	51d8      	str	r0, [r3, r7]
  36bd2a:	69a3      	ldr	r3, [r4, #24]
  36bd2c:	3601      	adds	r6, #1
  36bd2e:	42b3      	cmp	r3, r6
  36bd30:	dcf5      	bgt.n	36bd1e <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0xe2>
  36bd32:	1c28      	adds	r0, r5, #0
  36bd34:	f7fd fc96 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bd38:	4641      	mov	r1, r8
  36bd3a:	6220      	str	r0, [r4, #32]
  36bd3c:	2302      	movs	r3, #2
  36bd3e:	0080      	lsls	r0, r0, #2
  36bd40:	4451      	add	r1, sl
  36bd42:	22af      	movs	r2, #175
  36bd44:	f715 fbec 	bl	281520 <_Z11CustomAllocjPKcii>
  36bd48:	6a23      	ldr	r3, [r4, #32]
  36bd4a:	1c07      	adds	r7, r0, #0
  36bd4c:	6260      	str	r0, [r4, #36]
  36bd4e:	2b00      	cmp	r3, #0
  36bd50:	dd0b      	ble.n	36bd6a <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x12e>
  36bd52:	2600      	movs	r6, #0
  36bd54:	e000      	b.n	36bd58 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x11c>
  36bd56:	6a67      	ldr	r7, [r4, #36]
  36bd58:	1c28      	adds	r0, r5, #0
  36bd5a:	f7fd fc83 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bd5e:	00b3      	lsls	r3, r6, #2
  36bd60:	51d8      	str	r0, [r3, r7]
  36bd62:	6a23      	ldr	r3, [r4, #32]
  36bd64:	3601      	adds	r6, #1
  36bd66:	42b3      	cmp	r3, r6
  36bd68:	dcf5      	bgt.n	36bd56 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x11a>
  36bd6a:	1c28      	adds	r0, r5, #0
  36bd6c:	f7fd fc7a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bd70:	4641      	mov	r1, r8
  36bd72:	62a0      	str	r0, [r4, #40]
  36bd74:	2302      	movs	r3, #2
  36bd76:	0080      	lsls	r0, r0, #2
  36bd78:	4451      	add	r1, sl
  36bd7a:	22b5      	movs	r2, #181
  36bd7c:	f715 fbd0 	bl	281520 <_Z11CustomAllocjPKcii>
  36bd80:	6aa3      	ldr	r3, [r4, #40]
  36bd82:	1c07      	adds	r7, r0, #0
  36bd84:	62e0      	str	r0, [r4, #44]
  36bd86:	2b00      	cmp	r3, #0
  36bd88:	dd0b      	ble.n	36bda2 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x166>
  36bd8a:	2600      	movs	r6, #0
  36bd8c:	e000      	b.n	36bd90 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x154>
  36bd8e:	6ae7      	ldr	r7, [r4, #44]
  36bd90:	1c28      	adds	r0, r5, #0
  36bd92:	f7fd fc67 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bd96:	00b3      	lsls	r3, r6, #2
  36bd98:	51d8      	str	r0, [r3, r7]
  36bd9a:	6aa3      	ldr	r3, [r4, #40]
  36bd9c:	3601      	adds	r6, #1
  36bd9e:	42b3      	cmp	r3, r6
  36bda0:	dcf5      	bgt.n	36bd8e <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x152>
  36bda2:	1c28      	adds	r0, r5, #0
  36bda4:	f7fd fc5e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bda8:	4641      	mov	r1, r8
  36bdaa:	6320      	str	r0, [r4, #48]
  36bdac:	2302      	movs	r3, #2
  36bdae:	0080      	lsls	r0, r0, #2
  36bdb0:	4451      	add	r1, sl
  36bdb2:	22bb      	movs	r2, #187
  36bdb4:	f715 fbb4 	bl	281520 <_Z11CustomAllocjPKcii>
  36bdb8:	6b23      	ldr	r3, [r4, #48]
  36bdba:	1c07      	adds	r7, r0, #0
  36bdbc:	6360      	str	r0, [r4, #52]
  36bdbe:	2b00      	cmp	r3, #0
  36bdc0:	dd0b      	ble.n	36bdda <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x19e>
  36bdc2:	2600      	movs	r6, #0
  36bdc4:	e000      	b.n	36bdc8 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x18c>
  36bdc6:	6b67      	ldr	r7, [r4, #52]
  36bdc8:	1c28      	adds	r0, r5, #0
  36bdca:	f7fd fc4b 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bdce:	00b3      	lsls	r3, r6, #2
  36bdd0:	51d8      	str	r0, [r3, r7]
  36bdd2:	6b23      	ldr	r3, [r4, #48]
  36bdd4:	3601      	adds	r6, #1
  36bdd6:	42b3      	cmp	r3, r6
  36bdd8:	dcf5      	bgt.n	36bdc6 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x18a>
  36bdda:	1c28      	adds	r0, r5, #0
  36bddc:	f7fd fc42 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bde0:	4641      	mov	r1, r8
  36bde2:	63a0      	str	r0, [r4, #56]
  36bde4:	2302      	movs	r3, #2
  36bde6:	0080      	lsls	r0, r0, #2
  36bde8:	4451      	add	r1, sl
  36bdea:	22c1      	movs	r2, #193
  36bdec:	f715 fb98 	bl	281520 <_Z11CustomAllocjPKcii>
  36bdf0:	6ba3      	ldr	r3, [r4, #56]
  36bdf2:	1c07      	adds	r7, r0, #0
  36bdf4:	63e0      	str	r0, [r4, #60]
  36bdf6:	2b00      	cmp	r3, #0
  36bdf8:	dd0b      	ble.n	36be12 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x1d6>
  36bdfa:	2600      	movs	r6, #0
  36bdfc:	e000      	b.n	36be00 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x1c4>
  36bdfe:	6be7      	ldr	r7, [r4, #60]
  36be00:	1c28      	adds	r0, r5, #0
  36be02:	f7fd fc2f 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36be06:	00b3      	lsls	r3, r6, #2
  36be08:	51d8      	str	r0, [r3, r7]
  36be0a:	6ba3      	ldr	r3, [r4, #56]
  36be0c:	3601      	adds	r6, #1
  36be0e:	42b3      	cmp	r3, r6
  36be10:	dcf5      	bgt.n	36bdfe <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x1c2>
  36be12:	1c28      	adds	r0, r5, #0
  36be14:	f7fd fc26 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36be18:	4641      	mov	r1, r8
  36be1a:	6420      	str	r0, [r4, #64]
  36be1c:	2302      	movs	r3, #2
  36be1e:	0080      	lsls	r0, r0, #2
  36be20:	4451      	add	r1, sl
  36be22:	22c7      	movs	r2, #199
  36be24:	f715 fb7c 	bl	281520 <_Z11CustomAllocjPKcii>
  36be28:	6c23      	ldr	r3, [r4, #64]
  36be2a:	1c07      	adds	r7, r0, #0
  36be2c:	6460      	str	r0, [r4, #68]
  36be2e:	2b00      	cmp	r3, #0
  36be30:	dd0b      	ble.n	36be4a <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x20e>
  36be32:	2600      	movs	r6, #0
  36be34:	e000      	b.n	36be38 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x1fc>
  36be36:	6c67      	ldr	r7, [r4, #68]
  36be38:	1c28      	adds	r0, r5, #0
  36be3a:	f7fd fc13 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36be3e:	00b3      	lsls	r3, r6, #2
  36be40:	51d8      	str	r0, [r3, r7]
  36be42:	6c23      	ldr	r3, [r4, #64]
  36be44:	3601      	adds	r6, #1
  36be46:	42b3      	cmp	r3, r6
  36be48:	dcf5      	bgt.n	36be36 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x1fa>
  36be4a:	1c28      	adds	r0, r5, #0
  36be4c:	f7fd fc0a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36be50:	4641      	mov	r1, r8
  36be52:	64a0      	str	r0, [r4, #72]
  36be54:	2302      	movs	r3, #2
  36be56:	0080      	lsls	r0, r0, #2
  36be58:	4451      	add	r1, sl
  36be5a:	22cd      	movs	r2, #205
  36be5c:	f715 fb60 	bl	281520 <_Z11CustomAllocjPKcii>
  36be60:	6ca3      	ldr	r3, [r4, #72]
  36be62:	1c07      	adds	r7, r0, #0
  36be64:	64e0      	str	r0, [r4, #76]
  36be66:	2b00      	cmp	r3, #0
  36be68:	dd0b      	ble.n	36be82 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x246>
  36be6a:	2600      	movs	r6, #0
  36be6c:	e000      	b.n	36be70 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x234>
  36be6e:	6ce7      	ldr	r7, [r4, #76]
  36be70:	1c28      	adds	r0, r5, #0
  36be72:	f7fd fbf7 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36be76:	00b3      	lsls	r3, r6, #2
  36be78:	51d8      	str	r0, [r3, r7]
  36be7a:	6ca3      	ldr	r3, [r4, #72]
  36be7c:	3601      	adds	r6, #1
  36be7e:	42b3      	cmp	r3, r6
  36be80:	dcf5      	bgt.n	36be6e <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x232>
  36be82:	1c28      	adds	r0, r5, #0
  36be84:	f7fd fbee 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36be88:	4641      	mov	r1, r8
  36be8a:	6520      	str	r0, [r4, #80]
  36be8c:	2302      	movs	r3, #2
  36be8e:	0080      	lsls	r0, r0, #2
  36be90:	4451      	add	r1, sl
  36be92:	22d3      	movs	r2, #211
  36be94:	f715 fb44 	bl	281520 <_Z11CustomAllocjPKcii>
  36be98:	6d23      	ldr	r3, [r4, #80]
  36be9a:	1c07      	adds	r7, r0, #0
  36be9c:	6560      	str	r0, [r4, #84]
  36be9e:	2b00      	cmp	r3, #0
  36bea0:	dd0b      	ble.n	36beba <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x27e>
  36bea2:	2600      	movs	r6, #0
  36bea4:	e000      	b.n	36bea8 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x26c>
  36bea6:	6d67      	ldr	r7, [r4, #84]
  36bea8:	1c28      	adds	r0, r5, #0
  36beaa:	f7fd fbdb 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36beae:	00b3      	lsls	r3, r6, #2
  36beb0:	51d8      	str	r0, [r3, r7]
  36beb2:	6d23      	ldr	r3, [r4, #80]
  36beb4:	3601      	adds	r6, #1
  36beb6:	42b3      	cmp	r3, r6
  36beb8:	dcf5      	bgt.n	36bea6 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x26a>
  36beba:	1c28      	adds	r0, r5, #0
  36bebc:	f7fd fbd2 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bec0:	4641      	mov	r1, r8
  36bec2:	65a0      	str	r0, [r4, #88]
  36bec4:	2302      	movs	r3, #2
  36bec6:	0080      	lsls	r0, r0, #2
  36bec8:	4451      	add	r1, sl
  36beca:	22d9      	movs	r2, #217
  36becc:	f715 fb28 	bl	281520 <_Z11CustomAllocjPKcii>
  36bed0:	6da3      	ldr	r3, [r4, #88]
  36bed2:	1c07      	adds	r7, r0, #0
  36bed4:	65e0      	str	r0, [r4, #92]
  36bed6:	2b00      	cmp	r3, #0
  36bed8:	dd0b      	ble.n	36bef2 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x2b6>
  36beda:	2600      	movs	r6, #0
  36bedc:	e000      	b.n	36bee0 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x2a4>
  36bede:	6de7      	ldr	r7, [r4, #92]
  36bee0:	1c28      	adds	r0, r5, #0
  36bee2:	f7fd fbbf 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bee6:	00b3      	lsls	r3, r6, #2
  36bee8:	51d8      	str	r0, [r3, r7]
  36beea:	6da3      	ldr	r3, [r4, #88]
  36beec:	3601      	adds	r6, #1
  36beee:	42b3      	cmp	r3, r6
  36bef0:	dcf5      	bgt.n	36bede <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x2a2>
  36bef2:	1c28      	adds	r0, r5, #0
  36bef4:	f7fd fbb6 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bef8:	4641      	mov	r1, r8
  36befa:	6620      	str	r0, [r4, #96]
  36befc:	2302      	movs	r3, #2
  36befe:	0080      	lsls	r0, r0, #2
  36bf00:	4451      	add	r1, sl
  36bf02:	22df      	movs	r2, #223
  36bf04:	f715 fb0c 	bl	281520 <_Z11CustomAllocjPKcii>
  36bf08:	6e23      	ldr	r3, [r4, #96]
  36bf0a:	1c07      	adds	r7, r0, #0
  36bf0c:	6660      	str	r0, [r4, #100]
  36bf0e:	2b00      	cmp	r3, #0
  36bf10:	dd0b      	ble.n	36bf2a <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x2ee>
  36bf12:	2600      	movs	r6, #0
  36bf14:	e000      	b.n	36bf18 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x2dc>
  36bf16:	6e67      	ldr	r7, [r4, #100]
  36bf18:	1c28      	adds	r0, r5, #0
  36bf1a:	f7fd fba3 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bf1e:	00b3      	lsls	r3, r6, #2
  36bf20:	51d8      	str	r0, [r3, r7]
  36bf22:	6e23      	ldr	r3, [r4, #96]
  36bf24:	3601      	adds	r6, #1
  36bf26:	42b3      	cmp	r3, r6
  36bf28:	dcf5      	bgt.n	36bf16 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x2da>
  36bf2a:	1c28      	adds	r0, r5, #0
  36bf2c:	f7fd fb9a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bf30:	4641      	mov	r1, r8
  36bf32:	66a0      	str	r0, [r4, #104]
  36bf34:	2302      	movs	r3, #2
  36bf36:	0080      	lsls	r0, r0, #2
  36bf38:	4451      	add	r1, sl
  36bf3a:	22e5      	movs	r2, #229
  36bf3c:	f715 faf0 	bl	281520 <_Z11CustomAllocjPKcii>
  36bf40:	6ea3      	ldr	r3, [r4, #104]
  36bf42:	1c07      	adds	r7, r0, #0
  36bf44:	66e0      	str	r0, [r4, #108]
  36bf46:	2b00      	cmp	r3, #0
  36bf48:	dd0b      	ble.n	36bf62 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x326>
  36bf4a:	2600      	movs	r6, #0
  36bf4c:	e000      	b.n	36bf50 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x314>
  36bf4e:	6ee7      	ldr	r7, [r4, #108]
  36bf50:	1c28      	adds	r0, r5, #0
  36bf52:	f7fd fb87 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bf56:	00b3      	lsls	r3, r6, #2
  36bf58:	51d8      	str	r0, [r3, r7]
  36bf5a:	6ea3      	ldr	r3, [r4, #104]
  36bf5c:	3601      	adds	r6, #1
  36bf5e:	42b3      	cmp	r3, r6
  36bf60:	dcf5      	bgt.n	36bf4e <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x312>
  36bf62:	1c28      	adds	r0, r5, #0
  36bf64:	f7fd fb7e 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bf68:	4641      	mov	r1, r8
  36bf6a:	6720      	str	r0, [r4, #112]
  36bf6c:	2302      	movs	r3, #2
  36bf6e:	0080      	lsls	r0, r0, #2
  36bf70:	4451      	add	r1, sl
  36bf72:	22eb      	movs	r2, #235
  36bf74:	f715 fad4 	bl	281520 <_Z11CustomAllocjPKcii>
  36bf78:	6f23      	ldr	r3, [r4, #112]
  36bf7a:	1c07      	adds	r7, r0, #0
  36bf7c:	6760      	str	r0, [r4, #116]
  36bf7e:	2b00      	cmp	r3, #0
  36bf80:	dd10      	ble.n	36bfa4 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x368>
  36bf82:	2600      	movs	r6, #0
  36bf84:	e005      	b.n	36bf92 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x356>
  36bf86:	46c0      	nop			(mov r8, r8)
  36bf88:	00307f30 	.word	0x00307f30
  36bf8c:	fff5158c 	.word	0xfff5158c
  36bf90:	6f67      	ldr	r7, [r4, #116]
  36bf92:	1c28      	adds	r0, r5, #0
  36bf94:	f7fd fb66 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bf98:	00b3      	lsls	r3, r6, #2
  36bf9a:	51d8      	str	r0, [r3, r7]
  36bf9c:	6f23      	ldr	r3, [r4, #112]
  36bf9e:	3601      	adds	r6, #1
  36bfa0:	42b3      	cmp	r3, r6
  36bfa2:	dcf5      	bgt.n	36bf90 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x354>
  36bfa4:	1c28      	adds	r0, r5, #0
  36bfa6:	f7fd fb5d 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bfaa:	4641      	mov	r1, r8
  36bfac:	67a0      	str	r0, [r4, #120]
  36bfae:	2302      	movs	r3, #2
  36bfb0:	0080      	lsls	r0, r0, #2
  36bfb2:	4451      	add	r1, sl
  36bfb4:	22f1      	movs	r2, #241
  36bfb6:	f715 fab3 	bl	281520 <_Z11CustomAllocjPKcii>
  36bfba:	6fa3      	ldr	r3, [r4, #120]
  36bfbc:	1c07      	adds	r7, r0, #0
  36bfbe:	67e0      	str	r0, [r4, #124]
  36bfc0:	2b00      	cmp	r3, #0
  36bfc2:	dd0b      	ble.n	36bfdc <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x3a0>
  36bfc4:	2600      	movs	r6, #0
  36bfc6:	e000      	b.n	36bfca <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x38e>
  36bfc8:	6fe7      	ldr	r7, [r4, #124]
  36bfca:	1c28      	adds	r0, r5, #0
  36bfcc:	f7fd fb4a 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bfd0:	00b3      	lsls	r3, r6, #2
  36bfd2:	51d8      	str	r0, [r3, r7]
  36bfd4:	6fa3      	ldr	r3, [r4, #120]
  36bfd6:	3601      	adds	r6, #1
  36bfd8:	42b3      	cmp	r3, r6
  36bfda:	dcf5      	bgt.n	36bfc8 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x38c>
  36bfdc:	1c28      	adds	r0, r5, #0
  36bfde:	f7fd fb41 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36bfe2:	2680      	movs	r6, #128
  36bfe4:	4641      	mov	r1, r8
  36bfe6:	51a0      	str	r0, [r4, r6]
  36bfe8:	2302      	movs	r3, #2
  36bfea:	0080      	lsls	r0, r0, #2
  36bfec:	4451      	add	r1, sl
  36bfee:	22f7      	movs	r2, #247
  36bff0:	f715 fa96 	bl	281520 <_Z11CustomAllocjPKcii>
  36bff4:	2384      	movs	r3, #132
  36bff6:	50e0      	str	r0, [r4, r3]
  36bff8:	59a3      	ldr	r3, [r4, r6]
  36bffa:	1c07      	adds	r7, r0, #0
  36bffc:	2b00      	cmp	r3, #0
  36bffe:	dd11      	ble.n	36c024 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x3e8>
  36c000:	2380      	movs	r3, #128
  36c002:	2284      	movs	r2, #132
  36c004:	2600      	movs	r6, #0
  36c006:	4698      	mov	r8, r3
  36c008:	4692      	mov	sl, r2
  36c00a:	e001      	b.n	36c010 <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x3d4>
  36c00c:	4653      	mov	r3, sl
  36c00e:	58e7      	ldr	r7, [r4, r3]
  36c010:	1c28      	adds	r0, r5, #0
  36c012:	f7fd fb27 	bl	369664 <_ZN10DataStream7ReadIntEv>
  36c016:	00b3      	lsls	r3, r6, #2
  36c018:	51d8      	str	r0, [r3, r7]
  36c01a:	4642      	mov	r2, r8
  36c01c:	58a3      	ldr	r3, [r4, r2]
  36c01e:	3601      	adds	r6, #1
  36c020:	42b3      	cmp	r3, r6
  36c022:	dcf3      	bgt.n	36c00c <_ZN7Structs22CommonCharacterSoundFX4ReadER10DataStream+0x3d0>
  36c024:	bc0c      	pop	{r2, r3}
  36c026:	4690      	mov	r8, r2
  36c028:	469a      	mov	sl, r3
  36c02a:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
