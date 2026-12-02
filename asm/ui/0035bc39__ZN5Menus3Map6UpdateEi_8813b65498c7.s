/* _ZN5Menus3Map6UpdateEi
 * Menus::Map::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45932
 * Address: 0x0035bc39  Size: 0x2b4
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45932
 * Status: analysis listing
 */

0035bc38 <_ZN5Menus3Map6UpdateEi>:
  35bc38:	b5f0      	push	{r4, r5, r6, r7, lr}
  35bc3a:	465f      	mov	r7, fp
  35bc3c:	4656      	mov	r6, sl
  35bc3e:	464d      	mov	r5, r9
  35bc40:	4644      	mov	r4, r8
  35bc42:	b4f0      	push	{r4, r5, r6, r7}
  35bc44:	b087      	sub	sp, #28
  35bc46:	1c04      	adds	r4, r0, #0
  35bc48:	4688      	mov	r8, r1
  35bc4a:	f7ff fdfd 	bl	35b848 <_ZN9MenuState6UpdateEi>
  35bc4e:	6f60      	ldr	r0, [r4, #116]
  35bc50:	f723 ea7e 	blx	27f150 <_stack+0x1ff150>
  35bc54:	1c06      	adds	r6, r0, #0
  35bc56:	1c0f      	adds	r7, r1, #0
  35bc58:	f729 f9be 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35bc5c:	f732 fa1a 	bl	28e094 <_ZNK12StateMachine12getTimeStampEv>
  35bc60:	1c0b      	adds	r3, r1, #0
  35bc62:	1c02      	adds	r2, r0, #0
  35bc64:	1c39      	adds	r1, r7, #0
  35bc66:	1c30      	adds	r0, r6, #0
  35bc68:	f722 eed6 	blx	27ea18 <_stack+0x1fea18>
  35bc6c:	f723 e8ea 	blx	27ee44 <_stack+0x1fee44>
  35bc70:	6760      	str	r0, [r4, #116]
  35bc72:	f7fa f933 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35bc76:	2370      	movs	r3, #112
  35bc78:	4d92      	ldr	r5, [pc, #584]	(35bec4 <_ZN5Menus3Map6UpdateEi+0x28c>)
  35bc7a:	5ce3      	ldrb	r3, [r4, r3]
  35bc7c:	1c06      	adds	r6, r0, #0
  35bc7e:	447d      	add	r5, pc
  35bc80:	2b00      	cmp	r3, #0
  35bc82:	d111      	bne.n	35bca8 <_ZN5Menus3Map6UpdateEi+0x70>
  35bc84:	4f90      	ldr	r7, [pc, #576]	(35bec8 <_ZN5Menus3Map6UpdateEi+0x290>)
  35bc86:	59eb      	ldr	r3, [r5, r7]
  35bc88:	781b      	ldrb	r3, [r3, #0]
  35bc8a:	2b00      	cmp	r3, #0
  35bc8c:	d10d      	bne.n	35bcaa <_ZN5Menus3Map6UpdateEi+0x72>
  35bc8e:	1c30      	adds	r0, r6, #0
  35bc90:	f7f8 fe7a 	bl	354988 <_ZNK11MenuManager15consumedCursorsEv>
  35bc94:	2800      	cmp	r0, #0
  35bc96:	dc00      	bgt.n	35bc9a <_ZN5Menus3Map6UpdateEi+0x62>
  35bc98:	e106      	b.n	35bea8 <_ZN5Menus3Map6UpdateEi+0x270>
  35bc9a:	b007      	add	sp, #28
  35bc9c:	bc3c      	pop	{r2, r3, r4, r5}
  35bc9e:	4690      	mov	r8, r2
  35bca0:	4699      	mov	r9, r3
  35bca2:	46a2      	mov	sl, r4
  35bca4:	46ab      	mov	fp, r5
  35bca6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35bca8:	4f87      	ldr	r7, [pc, #540]	(35bec8 <_ZN5Menus3Map6UpdateEi+0x290>)
  35bcaa:	4988      	ldr	r1, [pc, #544]	(35becc <_ZN5Menus3Map6UpdateEi+0x294>)
  35bcac:	2200      	movs	r2, #0
  35bcae:	2370      	movs	r3, #112
  35bcb0:	54e2      	strb	r2, [r4, r3]
  35bcb2:	1869      	adds	r1, r5, r1
  35bcb4:	1c30      	adds	r0, r6, #0
  35bcb6:	f7f9 fb35 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  35bcba:	f7fc ff45 	bl	358b48 <_ZNK5Menus7Confirm9ConfirmedEv>
  35bcbe:	2800      	cmp	r0, #0
  35bcc0:	d100      	bne.n	35bcc4 <_ZN5Menus3Map6UpdateEi+0x8c>
  35bcc2:	e0de      	b.n	35be82 <_ZN5Menus3Map6UpdateEi+0x24a>
  35bcc4:	59eb      	ldr	r3, [r5, r7]
  35bcc6:	2400      	movs	r4, #0
  35bcc8:	701c      	strb	r4, [r3, #0]
  35bcca:	f729 f967 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35bcce:	2160      	movs	r1, #96
  35bcd0:	2200      	movs	r2, #0
  35bcd2:	2300      	movs	r3, #0
  35bcd4:	9400      	str	r4, [sp, #0]
  35bcd6:	f012 fe29 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35bcda:	f772 f83d 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35bcde:	6840      	ldr	r0, [r0, #4]
  35bce0:	f789 f836 	bl	2e4d50 <_ZNK7Mission8getStateEv>
  35bce4:	2804      	cmp	r0, #4
  35bce6:	d100      	bne.n	35bcea <_ZN5Menus3Map6UpdateEi+0xb2>
  35bce8:	e0e6      	b.n	35beb8 <_ZN5Menus3Map6UpdateEi+0x280>
  35bcea:	ac04      	add	r4, sp, #16
  35bcec:	1c20      	adds	r0, r4, #0
  35bcee:	f770 f8ab 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  35bcf2:	f76f fa83 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  35bcf6:	1c01      	adds	r1, r0, #0
  35bcf8:	1c20      	adds	r0, r4, #0
  35bcfa:	f76f fd13 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  35bcfe:	1c20      	adds	r0, r4, #0
  35bd00:	f770 f878 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  35bd04:	2001      	movs	r0, #1
  35bd06:	f788 fc71 	bl	2e45ec <_ZN18SideMissionManager4stopEb>
  35bd0a:	4b71      	ldr	r3, [pc, #452]	(35bed0 <_ZN5Menus3Map6UpdateEi+0x298>)
  35bd0c:	2100      	movs	r1, #0
  35bd0e:	2400      	movs	r4, #0
  35bd10:	58eb      	ldr	r3, [r5, r3]
  35bd12:	681b      	ldr	r3, [r3, #0]
  35bd14:	469b      	mov	fp, r3
  35bd16:	465a      	mov	r2, fp
  35bd18:	23c4      	movs	r3, #196
  35bd1a:	58d0      	ldr	r0, [r2, r3]
  35bd1c:	f75f fb7a 	bl	2bb414 <_ZN7Message12clearMessageEb>
  35bd20:	23cc      	movs	r3, #204
  35bd22:	465a      	mov	r2, fp
  35bd24:	58d0      	ldr	r0, [r2, r3]
  35bd26:	2100      	movs	r1, #0
  35bd28:	f75f fb74 	bl	2bb414 <_ZN7Message12clearMessageEb>
  35bd2c:	f7fa f8d6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35bd30:	f7f8 fec0 	bl	354ab4 <_ZN11MenuManager22resetHasTutorialActiveEv>
  35bd34:	f7fa f8d2 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35bd38:	2201      	movs	r2, #1
  35bd3a:	210b      	movs	r1, #11
  35bd3c:	4252      	negs	r2, r2
  35bd3e:	2300      	movs	r3, #0
  35bd40:	f7f9 fa98 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  35bd44:	f772 f808 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35bd48:	6840      	ldr	r0, [r0, #4]
  35bd4a:	f789 f8a9 	bl	2e4ea0 <_ZN7Mission4idleEv>
  35bd4e:	4b61      	ldr	r3, [pc, #388]	(35bed4 <_ZN5Menus3Map6UpdateEi+0x29c>)
  35bd50:	2100      	movs	r1, #0
  35bd52:	2200      	movs	r2, #0
  35bd54:	4699      	mov	r9, r3
  35bd56:	58eb      	ldr	r3, [r5, r3]
  35bd58:	6818      	ldr	r0, [r3, #0]
  35bd5a:	f7cc fe31 	bl	3289c0 <_ZN6Player13switchContextENS_8eContextEb>
  35bd5e:	2201      	movs	r2, #1
  35bd60:	1c21      	adds	r1, r4, #0
  35bd62:	1c30      	adds	r0, r6, #0
  35bd64:	4252      	negs	r2, r2
  35bd66:	2300      	movs	r3, #0
  35bd68:	3401      	adds	r4, #1
  35bd6a:	f7f9 fa83 	bl	355274 <_ZN11MenuManager7setTextENS_5eTextEiPi>
  35bd6e:	2c17      	cmp	r4, #23
  35bd70:	d1f5      	bne.n	35bd5e <_ZN5Menus3Map6UpdateEi+0x126>
  35bd72:	1c30      	adds	r0, r6, #0
  35bd74:	2100      	movs	r1, #0
  35bd76:	f7f8 fe33 	bl	3549e0 <_ZN11MenuManager11enableAnimsEb>
  35bd7a:	2100      	movs	r1, #0
  35bd7c:	1c30      	adds	r0, r6, #0
  35bd7e:	f7f9 fbbf 	bl	355500 <_ZN11MenuManager6popAllEb>
  35bd82:	f729 f929 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35bd86:	f732 fa75 	bl	28e274 <_ZN12StateMachine8popStateEv>
  35bd8a:	f729 f907 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35bd8e:	f012 fd07 	bl	36e7a0 <_ZN12SoundManager11endCutsceneEv>
  35bd92:	f729 f903 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35bd96:	210d      	movs	r1, #13
  35bd98:	2201      	movs	r2, #1
  35bd9a:	f012 fddb 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  35bd9e:	aa02      	add	r2, sp, #8
  35bda0:	1c10      	adds	r0, r2, #0
  35bda2:	4690      	mov	r8, r2
  35bda4:	f770 f850 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  35bda8:	f76f fa28 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  35bdac:	1c01      	adds	r1, r0, #0
  35bdae:	4640      	mov	r0, r8
  35bdb0:	f76f fcb8 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  35bdb4:	4b48      	ldr	r3, [pc, #288]	(35bed8 <_ZN5Menus3Map6UpdateEi+0x2a0>)
  35bdb6:	58eb      	ldr	r3, [r5, r3]
  35bdb8:	681a      	ldr	r2, [r3, #0]
  35bdba:	6859      	ldr	r1, [r3, #4]
  35bdbc:	428a      	cmp	r2, r1
  35bdbe:	d000      	beq.n	35bdc2 <_ZN5Menus3Map6UpdateEi+0x18a>
  35bdc0:	605a      	str	r2, [r3, #4]
  35bdc2:	4b46      	ldr	r3, [pc, #280]	(35bedc <_ZN5Menus3Map6UpdateEi+0x2a4>)
  35bdc4:	58eb      	ldr	r3, [r5, r3]
  35bdc6:	681a      	ldr	r2, [r3, #0]
  35bdc8:	6859      	ldr	r1, [r3, #4]
  35bdca:	428a      	cmp	r2, r1
  35bdcc:	d000      	beq.n	35bdd0 <_ZN5Menus3Map6UpdateEi+0x198>
  35bdce:	605a      	str	r2, [r3, #4]
  35bdd0:	f729 f902 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35bdd4:	f735 ff32 	bl	291c3c <_ZN12StateMachine9pushStateI10GSMainMenuEEPT_v>
  35bdd8:	464b      	mov	r3, r9
  35bdda:	58ec      	ldr	r4, [r5, r3]
  35bddc:	6820      	ldr	r0, [r4, #0]
  35bdde:	6803      	ldr	r3, [r0, #0]
  35bde0:	6c5b      	ldr	r3, [r3, #68]
  35bde2:	4798      	blx	r3
  35bde4:	2800      	cmp	r0, #0
  35bde6:	d004      	beq.n	35bdf2 <_ZN5Menus3Map6UpdateEi+0x1ba>
  35bde8:	6820      	ldr	r0, [r4, #0]
  35bdea:	2101      	movs	r1, #1
  35bdec:	6803      	ldr	r3, [r0, #0]
  35bdee:	6e1b      	ldr	r3, [r3, #96]
  35bdf0:	4798      	blx	r3
  35bdf2:	4b3b      	ldr	r3, [pc, #236]	(35bee0 <_ZN5Menus3Map6UpdateEi+0x2a8>)
  35bdf4:	2102      	movs	r1, #2
  35bdf6:	58eb      	ldr	r3, [r5, r3]
  35bdf8:	6818      	ldr	r0, [r3, #0]
  35bdfa:	f741 fe31 	bl	29da60 <_ZN17GameObjectManager8GetFirstEi>
  35bdfe:	1e04      	subs	r4, r0, #0
  35be00:	d014      	beq.n	35be2c <_ZN5Menus3Map6UpdateEi+0x1f4>
  35be02:	4b38      	ldr	r3, [pc, #224]	(35bee4 <_ZN5Menus3Map6UpdateEi+0x2ac>)
  35be04:	22b4      	movs	r2, #180
  35be06:	2724      	movs	r7, #36
  35be08:	58ee      	ldr	r6, [r5, r3]
  35be0a:	4692      	mov	sl, r2
  35be0c:	e002      	b.n	35be14 <_ZN5Menus3Map6UpdateEi+0x1dc>
  35be0e:	68e4      	ldr	r4, [r4, #12]
  35be10:	2c00      	cmp	r4, #0
  35be12:	d00b      	beq.n	35be2c <_ZN5Menus3Map6UpdateEi+0x1f4>
  35be14:	5de3      	ldrb	r3, [r4, r7]
  35be16:	56f3      	ldrsb	r3, [r6, r3]
  35be18:	2b0b      	cmp	r3, #11
  35be1a:	d1f8      	bne.n	35be0e <_ZN5Menus3Map6UpdateEi+0x1d6>
  35be1c:	6823      	ldr	r3, [r4, #0]
  35be1e:	4652      	mov	r2, sl
  35be20:	1c20      	adds	r0, r4, #0
  35be22:	589b      	ldr	r3, [r3, r2]
  35be24:	4798      	blx	r3
  35be26:	68e4      	ldr	r4, [r4, #12]
  35be28:	2c00      	cmp	r4, #0
  35be2a:	d1f3      	bne.n	35be14 <_ZN5Menus3Map6UpdateEi+0x1dc>
  35be2c:	464b      	mov	r3, r9
  35be2e:	58ec      	ldr	r4, [r5, r3]
  35be30:	2101      	movs	r1, #1
  35be32:	6820      	ldr	r0, [r4, #0]
  35be34:	6803      	ldr	r3, [r0, #0]
  35be36:	6f5b      	ldr	r3, [r3, #116]
  35be38:	4798      	blx	r3
  35be3a:	6823      	ldr	r3, [r4, #0]
  35be3c:	685a      	ldr	r2, [r3, #4]
  35be3e:	1d18      	adds	r0, r3, #4
  35be40:	23b0      	movs	r3, #176
  35be42:	58d3      	ldr	r3, [r2, r3]
  35be44:	4798      	blx	r3
  35be46:	239c      	movs	r3, #156
  35be48:	465a      	mov	r2, fp
  35be4a:	58d0      	ldr	r0, [r2, r3]
  35be4c:	2800      	cmp	r0, #0
  35be4e:	d001      	beq.n	35be54 <_ZN5Menus3Map6UpdateEi+0x21c>
  35be50:	f75f fef8 	bl	2bbc44 <_ZN7MiniMap27deregisterAllForMapTrackingEv>
  35be54:	f726 fad8 	bl	282408 <_ZN11Application11GetInstanceEv>
  35be58:	4b23      	ldr	r3, [pc, #140]	(35bee8 <_ZN5Menus3Map6UpdateEi+0x2b0>)
  35be5a:	58c0      	ldr	r0, [r0, r3]
  35be5c:	f765 f946 	bl	2c10ec <_ZN15CControlManager4exitEv>
  35be60:	f7f5 f804 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  35be64:	2100      	movs	r1, #0
  35be66:	f7f4 fea5 	bl	350bb4 <_ZN13CameraManager14updateUpVectorEf>
  35be6a:	f7ac ff8d 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35be6e:	2150      	movs	r1, #80
  35be70:	2200      	movs	r2, #0
  35be72:	f7aa ff57 	bl	306d24 <_ZNK13ScriptManager9getScriptEiN6Script5eTypeE>
  35be76:	f78b feb3 	bl	2e7be0 <_ZN6Script3runEv>
  35be7a:	4640      	mov	r0, r8
  35be7c:	f76f ffba 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  35be80:	e70b      	b.n	35bc9a <_ZN5Menus3Map6UpdateEi+0x62>
  35be82:	59eb      	ldr	r3, [r5, r7]
  35be84:	781c      	ldrb	r4, [r3, #0]
  35be86:	2c00      	cmp	r4, #0
  35be88:	d000      	beq.n	35be8c <_ZN5Menus3Map6UpdateEi+0x254>
  35be8a:	e71b      	b.n	35bcc4 <_ZN5Menus3Map6UpdateEi+0x8c>
  35be8c:	f729 f886 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  35be90:	215d      	movs	r1, #93
  35be92:	2200      	movs	r2, #0
  35be94:	2300      	movs	r3, #0
  35be96:	9400      	str	r4, [sp, #0]
  35be98:	f012 fd48 	bl	36e92c <_ZN12SoundManager13fireAndForgetEiPKN6glitch4core8vector3dIfEEbi>
  35be9c:	1c30      	adds	r0, r6, #0
  35be9e:	f7f8 fd73 	bl	354988 <_ZNK11MenuManager15consumedCursorsEv>
  35bea2:	2800      	cmp	r0, #0
  35bea4:	dd00      	ble.n	35bea8 <_ZN5Menus3Map6UpdateEi+0x270>
  35bea6:	e6f8      	b.n	35bc9a <_ZN5Menus3Map6UpdateEi+0x62>
  35bea8:	1c30      	adds	r0, r6, #0
  35beaa:	f7fc fd2b 	bl	358904 <_ZN11MenuManager9updateMapEv>
  35beae:	1c30      	adds	r0, r6, #0
  35beb0:	4641      	mov	r1, r8
  35beb2:	f7fc fb55 	bl	358560 <_ZN11MenuManager13updateMarkersEi>
  35beb6:	e6f0      	b.n	35bc9a <_ZN5Menus3Map6UpdateEi+0x62>
  35beb8:	f771 ff4e 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35bebc:	f772 f870 	bl	2cdfa0 <_ZN12StoryManager12missionAbortEv>
  35bec0:	e720      	b.n	35bd04 <_ZN5Menus3Map6UpdateEi+0xcc>
  35bec2:	46c0      	nop			(mov r8, r8)
  35bec4:	00317f06 	.word	0x00317f06
  35bec8:	00002210 	.word	0x00002210
  35becc:	fff453bc 	.word	0xfff453bc
  35bed0:	000034a4 	.word	0x000034a4
  35bed4:	00002844 	.word	0x00002844
  35bed8:	00002288 	.word	0x00002288
  35bedc:	00001800 	.word	0x00001800
  35bee0:	000021ac 	.word	0x000021ac
  35bee4:	000005a4 	.word	0x000005a4
  35bee8:	000179e4 	.word	0x000179e4
