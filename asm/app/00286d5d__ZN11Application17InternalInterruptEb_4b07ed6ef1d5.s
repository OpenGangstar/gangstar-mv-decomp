/* _ZN11Application17InternalInterruptEb
 * Application::InternalInterrupt(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52649
 * Address: 0x00286d5d  Size: 0x188
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52649
 * Status: analysis listing
 */

00286d5c <_ZN11Application17InternalInterruptEb>:
  286d5c:	b570      	push	{r4, r5, r6, lr}
  286d5e:	4c59      	ldr	r4, [pc, #356]	(286ec4 <_ZN11Application17InternalInterruptEb+0x168>)
  286d60:	4b59      	ldr	r3, [pc, #356]	(286ec8 <_ZN11Application17InternalInterruptEb+0x16c>)
  286d62:	1c0d      	adds	r5, r1, #0
  286d64:	447c      	add	r4, pc
  286d66:	58e3      	ldr	r3, [r4, r3]
  286d68:	781b      	ldrb	r3, [r3, #0]
  286d6a:	2b00      	cmp	r3, #0
  286d6c:	d000      	beq.n	286d70 <_ZN11Application17InternalInterruptEb+0x14>
  286d6e:	bd70      	pop	{r4, r5, r6, pc}
  286d70:	4e56      	ldr	r6, [pc, #344]	(286ecc <_ZN11Application17InternalInterruptEb+0x170>)
  286d72:	4957      	ldr	r1, [pc, #348]	(286ed0 <_ZN11Application17InternalInterruptEb+0x174>)
  286d74:	19a0      	adds	r0, r4, r6
  286d76:	1861      	adds	r1, r4, r1
  286d78:	f0ec fd52 	bl	373820 <appDebugLog>
  286d7c:	2d00      	cmp	r5, #0
  286d7e:	d016      	beq.n	286dae <_ZN11Application17InternalInterruptEb+0x52>
  286d80:	f7fe f92a 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286d84:	6903      	ldr	r3, [r0, #16]
  286d86:	2103      	movs	r1, #3
  286d88:	3b04      	subs	r3, #4
  286d8a:	6818      	ldr	r0, [r3, #0]
  286d8c:	6803      	ldr	r3, [r0, #0]
  286d8e:	6adb      	ldr	r3, [r3, #44]
  286d90:	4798      	blx	r3
  286d92:	2800      	cmp	r0, #0
  286d94:	d07c      	beq.n	286e90 <_ZN11Application17InternalInterruptEb+0x134>
  286d96:	494f      	ldr	r1, [pc, #316]	(286ed4 <_ZN11Application17InternalInterruptEb+0x178>)
  286d98:	19a0      	adds	r0, r4, r6
  286d9a:	1861      	adds	r1, r4, r1
  286d9c:	f0ec fd40 	bl	373820 <appDebugLog>
  286da0:	f7fe f8fc 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  286da4:	210d      	movs	r1, #13
  286da6:	2201      	movs	r2, #1
  286da8:	f0e7 fdd4 	bl	36e954 <_ZN12SoundManager15playLowFpsMusicEib>
  286dac:	e7df      	b.n	286d6e <_ZN11Application17InternalInterruptEb+0x12>
  286dae:	f7fe f8f5 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  286db2:	2101      	movs	r1, #1
  286db4:	f0e7 fa6a 	bl	36e28c <_ZN12SoundManager11BlockSoundsEb>
  286db8:	f7fe f8f0 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  286dbc:	2102      	movs	r1, #2
  286dbe:	f0e8 fea5 	bl	36fb0c <_ZN12SoundManager13stopAllSoundsEi>
  286dc2:	f7fe f8eb 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  286dc6:	238f      	movs	r3, #143
  286dc8:	009b      	lsls	r3, r3, #2
  286dca:	2201      	movs	r2, #1
  286dcc:	54c2      	strb	r2, [r0, r3]
  286dce:	4b42      	ldr	r3, [pc, #264]	(286ed8 <_ZN11Application17InternalInterruptEb+0x17c>)
  286dd0:	58e3      	ldr	r3, [r4, r3]
  286dd2:	681a      	ldr	r2, [r3, #0]
  286dd4:	23e9      	movs	r3, #233
  286dd6:	5cd3      	ldrb	r3, [r2, r3]
  286dd8:	2b00      	cmp	r3, #0
  286dda:	d005      	beq.n	286de8 <_ZN11Application17InternalInterruptEb+0x8c>
  286ddc:	f7fe f8de 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  286de0:	2100      	movs	r1, #0
  286de2:	f0e7 fa53 	bl	36e28c <_ZN12SoundManager11BlockSoundsEb>
  286de6:	e7c2      	b.n	286d6e <_ZN11Application17InternalInterruptEb+0x12>
  286de8:	f7fe f8f6 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286dec:	6903      	ldr	r3, [r0, #16]
  286dee:	2101      	movs	r1, #1
  286df0:	3b04      	subs	r3, #4
  286df2:	6818      	ldr	r0, [r3, #0]
  286df4:	6803      	ldr	r3, [r0, #0]
  286df6:	6adb      	ldr	r3, [r3, #44]
  286df8:	4798      	blx	r3
  286dfa:	2800      	cmp	r0, #0
  286dfc:	d1ee      	bne.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286dfe:	f7fe f8eb 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286e02:	6903      	ldr	r3, [r0, #16]
  286e04:	2102      	movs	r1, #2
  286e06:	3b04      	subs	r3, #4
  286e08:	6818      	ldr	r0, [r3, #0]
  286e0a:	6803      	ldr	r3, [r0, #0]
  286e0c:	6adb      	ldr	r3, [r3, #44]
  286e0e:	4798      	blx	r3
  286e10:	2800      	cmp	r0, #0
  286e12:	d1e3      	bne.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286e14:	f7fe f8e0 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286e18:	6903      	ldr	r3, [r0, #16]
  286e1a:	2103      	movs	r1, #3
  286e1c:	3b04      	subs	r3, #4
  286e1e:	6818      	ldr	r0, [r3, #0]
  286e20:	6803      	ldr	r3, [r0, #0]
  286e22:	6adb      	ldr	r3, [r3, #44]
  286e24:	4798      	blx	r3
  286e26:	2800      	cmp	r0, #0
  286e28:	d1d8      	bne.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286e2a:	f7fe f8d5 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286e2e:	6903      	ldr	r3, [r0, #16]
  286e30:	2104      	movs	r1, #4
  286e32:	3b04      	subs	r3, #4
  286e34:	6818      	ldr	r0, [r3, #0]
  286e36:	6803      	ldr	r3, [r0, #0]
  286e38:	6adb      	ldr	r3, [r3, #44]
  286e3a:	4798      	blx	r3
  286e3c:	2800      	cmp	r0, #0
  286e3e:	d1cd      	bne.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286e40:	f7fe f8ca 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286e44:	6903      	ldr	r3, [r0, #16]
  286e46:	2100      	movs	r1, #0
  286e48:	3b04      	subs	r3, #4
  286e4a:	6818      	ldr	r0, [r3, #0]
  286e4c:	6803      	ldr	r3, [r0, #0]
  286e4e:	6adb      	ldr	r3, [r3, #44]
  286e50:	4798      	blx	r3
  286e52:	2800      	cmp	r0, #0
  286e54:	d1c2      	bne.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286e56:	f7fe f8bf 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286e5a:	6903      	ldr	r3, [r0, #16]
  286e5c:	2105      	movs	r1, #5
  286e5e:	3b04      	subs	r3, #4
  286e60:	6818      	ldr	r0, [r3, #0]
  286e62:	6803      	ldr	r3, [r0, #0]
  286e64:	6adb      	ldr	r3, [r3, #44]
  286e66:	4798      	blx	r3
  286e68:	2800      	cmp	r0, #0
  286e6a:	d1b7      	bne.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286e6c:	4b1b      	ldr	r3, [pc, #108]	(286edc <_ZN11Application17InternalInterruptEb+0x180>)
  286e6e:	58e3      	ldr	r3, [r4, r3]
  286e70:	781b      	ldrb	r3, [r3, #0]
  286e72:	2b00      	cmp	r3, #0
  286e74:	d1b2      	bne.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286e76:	f081 ff87 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  286e7a:	f07f ff7f 	bl	306d7c <_ZNK13ScriptManager19isSkipButtonVisibleEv>
  286e7e:	2800      	cmp	r0, #0
  286e80:	d1ac      	bne.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286e82:	f7fb fac1 	bl	282408 <_ZN11Application11GetInstanceEv>
  286e86:	4b16      	ldr	r3, [pc, #88]	(286ee0 <_ZN11Application17InternalInterruptEb+0x184>)
  286e88:	58c0      	ldr	r0, [r0, r3]
  286e8a:	f7ff fe61 	bl	286b50 <_ZN12StateMachine9pushStateI12GSInGameMenuEEPT_v>
  286e8e:	e7a5      	b.n	286ddc <_ZN11Application17InternalInterruptEb+0x80>
  286e90:	f7fe f8a2 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286e94:	6903      	ldr	r3, [r0, #16]
  286e96:	2102      	movs	r1, #2
  286e98:	3b04      	subs	r3, #4
  286e9a:	6818      	ldr	r0, [r3, #0]
  286e9c:	6803      	ldr	r3, [r0, #0]
  286e9e:	6adb      	ldr	r3, [r3, #44]
  286ea0:	4798      	blx	r3
  286ea2:	2800      	cmp	r0, #0
  286ea4:	d000      	beq.n	286ea8 <_ZN11Application17InternalInterruptEb+0x14c>
  286ea6:	e776      	b.n	286d96 <_ZN11Application17InternalInterruptEb+0x3a>
  286ea8:	f7fe f896 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  286eac:	6903      	ldr	r3, [r0, #16]
  286eae:	2104      	movs	r1, #4
  286eb0:	3b04      	subs	r3, #4
  286eb2:	6818      	ldr	r0, [r3, #0]
  286eb4:	6803      	ldr	r3, [r0, #0]
  286eb6:	6adb      	ldr	r3, [r3, #44]
  286eb8:	4798      	blx	r3
  286eba:	2800      	cmp	r0, #0
  286ebc:	d100      	bne.n	286ec0 <_ZN11Application17InternalInterruptEb+0x164>
  286ebe:	e756      	b.n	286d6e <_ZN11Application17InternalInterruptEb+0x12>
  286ec0:	e769      	b.n	286d96 <_ZN11Application17InternalInterruptEb+0x3a>
  286ec2:	46c0      	nop			(mov r8, r8)
  286ec4:	003ece20 	.word	0x003ece20
  286ec8:	000034f0 	.word	0x000034f0
  286ecc:	fff43a64 	.word	0xfff43a64
  286ed0:	fff43b94 	.word	0xfff43b94
  286ed4:	fff43bc0 	.word	0xfff43bc0
  286ed8:	000034a4 	.word	0x000034a4
  286edc:	00001f50 	.word	0x00001f50
  286ee0:	000179dc 	.word	0x000179dc
