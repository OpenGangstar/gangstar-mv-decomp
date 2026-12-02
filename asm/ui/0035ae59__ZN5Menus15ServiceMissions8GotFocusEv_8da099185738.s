/* _ZN5Menus15ServiceMissions8GotFocusEv
 * Menus::ServiceMissions::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53625
 * Address: 0x0035ae59  Size: 0x11a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53625
 * Status: analysis listing
 */

0035ae58 <_ZN5Menus15ServiceMissions8GotFocusEv>:
  35ae58:	b5f0      	push	{r4, r5, r6, r7, lr}
  35ae5a:	4657      	mov	r7, sl
  35ae5c:	4646      	mov	r6, r8
  35ae5e:	b4c0      	push	{r6, r7}
  35ae60:	b085      	sub	sp, #20
  35ae62:	4682      	mov	sl, r0
  35ae64:	f7ff feac 	bl	35abc0 <_ZN5Menus8Services8GotFocusEv>
  35ae68:	f7fb f838 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ae6c:	23f6      	movs	r3, #246
  35ae6e:	005b      	lsls	r3, r3, #1
  35ae70:	58c3      	ldr	r3, [r0, r3]
  35ae72:	4680      	mov	r8, r0
  35ae74:	2000      	movs	r0, #0
  35ae76:	2b01      	cmp	r3, #1
  35ae78:	dd04      	ble.n	35ae84 <_ZN5Menus15ServiceMissions8GotFocusEv+0x2c>
  35ae7a:	23f4      	movs	r3, #244
  35ae7c:	005b      	lsls	r3, r3, #1
  35ae7e:	4642      	mov	r2, r8
  35ae80:	58d3      	ldr	r3, [r2, r3]
  35ae82:	6858      	ldr	r0, [r3, #4]
  35ae84:	2100      	movs	r1, #0
  35ae86:	2201      	movs	r2, #1
  35ae88:	f007 f82c 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35ae8c:	f7ad ff7c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35ae90:	ad01      	add	r5, sp, #4
  35ae92:	2300      	movs	r3, #0
  35ae94:	2200      	movs	r2, #0
  35ae96:	1c29      	adds	r1, r5, #0
  35ae98:	9301      	str	r3, [sp, #4]
  35ae9a:	606b      	str	r3, [r5, #4]
  35ae9c:	60ab      	str	r3, [r5, #8]
  35ae9e:	1c04      	adds	r4, r0, #0
  35aea0:	f7af fd84 	bl	30a9ac <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>
  35aea4:	f772 ff58 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  35aea8:	9b01      	ldr	r3, [sp, #4]
  35aeaa:	686a      	ldr	r2, [r5, #4]
  35aeac:	6847      	ldr	r7, [r0, #4]
  35aeae:	1ad2      	subs	r2, r2, r3
  35aeb0:	1092      	asrs	r2, r2, #2
  35aeb2:	2a00      	cmp	r2, #0
  35aeb4:	d035      	beq.n	35af22 <_ZN5Menus15ServiceMissions8GotFocusEv+0xca>
  35aeb6:	2200      	movs	r2, #0
  35aeb8:	2400      	movs	r4, #0
  35aeba:	2600      	movs	r6, #0
  35aebc:	0092      	lsls	r2, r2, #2
  35aebe:	58d0      	ldr	r0, [r2, r3]
  35aec0:	f78c fef6 	bl	2e7cb0 <_ZNK6Script12getMissionIDEv>
  35aec4:	1c01      	adds	r1, r0, #0
  35aec6:	1c38      	adds	r0, r7, #0
  35aec8:	f789 fee0 	bl	2e4c8c <_ZNK7Mission7missionEi>
  35aecc:	6869      	ldr	r1, [r5, #4]
  35aece:	1e43      	subs	r3, r0, #1
  35aed0:	4198      	sbcs	r0, r3
  35aed2:	682b      	ldr	r3, [r5, #0]
  35aed4:	3401      	adds	r4, #1
  35aed6:	1836      	adds	r6, r6, r0
  35aed8:	1ac9      	subs	r1, r1, r3
  35aeda:	1089      	asrs	r1, r1, #2
  35aedc:	1c22      	adds	r2, r4, #0
  35aede:	428c      	cmp	r4, r1
  35aee0:	d3ec      	bcc.n	35aebc <_ZN5Menus15ServiceMissions8GotFocusEv+0x64>
  35aee2:	23f6      	movs	r3, #246
  35aee4:	005b      	lsls	r3, r3, #1
  35aee6:	4642      	mov	r2, r8
  35aee8:	58d3      	ldr	r3, [r2, r3]
  35aeea:	2400      	movs	r4, #0
  35aeec:	2b12      	cmp	r3, #18
  35aeee:	dd03      	ble.n	35aef8 <_ZN5Menus15ServiceMissions8GotFocusEv+0xa0>
  35aef0:	23f4      	movs	r3, #244
  35aef2:	005b      	lsls	r3, r3, #1
  35aef4:	58d3      	ldr	r3, [r2, r3]
  35aef6:	6c9c      	ldr	r4, [r3, #72]
  35aef8:	1c20      	adds	r0, r4, #0
  35aefa:	4651      	mov	r1, sl
  35aefc:	f003 f898 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35af00:	1c20      	adds	r0, r4, #0
  35af02:	1c31      	adds	r1, r6, #0
  35af04:	2200      	movs	r2, #0
  35af06:	2301      	movs	r3, #1
  35af08:	f003 f8e0 	bl	35e0cc <_ZN7Widgets6Arrows12SetPageCountEiib>
  35af0c:	9801      	ldr	r0, [sp, #4]
  35af0e:	2800      	cmp	r0, #0
  35af10:	d002      	beq.n	35af18 <_ZN5Menus15ServiceMissions8GotFocusEv+0xc0>
  35af12:	2100      	movs	r1, #0
  35af14:	f726 fa50 	bl	2813b8 <_Z10CustomFreePvi>
  35af18:	b005      	add	sp, #20
  35af1a:	bc0c      	pop	{r2, r3}
  35af1c:	4690      	mov	r8, r2
  35af1e:	469a      	mov	sl, r3
  35af20:	bdf0      	pop	{r4, r5, r6, r7, pc}
  35af22:	1c20      	adds	r0, r4, #0
  35af24:	2201      	movs	r2, #1
  35af26:	1c29      	adds	r1, r5, #0
  35af28:	f7af fd40 	bl	30a9ac <_ZNK13ScriptManager26getAvailableMissionScriptsERSt6vectorIP6Script13GameAllocatorIS2_EEb>
  35af2c:	23f6      	movs	r3, #246
  35af2e:	005b      	lsls	r3, r3, #1
  35af30:	4642      	mov	r2, r8
  35af32:	58d3      	ldr	r3, [r2, r3]
  35af34:	2400      	movs	r4, #0
  35af36:	2b06      	cmp	r3, #6
  35af38:	dc0c      	bgt.n	35af54 <_ZN5Menus15ServiceMissions8GotFocusEv+0xfc>
  35af3a:	9b01      	ldr	r3, [sp, #4]
  35af3c:	686a      	ldr	r2, [r5, #4]
  35af3e:	1ad2      	subs	r2, r2, r3
  35af40:	1092      	asrs	r2, r2, #2
  35af42:	2a00      	cmp	r2, #0
  35af44:	d00b      	beq.n	35af5e <_ZN5Menus15ServiceMissions8GotFocusEv+0x106>
  35af46:	681b      	ldr	r3, [r3, #0]
  35af48:	2600      	movs	r6, #0
  35af4a:	6163      	str	r3, [r4, #20]
  35af4c:	9b01      	ldr	r3, [sp, #4]
  35af4e:	681b      	ldr	r3, [r3, #0]
  35af50:	61a3      	str	r3, [r4, #24]
  35af52:	e7c6      	b.n	35aee2 <_ZN5Menus15ServiceMissions8GotFocusEv+0x8a>
  35af54:	23f4      	movs	r3, #244
  35af56:	005b      	lsls	r3, r3, #1
  35af58:	58d3      	ldr	r3, [r2, r3]
  35af5a:	699c      	ldr	r4, [r3, #24]
  35af5c:	e7ed      	b.n	35af3a <_ZN5Menus15ServiceMissions8GotFocusEv+0xe2>
  35af5e:	f7ad ff13 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35af62:	6943      	ldr	r3, [r0, #20]
  35af64:	2600      	movs	r6, #0
  35af66:	6163      	str	r3, [r4, #20]
  35af68:	f7ad ff0e 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  35af6c:	6943      	ldr	r3, [r0, #20]
  35af6e:	61a3      	str	r3, [r4, #24]
  35af70:	e7b7      	b.n	35aee2 <_ZN5Menus15ServiceMissions8GotFocusEv+0x8a>
