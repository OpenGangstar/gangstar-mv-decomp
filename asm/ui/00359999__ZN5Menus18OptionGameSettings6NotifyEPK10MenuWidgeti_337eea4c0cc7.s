/* _ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti
 * Menus::OptionGameSettings::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71450
 * Address: 0x00359999  Size: 0x2d4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71450
 * Status: analysis listing
 */

00359998 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti>:
  359998:	b5f0      	push	{r4, r5, r6, r7, lr}
  35999a:	465f      	mov	r7, fp
  35999c:	4656      	mov	r6, sl
  35999e:	464d      	mov	r5, r9
  3599a0:	4644      	mov	r4, r8
  3599a2:	b4f0      	push	{r4, r5, r6, r7}
  3599a4:	b085      	sub	sp, #20
  3599a6:	1c07      	adds	r7, r0, #0
  3599a8:	1c0d      	adds	r5, r1, #0
  3599aa:	1c16      	adds	r6, r2, #0
  3599ac:	f7ff ffa0 	bl	3598f0 <_ZN5Menus7Options6NotifyEPK10MenuWidgeti>
  3599b0:	4ca5      	ldr	r4, [pc, #660]	(359c48 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2b0>)
  3599b2:	2301      	movs	r3, #1
  3599b4:	447c      	add	r4, pc
  3599b6:	2800      	cmp	r0, #0
  3599b8:	d007      	beq.n	3599ca <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x32>
  3599ba:	b005      	add	sp, #20
  3599bc:	1c18      	adds	r0, r3, #0
  3599be:	bc3c      	pop	{r2, r3, r4, r5}
  3599c0:	4690      	mov	r8, r2
  3599c2:	4699      	mov	r9, r3
  3599c4:	46a2      	mov	sl, r4
  3599c6:	46ab      	mov	fp, r5
  3599c8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3599ca:	f7fc fa87 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3599ce:	23f6      	movs	r3, #246
  3599d0:	005b      	lsls	r3, r3, #1
  3599d2:	58c3      	ldr	r3, [r0, r3]
  3599d4:	2b12      	cmp	r3, #18
  3599d6:	dc15      	bgt.n	359a04 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x6c>
  3599d8:	2100      	movs	r1, #0
  3599da:	4688      	mov	r8, r1
  3599dc:	468a      	mov	sl, r1
  3599de:	4640      	mov	r0, r8
  3599e0:	f004 fbac 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  3599e4:	4a99      	ldr	r2, [pc, #612]	(359c4c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2b4>)
  3599e6:	58a3      	ldr	r3, [r4, r2]
  3599e8:	4693      	mov	fp, r2
  3599ea:	4699      	mov	r9, r3
  3599ec:	0083      	lsls	r3, r0, #2
  3599ee:	1818      	adds	r0, r3, r0
  3599f0:	0080      	lsls	r0, r0, #2
  3599f2:	4649      	mov	r1, r9
  3599f4:	5840      	ldr	r0, [r0, r1]
  3599f6:	9001      	str	r0, [sp, #4]
  3599f8:	4545      	cmp	r5, r8
  3599fa:	d026      	beq.n	359a4a <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0xb2>
  3599fc:	4555      	cmp	r5, sl
  3599fe:	d00d      	beq.n	359a1c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x84>
  359a00:	2300      	movs	r3, #0
  359a02:	e7da      	b.n	3599ba <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x22>
  359a04:	22f4      	movs	r2, #244
  359a06:	0052      	lsls	r2, r2, #1
  359a08:	5882      	ldr	r2, [r0, r2]
  359a0a:	6c91      	ldr	r1, [r2, #72]
  359a0c:	4688      	mov	r8, r1
  359a0e:	2100      	movs	r1, #0
  359a10:	468a      	mov	sl, r1
  359a12:	2b1c      	cmp	r3, #28
  359a14:	dde3      	ble.n	3599de <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x46>
  359a16:	6f12      	ldr	r2, [r2, #112]
  359a18:	4692      	mov	sl, r2
  359a1a:	e7e0      	b.n	3599de <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x46>
  359a1c:	2e02      	cmp	r6, #2
  359a1e:	d100      	bne.n	359a22 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x8a>
  359a20:	e0a6      	b.n	359b70 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x1d8>
  359a22:	2e03      	cmp	r6, #3
  359a24:	d05b      	beq.n	359ade <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x146>
  359a26:	2e01      	cmp	r6, #1
  359a28:	d100      	bne.n	359a2c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x94>
  359a2a:	e0aa      	b.n	359b82 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x1ea>
  359a2c:	ac02      	add	r4, sp, #8
  359a2e:	1c20      	adds	r0, r4, #0
  359a30:	f771 fb9e 	bl	2cb170 <_ZN11PreferencesC1Ev>
  359a34:	f771 f81a 	bl	2caa6c <_ZN11Preferences18GetDefaultFilenameEv>
  359a38:	1c01      	adds	r1, r0, #0
  359a3a:	1c20      	adds	r0, r4, #0
  359a3c:	f771 fa5c 	bl	2caef8 <_ZN11Preferences13SampleAndSaveEPKc>
  359a40:	1c20      	adds	r0, r4, #0
  359a42:	f771 fb6b 	bl	2cb11c <_ZN11PreferencesD1Ev>
  359a46:	2300      	movs	r3, #0
  359a48:	e7b7      	b.n	3599ba <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x22>
  359a4a:	3e01      	subs	r6, #1
  359a4c:	2e01      	cmp	r6, #1
  359a4e:	d8d7      	bhi.n	359a00 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x68>
  359a50:	4640      	mov	r0, r8
  359a52:	f004 fb73 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359a56:	0083      	lsls	r3, r0, #2
  359a58:	181b      	adds	r3, r3, r0
  359a5a:	009b      	lsls	r3, r3, #2
  359a5c:	444b      	add	r3, r9
  359a5e:	68d9      	ldr	r1, [r3, #12]
  359a60:	4650      	mov	r0, sl
  359a62:	f004 fcd5 	bl	35e410 <_ZN7Widgets11GameSetting8SetTitleEPKc>
  359a66:	4640      	mov	r0, r8
  359a68:	f004 fb68 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359a6c:	0083      	lsls	r3, r0, #2
  359a6e:	181b      	adds	r3, r3, r0
  359a70:	009b      	lsls	r3, r3, #2
  359a72:	444b      	add	r3, r9
  359a74:	6899      	ldr	r1, [r3, #8]
  359a76:	4650      	mov	r0, sl
  359a78:	f004 fb84 	bl	35e184 <_ZN7Widgets11GameSetting10SetTitleIdEi>
  359a7c:	4640      	mov	r0, r8
  359a7e:	f004 fb5d 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359a82:	0083      	lsls	r3, r0, #2
  359a84:	181b      	adds	r3, r3, r0
  359a86:	009b      	lsls	r3, r3, #2
  359a88:	444b      	add	r3, r9
  359a8a:	685d      	ldr	r5, [r3, #4]
  359a8c:	2d00      	cmp	r5, #0
  359a8e:	d000      	beq.n	359a92 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0xfa>
  359a90:	e07f      	b.n	359b92 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x1fa>
  359a92:	4650      	mov	r0, sl
  359a94:	f005 f98c 	bl	35edb0 <_ZN7Widgets11GameSetting13ShowSelectionEv>
  359a98:	4650      	mov	r0, sl
  359a9a:	f005 f92d 	bl	35ecf8 <_ZN7Widgets11GameSetting12HideButtonOkEv>
  359a9e:	9a01      	ldr	r2, [sp, #4]
  359aa0:	2a00      	cmp	r2, #0
  359aa2:	d105      	bne.n	359ab0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x118>
  359aa4:	f774 f958 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  359aa8:	6802      	ldr	r2, [r0, #0]
  359aaa:	2301      	movs	r3, #1
  359aac:	4013      	ands	r3, r2
  359aae:	673b      	str	r3, [r7, #112]
  359ab0:	9b01      	ldr	r3, [sp, #4]
  359ab2:	4650      	mov	r0, sl
  359ab4:	331c      	adds	r3, #28
  359ab6:	009b      	lsls	r3, r3, #2
  359ab8:	59d9      	ldr	r1, [r3, r7]
  359aba:	1e4b      	subs	r3, r1, #1
  359abc:	4199      	sbcs	r1, r3
  359abe:	4b64      	ldr	r3, [pc, #400]	(359c50 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2b8>)
  359ac0:	1a59      	subs	r1, r3, r1
  359ac2:	f004 fb61 	bl	35e188 <_ZN7Widgets11GameSetting10SetValueIdEi>
  359ac6:	4642      	mov	r2, r8
  359ac8:	6813      	ldr	r3, [r2, #0]
  359aca:	4640      	mov	r0, r8
  359acc:	699b      	ldr	r3, [r3, #24]
  359ace:	4798      	blx	r3
  359ad0:	4651      	mov	r1, sl
  359ad2:	680b      	ldr	r3, [r1, #0]
  359ad4:	4650      	mov	r0, sl
  359ad6:	699b      	ldr	r3, [r3, #24]
  359ad8:	4798      	blx	r3
  359ada:	2301      	movs	r3, #1
  359adc:	e76d      	b.n	3599ba <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x22>
  359ade:	4b5d      	ldr	r3, [pc, #372]	(359c54 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2bc>)
  359ae0:	58e3      	ldr	r3, [r4, r3]
  359ae2:	781b      	ldrb	r3, [r3, #0]
  359ae4:	2b00      	cmp	r3, #0
  359ae6:	d1a1      	bne.n	359a2c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x94>
  359ae8:	2501      	movs	r5, #1
  359aea:	4640      	mov	r0, r8
  359aec:	f004 fb26 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359af0:	465b      	mov	r3, fp
  359af2:	58e3      	ldr	r3, [r4, r3]
  359af4:	4699      	mov	r9, r3
  359af6:	0083      	lsls	r3, r0, #2
  359af8:	181b      	adds	r3, r3, r0
  359afa:	009b      	lsls	r3, r3, #2
  359afc:	444b      	add	r3, r9
  359afe:	691b      	ldr	r3, [r3, #16]
  359b00:	2b00      	cmp	r3, #0
  359b02:	dd11      	ble.n	359b28 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x190>
  359b04:	9e01      	ldr	r6, [sp, #4]
  359b06:	4640      	mov	r0, r8
  359b08:	361c      	adds	r6, #28
  359b0a:	00b6      	lsls	r6, r6, #2
  359b0c:	59f3      	ldr	r3, [r6, r7]
  359b0e:	18ed      	adds	r5, r5, r3
  359b10:	51f5      	str	r5, [r6, r7]
  359b12:	f004 fb13 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359b16:	0083      	lsls	r3, r0, #2
  359b18:	181b      	adds	r3, r3, r0
  359b1a:	009b      	lsls	r3, r3, #2
  359b1c:	444b      	add	r3, r9
  359b1e:	691b      	ldr	r3, [r3, #16]
  359b20:	429d      	cmp	r5, r3
  359b22:	db6b      	blt.n	359bfc <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x264>
  359b24:	2300      	movs	r3, #0
  359b26:	51f3      	str	r3, [r6, r7]
  359b28:	4640      	mov	r0, r8
  359b2a:	f004 fb07 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359b2e:	4659      	mov	r1, fp
  359b30:	5863      	ldr	r3, [r4, r1]
  359b32:	0082      	lsls	r2, r0, #2
  359b34:	1810      	adds	r0, r2, r0
  359b36:	0080      	lsls	r0, r0, #2
  359b38:	181b      	adds	r3, r3, r0
  359b3a:	685b      	ldr	r3, [r3, #4]
  359b3c:	2b00      	cmp	r3, #0
  359b3e:	d149      	bne.n	359bd4 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x23c>
  359b40:	9b01      	ldr	r3, [sp, #4]
  359b42:	4943      	ldr	r1, [pc, #268]	(359c50 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2b8>)
  359b44:	4650      	mov	r0, sl
  359b46:	331c      	adds	r3, #28
  359b48:	009b      	lsls	r3, r3, #2
  359b4a:	59db      	ldr	r3, [r3, r7]
  359b4c:	1e5a      	subs	r2, r3, #1
  359b4e:	4193      	sbcs	r3, r2
  359b50:	1ac9      	subs	r1, r1, r3
  359b52:	f004 fb19 	bl	35e188 <_ZN7Widgets11GameSetting10SetValueIdEi>
  359b56:	9a01      	ldr	r2, [sp, #4]
  359b58:	2a00      	cmp	r2, #0
  359b5a:	d1b9      	bne.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359b5c:	f774 f8fc 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  359b60:	6f3b      	ldr	r3, [r7, #112]
  359b62:	2b00      	cmp	r3, #0
  359b64:	d060      	beq.n	359c28 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x290>
  359b66:	6802      	ldr	r2, [r0, #0]
  359b68:	2301      	movs	r3, #1
  359b6a:	4313      	orrs	r3, r2
  359b6c:	6003      	str	r3, [r0, #0]
  359b6e:	e7af      	b.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359b70:	4b38      	ldr	r3, [pc, #224]	(359c54 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2bc>)
  359b72:	58e3      	ldr	r3, [r4, r3]
  359b74:	781b      	ldrb	r3, [r3, #0]
  359b76:	2b00      	cmp	r3, #0
  359b78:	d000      	beq.n	359b7c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x1e4>
  359b7a:	e757      	b.n	359a2c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x94>
  359b7c:	2501      	movs	r5, #1
  359b7e:	426d      	negs	r5, r5
  359b80:	e7b3      	b.n	359aea <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x152>
  359b82:	9a01      	ldr	r2, [sp, #4]
  359b84:	2a01      	cmp	r2, #1
  359b86:	d000      	beq.n	359b8a <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x1f2>
  359b88:	e750      	b.n	359a2c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x94>
  359b8a:	6f78      	ldr	r0, [r7, #116]
  359b8c:	f7ff fb4e 	bl	35922c <_ZN5Menus18OptionGameSettings14SetOrientationEi>
  359b90:	e74c      	b.n	359a2c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x94>
  359b92:	2d02      	cmp	r5, #2
  359b94:	d197      	bne.n	359ac6 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x12e>
  359b96:	9b01      	ldr	r3, [sp, #4]
  359b98:	2200      	movs	r2, #0
  359b9a:	4650      	mov	r0, sl
  359b9c:	331c      	adds	r3, #28
  359b9e:	009b      	lsls	r3, r3, #2
  359ba0:	51da      	str	r2, [r3, r7]
  359ba2:	f005 f905 	bl	35edb0 <_ZN7Widgets11GameSetting13ShowSelectionEv>
  359ba6:	4650      	mov	r0, sl
  359ba8:	f005 f8b4 	bl	35ed14 <_ZN7Widgets11GameSetting12ShowButtonOkEv>
  359bac:	9b01      	ldr	r3, [sp, #4]
  359bae:	2b01      	cmp	r3, #1
  359bb0:	d189      	bne.n	359ac6 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x12e>
  359bb2:	4b29      	ldr	r3, [pc, #164]	(359c58 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2c0>)
  359bb4:	58e3      	ldr	r3, [r4, r3]
  359bb6:	781b      	ldrb	r3, [r3, #0]
  359bb8:	2b00      	cmp	r3, #0
  359bba:	d12c      	bne.n	359c16 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x27e>
  359bbc:	4a27      	ldr	r2, [pc, #156]	(359c5c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2c4>)
  359bbe:	58a2      	ldr	r2, [r4, r2]
  359bc0:	6812      	ldr	r2, [r2, #0]
  359bc2:	2a03      	cmp	r2, #3
  359bc4:	d02d      	beq.n	359c22 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x28a>
  359bc6:	9901      	ldr	r1, [sp, #4]
  359bc8:	6779      	str	r1, [r7, #116]
  359bca:	4925      	ldr	r1, [pc, #148]	(359c60 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2c8>)
  359bcc:	4650      	mov	r0, sl
  359bce:	f004 fadb 	bl	35e188 <_ZN7Widgets11GameSetting10SetValueIdEi>
  359bd2:	e778      	b.n	359ac6 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x12e>
  359bd4:	2b02      	cmp	r3, #2
  359bd6:	d000      	beq.n	359bda <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x242>
  359bd8:	e77a      	b.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359bda:	9b01      	ldr	r3, [sp, #4]
  359bdc:	2b01      	cmp	r3, #1
  359bde:	d000      	beq.n	359be2 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x24a>
  359be0:	e776      	b.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359be2:	6f7b      	ldr	r3, [r7, #116]
  359be4:	2b01      	cmp	r3, #1
  359be6:	d029      	beq.n	359c3c <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2a4>
  359be8:	2b02      	cmp	r3, #2
  359bea:	d022      	beq.n	359c32 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x29a>
  359bec:	2b00      	cmp	r3, #0
  359bee:	d000      	beq.n	359bf2 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x25a>
  359bf0:	e76e      	b.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359bf2:	4650      	mov	r0, sl
  359bf4:	491b      	ldr	r1, [pc, #108]	(359c64 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2cc>)
  359bf6:	f004 fac7 	bl	35e188 <_ZN7Widgets11GameSetting10SetValueIdEi>
  359bfa:	e769      	b.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359bfc:	59f3      	ldr	r3, [r6, r7]
  359bfe:	2b00      	cmp	r3, #0
  359c00:	da92      	bge.n	359b28 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x190>
  359c02:	4640      	mov	r0, r8
  359c04:	f004 fa9a 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359c08:	2314      	movs	r3, #20
  359c0a:	4343      	muls	r3, r0
  359c0c:	444b      	add	r3, r9
  359c0e:	691b      	ldr	r3, [r3, #16]
  359c10:	3b01      	subs	r3, #1
  359c12:	51f3      	str	r3, [r6, r7]
  359c14:	e788      	b.n	359b28 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x190>
  359c16:	677d      	str	r5, [r7, #116]
  359c18:	4650      	mov	r0, sl
  359c1a:	4913      	ldr	r1, [pc, #76]	(359c68 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2d0>)
  359c1c:	f004 fab4 	bl	35e188 <_ZN7Widgets11GameSetting10SetValueIdEi>
  359c20:	e751      	b.n	359ac6 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x12e>
  359c22:	677b      	str	r3, [r7, #116]
  359c24:	490f      	ldr	r1, [pc, #60]	(359c64 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2cc>)
  359c26:	e7d1      	b.n	359bcc <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x234>
  359c28:	6803      	ldr	r3, [r0, #0]
  359c2a:	2201      	movs	r2, #1
  359c2c:	4393      	bics	r3, r2
  359c2e:	6003      	str	r3, [r0, #0]
  359c30:	e74e      	b.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359c32:	4650      	mov	r0, sl
  359c34:	490c      	ldr	r1, [pc, #48]	(359c68 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2d0>)
  359c36:	f004 faa7 	bl	35e188 <_ZN7Widgets11GameSetting10SetValueIdEi>
  359c3a:	e749      	b.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359c3c:	4650      	mov	r0, sl
  359c3e:	4908      	ldr	r1, [pc, #32]	(359c60 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x2c8>)
  359c40:	f004 faa2 	bl	35e188 <_ZN7Widgets11GameSetting10SetValueIdEi>
  359c44:	e744      	b.n	359ad0 <_ZN5Menus18OptionGameSettings6NotifyEPK10MenuWidgeti+0x138>
  359c46:	46c0      	nop			(mov r8, r8)
  359c48:	0031a1d0 	.word	0x0031a1d0
  359c4c:	00000ca0 	.word	0x00000ca0
  359c50:	0000102f 	.word	0x0000102f
  359c54:	000020a0 	.word	0x000020a0
  359c58:	000027e0 	.word	0x000027e0
  359c5c:	00000984 	.word	0x00000984
  359c60:	00001038 	.word	0x00001038
  359c64:	00001037 	.word	0x00001037
  359c68:	00001039 	.word	0x00001039
