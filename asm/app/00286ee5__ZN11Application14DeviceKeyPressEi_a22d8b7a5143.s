/* _ZN11Application14DeviceKeyPressEi
 * Application::DeviceKeyPress(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54076
 * Address: 0x00286ee5  Size: 0x39c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54076
 * Status: analysis listing
 */

00286ee4 <_ZN11Application14DeviceKeyPressEi>:
  286ee4:	b570      	push	{r4, r5, r6, lr}
  286ee6:	4cc7      	ldr	r4, [pc, #796]	(287204 <_ZN11Application14DeviceKeyPressEi+0x320>)
  286ee8:	4bc7      	ldr	r3, [pc, #796]	(287208 <_ZN11Application14DeviceKeyPressEi+0x324>)
  286eea:	1c0d      	adds	r5, r1, #0
  286eec:	447c      	add	r4, pc
  286eee:	58e3      	ldr	r3, [r4, r3]
  286ef0:	781b      	ldrb	r3, [r3, #0]
  286ef2:	2b00      	cmp	r3, #0
  286ef4:	d000      	beq.n	286ef8 <_ZN11Application14DeviceKeyPressEi+0x14>
  286ef6:	bd70      	pop	{r4, r5, r6, pc}
  286ef8:	20c8      	movs	r0, #200
  286efa:	f7fa fbe5 	bl	2816c8 <_Znaj>
  286efe:	49c3      	ldr	r1, [pc, #780]	(28720c <_ZN11Application14DeviceKeyPressEi+0x328>)
  286f00:	1c2a      	adds	r2, r5, #0
  286f02:	1c06      	adds	r6, r0, #0
  286f04:	1861      	adds	r1, r4, r1
  286f06:	f7f7 efec 	blx	27eee0 <_stack+0x1feee0>
  286f0a:	48c1      	ldr	r0, [pc, #772]	(287210 <_ZN11Application14DeviceKeyPressEi+0x32c>)
  286f0c:	1c31      	adds	r1, r6, #0
  286f0e:	1820      	adds	r0, r4, r0
  286f10:	f0ec fc86 	bl	373820 <appDebugLog>
  286f14:	1c30      	adds	r0, r6, #0
  286f16:	f7fa fa85 	bl	281424 <_ZdlPv>
  286f1a:	2d52      	cmp	r5, #82
  286f1c:	d051      	beq.n	286fc2 <_ZN11Application14DeviceKeyPressEi+0xde>
  286f1e:	2d04      	cmp	r5, #4
  286f20:	d1e9      	bne.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  286f22:	4bbc      	ldr	r3, [pc, #752]	(287214 <_ZN11Application14DeviceKeyPressEi+0x330>)
  286f24:	58e3      	ldr	r3, [r4, r3]
  286f26:	781b      	ldrb	r3, [r3, #0]
  286f28:	2b00      	cmp	r3, #0
  286f2a:	d005      	beq.n	286f38 <_ZN11Application14DeviceKeyPressEi+0x54>
  286f2c:	4bba      	ldr	r3, [pc, #744]	(287218 <_ZN11Application14DeviceKeyPressEi+0x334>)
  286f2e:	58e3      	ldr	r3, [r4, r3]
  286f30:	781b      	ldrb	r3, [r3, #0]
  286f32:	2b00      	cmp	r3, #0
  286f34:	d000      	beq.n	286f38 <_ZN11Application14DeviceKeyPressEi+0x54>
  286f36:	e0d0      	b.n	2870da <_ZN11Application14DeviceKeyPressEi+0x1f6>
  286f38:	4bb8      	ldr	r3, [pc, #736]	(28721c <_ZN11Application14DeviceKeyPressEi+0x338>)
  286f3a:	58e3      	ldr	r3, [r4, r3]
  286f3c:	781b      	ldrb	r3, [r3, #0]
  286f3e:	2b00      	cmp	r3, #0
  286f40:	d1d9      	bne.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  286f42:	f081 ff21 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  286f46:	f07f ff19 	bl	306d7c <_ZNK13ScriptManager19isSkipButtonVisibleEv>
  286f4a:	2800      	cmp	r0, #0
  286f4c:	d1d3      	bne.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  286f4e:	4bb4      	ldr	r3, [pc, #720]	(287220 <_ZN11Application14DeviceKeyPressEi+0x33c>)
  286f50:	58e3      	ldr	r3, [r4, r3]
  286f52:	681a      	ldr	r2, [r3, #0]
  286f54:	23e9      	movs	r3, #233
  286f56:	5cd3      	ldrb	r3, [r2, r3]
  286f58:	2b00      	cmp	r3, #0
  286f5a:	d060      	beq.n	28701e <_ZN11Application14DeviceKeyPressEi+0x13a>
  286f5c:	f7fe f83c 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286f60:	6903      	ldr	r3, [r0, #16]
  286f62:	2104      	movs	r1, #4
  286f64:	3b04      	subs	r3, #4
  286f66:	6818      	ldr	r0, [r3, #0]
  286f68:	6803      	ldr	r3, [r0, #0]
  286f6a:	6adb      	ldr	r3, [r3, #44]
  286f6c:	4798      	blx	r3
  286f6e:	2800      	cmp	r0, #0
  286f70:	d000      	beq.n	286f74 <_ZN11Application14DeviceKeyPressEi+0x90>
  286f72:	e0bb      	b.n	2870ec <_ZN11Application14DeviceKeyPressEi+0x208>
  286f74:	f7fe f830 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286f78:	6903      	ldr	r3, [r0, #16]
  286f7a:	2104      	movs	r1, #4
  286f7c:	3b04      	subs	r3, #4
  286f7e:	6818      	ldr	r0, [r3, #0]
  286f80:	6803      	ldr	r3, [r0, #0]
  286f82:	6adb      	ldr	r3, [r3, #44]
  286f84:	4798      	blx	r3
  286f86:	2800      	cmp	r0, #0
  286f88:	d000      	beq.n	286f8c <_ZN11Application14DeviceKeyPressEi+0xa8>
  286f8a:	e11e      	b.n	2871ca <_ZN11Application14DeviceKeyPressEi+0x2e6>
  286f8c:	f7fe f824 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286f90:	6903      	ldr	r3, [r0, #16]
  286f92:	2103      	movs	r1, #3
  286f94:	3b04      	subs	r3, #4
  286f96:	6818      	ldr	r0, [r3, #0]
  286f98:	6803      	ldr	r3, [r0, #0]
  286f9a:	6adb      	ldr	r3, [r3, #44]
  286f9c:	4798      	blx	r3
  286f9e:	2800      	cmp	r0, #0
  286fa0:	d000      	beq.n	286fa4 <_ZN11Application14DeviceKeyPressEi+0xc0>
  286fa2:	e122      	b.n	2871ea <_ZN11Application14DeviceKeyPressEi+0x306>
  286fa4:	f7fe f818 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286fa8:	6903      	ldr	r3, [r0, #16]
  286faa:	2102      	movs	r1, #2
  286fac:	3b04      	subs	r3, #4
  286fae:	6818      	ldr	r0, [r3, #0]
  286fb0:	6803      	ldr	r3, [r0, #0]
  286fb2:	6adb      	ldr	r3, [r3, #44]
  286fb4:	4798      	blx	r3
  286fb6:	2800      	cmp	r0, #0
  286fb8:	d100      	bne.n	286fbc <_ZN11Application14DeviceKeyPressEi+0xd8>
  286fba:	e135      	b.n	287228 <_ZN11Application14DeviceKeyPressEi+0x344>
  286fbc:	f0ec f93a 	bl	373234 <nativeSendAppBackground>
  286fc0:	e799      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  286fc2:	f7fe f809 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286fc6:	6903      	ldr	r3, [r0, #16]
  286fc8:	2104      	movs	r1, #4
  286fca:	3b04      	subs	r3, #4
  286fcc:	6818      	ldr	r0, [r3, #0]
  286fce:	6803      	ldr	r3, [r0, #0]
  286fd0:	6adb      	ldr	r3, [r3, #44]
  286fd2:	4798      	blx	r3
  286fd4:	2800      	cmp	r0, #0
  286fd6:	d117      	bne.n	287008 <_ZN11Application14DeviceKeyPressEi+0x124>
  286fd8:	4b91      	ldr	r3, [pc, #580]	(287220 <_ZN11Application14DeviceKeyPressEi+0x33c>)
  286fda:	58e3      	ldr	r3, [r4, r3]
  286fdc:	681a      	ldr	r2, [r3, #0]
  286fde:	23e9      	movs	r3, #233
  286fe0:	5cd3      	ldrb	r3, [r2, r3]
  286fe2:	2b00      	cmp	r3, #0
  286fe4:	d100      	bne.n	286fe8 <_ZN11Application14DeviceKeyPressEi+0x104>
  286fe6:	e096      	b.n	287116 <_ZN11Application14DeviceKeyPressEi+0x232>
  286fe8:	4b8c      	ldr	r3, [pc, #560]	(28721c <_ZN11Application14DeviceKeyPressEi+0x338>)
  286fea:	58e3      	ldr	r3, [r4, r3]
  286fec:	781b      	ldrb	r3, [r3, #0]
  286fee:	2b00      	cmp	r3, #0
  286ff0:	d000      	beq.n	286ff4 <_ZN11Application14DeviceKeyPressEi+0x110>
  286ff2:	e780      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  286ff4:	f081 fec8 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  286ff8:	f07f fec0 	bl	306d7c <_ZNK13ScriptManager19isSkipButtonVisibleEv>
  286ffc:	e77b      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  286ffe:	f0ce ff6d 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  287002:	2100      	movs	r1, #0
  287004:	f0ce f994 	bl	355330 <_ZN11MenuManager3popEb>
  287008:	f0ce ff68 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  28700c:	f0cd fcb4 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  287010:	2800      	cmp	r0, #0
  287012:	dcf4      	bgt.n	286ffe <_ZN11Application14DeviceKeyPressEi+0x11a>
  287014:	f7fd ffc2 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  287018:	f0e8 fbb0 	bl	36f77c <_ZN12SoundManager14pauseAllSoundsEv>
  28701c:	e76b      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  28701e:	f7fd ffdb 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287022:	6903      	ldr	r3, [r0, #16]
  287024:	2101      	movs	r1, #1
  287026:	3b04      	subs	r3, #4
  287028:	6818      	ldr	r0, [r3, #0]
  28702a:	6803      	ldr	r3, [r0, #0]
  28702c:	6adb      	ldr	r3, [r3, #44]
  28702e:	4798      	blx	r3
  287030:	2800      	cmp	r0, #0
  287032:	d193      	bne.n	286f5c <_ZN11Application14DeviceKeyPressEi+0x78>
  287034:	f7fd ffd0 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287038:	6903      	ldr	r3, [r0, #16]
  28703a:	2102      	movs	r1, #2
  28703c:	3b04      	subs	r3, #4
  28703e:	6818      	ldr	r0, [r3, #0]
  287040:	6803      	ldr	r3, [r0, #0]
  287042:	6adb      	ldr	r3, [r3, #44]
  287044:	4798      	blx	r3
  287046:	2800      	cmp	r0, #0
  287048:	d188      	bne.n	286f5c <_ZN11Application14DeviceKeyPressEi+0x78>
  28704a:	f7fd ffc5 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28704e:	6903      	ldr	r3, [r0, #16]
  287050:	2103      	movs	r1, #3
  287052:	3b04      	subs	r3, #4
  287054:	6818      	ldr	r0, [r3, #0]
  287056:	6803      	ldr	r3, [r0, #0]
  287058:	6adb      	ldr	r3, [r3, #44]
  28705a:	4798      	blx	r3
  28705c:	2800      	cmp	r0, #0
  28705e:	d000      	beq.n	287062 <_ZN11Application14DeviceKeyPressEi+0x17e>
  287060:	e77c      	b.n	286f5c <_ZN11Application14DeviceKeyPressEi+0x78>
  287062:	f7fd ffb9 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287066:	6903      	ldr	r3, [r0, #16]
  287068:	2105      	movs	r1, #5
  28706a:	3b04      	subs	r3, #4
  28706c:	6818      	ldr	r0, [r3, #0]
  28706e:	6803      	ldr	r3, [r0, #0]
  287070:	6adb      	ldr	r3, [r3, #44]
  287072:	4798      	blx	r3
  287074:	2800      	cmp	r0, #0
  287076:	d000      	beq.n	28707a <_ZN11Application14DeviceKeyPressEi+0x196>
  287078:	e770      	b.n	286f5c <_ZN11Application14DeviceKeyPressEi+0x78>
  28707a:	f7fd ffad 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28707e:	6903      	ldr	r3, [r0, #16]
  287080:	2104      	movs	r1, #4
  287082:	3b04      	subs	r3, #4
  287084:	6818      	ldr	r0, [r3, #0]
  287086:	6803      	ldr	r3, [r0, #0]
  287088:	6adb      	ldr	r3, [r3, #44]
  28708a:	4798      	blx	r3
  28708c:	2800      	cmp	r0, #0
  28708e:	d000      	beq.n	287092 <_ZN11Application14DeviceKeyPressEi+0x1ae>
  287090:	e764      	b.n	286f5c <_ZN11Application14DeviceKeyPressEi+0x78>
  287092:	f7fd ffa1 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287096:	6903      	ldr	r3, [r0, #16]
  287098:	2100      	movs	r1, #0
  28709a:	3b04      	subs	r3, #4
  28709c:	6818      	ldr	r0, [r3, #0]
  28709e:	6803      	ldr	r3, [r0, #0]
  2870a0:	6adb      	ldr	r3, [r3, #44]
  2870a2:	4798      	blx	r3
  2870a4:	2800      	cmp	r0, #0
  2870a6:	d000      	beq.n	2870aa <_ZN11Application14DeviceKeyPressEi+0x1c6>
  2870a8:	e758      	b.n	286f5c <_ZN11Application14DeviceKeyPressEi+0x78>
  2870aa:	f7fd ff77 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2870ae:	2100      	movs	r1, #0
  2870b0:	f0e8 fd2c 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  2870b4:	e004      	b.n	2870c0 <_ZN11Application14DeviceKeyPressEi+0x1dc>
  2870b6:	f0ce ff11 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2870ba:	2100      	movs	r1, #0
  2870bc:	f0ce f938 	bl	355330 <_ZN11MenuManager3popEb>
  2870c0:	f0ce ff0c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2870c4:	f0cd fc58 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2870c8:	2800      	cmp	r0, #0
  2870ca:	dcf4      	bgt.n	2870b6 <_ZN11Application14DeviceKeyPressEi+0x1d2>
  2870cc:	f7fb f99c 	bl	282408 <_ZN11Application11GetInstanceEv>
  2870d0:	4b54      	ldr	r3, [pc, #336]	(287224 <_ZN11Application14DeviceKeyPressEi+0x340>)
  2870d2:	58c0      	ldr	r0, [r0, r3]
  2870d4:	f7ff fd3c 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  2870d8:	e70d      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  2870da:	f013 f997 	bl	29a40c <_Z7IGP_Endv>
  2870de:	f7fd ff5d 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2870e2:	210d      	movs	r1, #13
  2870e4:	2201      	movs	r2, #1
  2870e6:	f0e7 fc35 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  2870ea:	e704      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  2870ec:	f0ce fef6 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2870f0:	f0cd fc42 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2870f4:	2801      	cmp	r0, #1
  2870f6:	dc00      	bgt.n	2870fa <_ZN11Application14DeviceKeyPressEi+0x216>
  2870f8:	e73c      	b.n	286f74 <_ZN11Application14DeviceKeyPressEi+0x90>
  2870fa:	f0ce feef 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2870fe:	f0cd fc37 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  287102:	f129 fd25 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  287106:	f0d1 fd05 	bl	358b14 <_ZN5Menus3Map19DisableConfirmationEv>
  28710a:	f0ce fee7 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  28710e:	2100      	movs	r1, #0
  287110:	f0ce f90e 	bl	355330 <_ZN11MenuManager3popEb>
  287114:	e6ef      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  287116:	f7fd ff5f 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28711a:	6903      	ldr	r3, [r0, #16]
  28711c:	2101      	movs	r1, #1
  28711e:	3b04      	subs	r3, #4
  287120:	6818      	ldr	r0, [r3, #0]
  287122:	6803      	ldr	r3, [r0, #0]
  287124:	6adb      	ldr	r3, [r3, #44]
  287126:	4798      	blx	r3
  287128:	2800      	cmp	r0, #0
  28712a:	d000      	beq.n	28712e <_ZN11Application14DeviceKeyPressEi+0x24a>
  28712c:	e75c      	b.n	286fe8 <_ZN11Application14DeviceKeyPressEi+0x104>
  28712e:	f7fd ff53 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287132:	6903      	ldr	r3, [r0, #16]
  287134:	2102      	movs	r1, #2
  287136:	3b04      	subs	r3, #4
  287138:	6818      	ldr	r0, [r3, #0]
  28713a:	6803      	ldr	r3, [r0, #0]
  28713c:	6adb      	ldr	r3, [r3, #44]
  28713e:	4798      	blx	r3
  287140:	2800      	cmp	r0, #0
  287142:	d000      	beq.n	287146 <_ZN11Application14DeviceKeyPressEi+0x262>
  287144:	e750      	b.n	286fe8 <_ZN11Application14DeviceKeyPressEi+0x104>
  287146:	f7fd ff47 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28714a:	6903      	ldr	r3, [r0, #16]
  28714c:	2103      	movs	r1, #3
  28714e:	3b04      	subs	r3, #4
  287150:	6818      	ldr	r0, [r3, #0]
  287152:	6803      	ldr	r3, [r0, #0]
  287154:	6adb      	ldr	r3, [r3, #44]
  287156:	4798      	blx	r3
  287158:	2800      	cmp	r0, #0
  28715a:	d000      	beq.n	28715e <_ZN11Application14DeviceKeyPressEi+0x27a>
  28715c:	e744      	b.n	286fe8 <_ZN11Application14DeviceKeyPressEi+0x104>
  28715e:	f7fd ff3b 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287162:	6903      	ldr	r3, [r0, #16]
  287164:	2105      	movs	r1, #5
  287166:	3b04      	subs	r3, #4
  287168:	6818      	ldr	r0, [r3, #0]
  28716a:	6803      	ldr	r3, [r0, #0]
  28716c:	6adb      	ldr	r3, [r3, #44]
  28716e:	4798      	blx	r3
  287170:	2800      	cmp	r0, #0
  287172:	d000      	beq.n	287176 <_ZN11Application14DeviceKeyPressEi+0x292>
  287174:	e738      	b.n	286fe8 <_ZN11Application14DeviceKeyPressEi+0x104>
  287176:	f7fd ff2f 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28717a:	6903      	ldr	r3, [r0, #16]
  28717c:	2104      	movs	r1, #4
  28717e:	3b04      	subs	r3, #4
  287180:	6818      	ldr	r0, [r3, #0]
  287182:	6803      	ldr	r3, [r0, #0]
  287184:	6adb      	ldr	r3, [r3, #44]
  287186:	4798      	blx	r3
  287188:	2800      	cmp	r0, #0
  28718a:	d000      	beq.n	28718e <_ZN11Application14DeviceKeyPressEi+0x2aa>
  28718c:	e72c      	b.n	286fe8 <_ZN11Application14DeviceKeyPressEi+0x104>
  28718e:	f7fd ff23 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287192:	6903      	ldr	r3, [r0, #16]
  287194:	2100      	movs	r1, #0
  287196:	3b04      	subs	r3, #4
  287198:	6818      	ldr	r0, [r3, #0]
  28719a:	6803      	ldr	r3, [r0, #0]
  28719c:	6adb      	ldr	r3, [r3, #44]
  28719e:	4798      	blx	r3
  2871a0:	2800      	cmp	r0, #0
  2871a2:	d000      	beq.n	2871a6 <_ZN11Application14DeviceKeyPressEi+0x2c2>
  2871a4:	e720      	b.n	286fe8 <_ZN11Application14DeviceKeyPressEi+0x104>
  2871a6:	f7fd fef9 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  2871aa:	2100      	movs	r1, #0
  2871ac:	f0e8 fcae 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  2871b0:	e004      	b.n	2871bc <_ZN11Application14DeviceKeyPressEi+0x2d8>
  2871b2:	f0ce fe93 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2871b6:	2100      	movs	r1, #0
  2871b8:	f0ce f8ba 	bl	355330 <_ZN11MenuManager3popEb>
  2871bc:	f0ce fe8e 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2871c0:	f0cd fbda 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2871c4:	2800      	cmp	r0, #0
  2871c6:	dcf4      	bgt.n	2871b2 <_ZN11Application14DeviceKeyPressEi+0x2ce>
  2871c8:	e780      	b.n	2870cc <_ZN11Application14DeviceKeyPressEi+0x1e8>
  2871ca:	f0ce fe87 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2871ce:	f0cd fbd3 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2871d2:	2801      	cmp	r0, #1
  2871d4:	d000      	beq.n	2871d8 <_ZN11Application14DeviceKeyPressEi+0x2f4>
  2871d6:	e6d9      	b.n	286f8c <_ZN11Application14DeviceKeyPressEi+0xa8>
  2871d8:	f0ce fe80 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2871dc:	f0cd fbc8 	bl	354970 <_ZN11MenuManager9getMenuFXEv>
  2871e0:	f129 fcb6 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  2871e4:	f0d1 ff16 	bl	359014 <_ZN5Menus3Map18EnableConfirmationEv>
  2871e8:	e685      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  2871ea:	f0ce fe77 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2871ee:	f0cd fbc3 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  2871f2:	2801      	cmp	r0, #1
  2871f4:	dc00      	bgt.n	2871f8 <_ZN11Application14DeviceKeyPressEi+0x314>
  2871f6:	e6d5      	b.n	286fa4 <_ZN11Application14DeviceKeyPressEi+0xc0>
  2871f8:	f0ce fe70 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2871fc:	2100      	movs	r1, #0
  2871fe:	f0ce f897 	bl	355330 <_ZN11MenuManager3popEb>
  287202:	e678      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  287204:	003ecc98 	.word	0x003ecc98
  287208:	000034f0 	.word	0x000034f0
  28720c:	fff43bec 	.word	0xfff43bec
  287210:	fff43a64 	.word	0xfff43a64
  287214:	000021fc 	.word	0x000021fc
  287218:	00002df0 	.word	0x00002df0
  28721c:	00001f50 	.word	0x00001f50
  287220:	000034a4 	.word	0x000034a4
  287224:	000179dc 	.word	0x000179dc
  287228:	f7fd fed6 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28722c:	6903      	ldr	r3, [r0, #16]
  28722e:	2101      	movs	r1, #1
  287230:	3b04      	subs	r3, #4
  287232:	6818      	ldr	r0, [r3, #0]
  287234:	6803      	ldr	r3, [r0, #0]
  287236:	6adb      	ldr	r3, [r3, #44]
  287238:	4798      	blx	r3
  28723a:	2800      	cmp	r0, #0
  28723c:	d000      	beq.n	287240 <_ZN11Application14DeviceKeyPressEi+0x35c>
  28723e:	e6bd      	b.n	286fbc <_ZN11Application14DeviceKeyPressEi+0xd8>
  287240:	f7fd feca 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  287244:	6903      	ldr	r3, [r0, #16]
  287246:	2100      	movs	r1, #0
  287248:	3b04      	subs	r3, #4
  28724a:	6818      	ldr	r0, [r3, #0]
  28724c:	6803      	ldr	r3, [r0, #0]
  28724e:	6adb      	ldr	r3, [r3, #44]
  287250:	4798      	blx	r3
  287252:	2800      	cmp	r0, #0
  287254:	d100      	bne.n	287258 <_ZN11Application14DeviceKeyPressEi+0x374>
  287256:	e6b1      	b.n	286fbc <_ZN11Application14DeviceKeyPressEi+0xd8>
  287258:	f7fd febe 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  28725c:	6903      	ldr	r3, [r0, #16]
  28725e:	2103      	movs	r1, #3
  287260:	3b04      	subs	r3, #4
  287262:	6818      	ldr	r0, [r3, #0]
  287264:	6803      	ldr	r3, [r0, #0]
  287266:	6adb      	ldr	r3, [r3, #44]
  287268:	4798      	blx	r3
  28726a:	2800      	cmp	r0, #0
  28726c:	d100      	bne.n	287270 <_ZN11Application14DeviceKeyPressEi+0x38c>
  28726e:	e642      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  287270:	f0ce fe34 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  287274:	f0cd fb80 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  287278:	2801      	cmp	r0, #1
  28727a:	d000      	beq.n	28727e <_ZN11Application14DeviceKeyPressEi+0x39a>
  28727c:	e63b      	b.n	286ef6 <_ZN11Application14DeviceKeyPressEi+0x12>
  28727e:	e69d      	b.n	286fbc <_ZN11Application14DeviceKeyPressEi+0xd8>
