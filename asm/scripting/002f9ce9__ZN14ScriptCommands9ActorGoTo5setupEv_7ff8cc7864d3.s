/* _ZN14ScriptCommands9ActorGoTo5setupEv
 * ScriptCommands::ActorGoTo::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60170
 * Address: 0x002f9ce9  Size: 0xe4
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60170
 * Status: analysis listing
 */

002f9ce8 <_ZN14ScriptCommands9ActorGoTo5setupEv>:
  2f9ce8:	b570      	push	{r4, r5, r6, lr}
  2f9cea:	1c03      	adds	r3, r0, #0
  2f9cec:	6959      	ldr	r1, [r3, #20]
  2f9cee:	6840      	ldr	r0, [r0, #4]
  2f9cf0:	f7ee f8c2 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f9cf4:	1c04      	adds	r4, r0, #0
  2f9cf6:	f022 facf 	bl	31c298 <_ZN9Character16checkDestinationEv>
  2f9cfa:	4b30      	ldr	r3, [pc, #192]	(2f9dbc <_ZN14ScriptCommands9ActorGoTo5setupEv+0xd4>)
  2f9cfc:	4d30      	ldr	r5, [pc, #192]	(2f9dc0 <_ZN14ScriptCommands9ActorGoTo5setupEv+0xd8>)
  2f9cfe:	58e3      	ldr	r3, [r4, r3]
  2f9d00:	447d      	add	r5, pc
  2f9d02:	055a      	lsls	r2, r3, #21
  2f9d04:	d434      	bmi.n	2f9d70 <_ZN14ScriptCommands9ActorGoTo5setupEv+0x88>
  2f9d06:	f00f f83f 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f9d0a:	f00d f825 	bl	306d58 <_ZNK13ScriptManager13isInCinematicEv>
  2f9d0e:	2800      	cmp	r0, #0
  2f9d10:	d037      	beq.n	2f9d82 <_ZN14ScriptCommands9ActorGoTo5setupEv+0x9a>
  2f9d12:	23a4      	movs	r3, #164
  2f9d14:	00db      	lsls	r3, r3, #3
  2f9d16:	1c20      	adds	r0, r4, #0
  2f9d18:	18e1      	adds	r1, r4, r3
  2f9d1a:	2200      	movs	r2, #0
  2f9d1c:	f013 fb3a 	bl	30d394 <_ZN9Character10turnTowardERKN6glitch4core8vector3dIfEEb>
  2f9d20:	1c20      	adds	r0, r4, #0
  2f9d22:	f012 ff27 	bl	30cb74 <_ZNK9Character21hasReachedDestinationEv>
  2f9d26:	2800      	cmp	r0, #0
  2f9d28:	d100      	bne.n	2f9d2c <_ZN14ScriptCommands9ActorGoTo5setupEv+0x44>
  2f9d2a:	bd70      	pop	{r4, r5, r6, pc}
  2f9d2c:	6822      	ldr	r2, [r4, #0]
  2f9d2e:	23a4      	movs	r3, #164
  2f9d30:	1c20      	adds	r0, r4, #0
  2f9d32:	58d3      	ldr	r3, [r2, r3]
  2f9d34:	4798      	blx	r3
  2f9d36:	6823      	ldr	r3, [r4, #0]
  2f9d38:	1c20      	adds	r0, r4, #0
  2f9d3a:	6a1b      	ldr	r3, [r3, #32]
  2f9d3c:	4798      	blx	r3
  2f9d3e:	2800      	cmp	r0, #0
  2f9d40:	d0f3      	beq.n	2f9d2a <_ZN14ScriptCommands9ActorGoTo5setupEv+0x42>
  2f9d42:	6823      	ldr	r3, [r4, #0]
  2f9d44:	1c20      	adds	r0, r4, #0
  2f9d46:	6a1b      	ldr	r3, [r3, #32]
  2f9d48:	4798      	blx	r3
  2f9d4a:	4b1e      	ldr	r3, [pc, #120]	(2f9dc4 <_ZN14ScriptCommands9ActorGoTo5setupEv+0xdc>)
  2f9d4c:	58ea      	ldr	r2, [r5, r3]
  2f9d4e:	2324      	movs	r3, #36
  2f9d50:	5cc3      	ldrb	r3, [r0, r3]
  2f9d52:	56d3      	ldrsb	r3, [r2, r3]
  2f9d54:	2b0e      	cmp	r3, #14
  2f9d56:	d1e8      	bne.n	2f9d2a <_ZN14ScriptCommands9ActorGoTo5setupEv+0x42>
  2f9d58:	6823      	ldr	r3, [r4, #0]
  2f9d5a:	1c20      	adds	r0, r4, #0
  2f9d5c:	6f5d      	ldr	r5, [r3, #116]
  2f9d5e:	6a1b      	ldr	r3, [r3, #32]
  2f9d60:	4798      	blx	r3
  2f9d62:	6803      	ldr	r3, [r0, #0]
  2f9d64:	6e1b      	ldr	r3, [r3, #96]
  2f9d66:	4798      	blx	r3
  2f9d68:	1c01      	adds	r1, r0, #0
  2f9d6a:	1c20      	adds	r0, r4, #0
  2f9d6c:	47a8      	blx	r5
  2f9d6e:	e7dc      	b.n	2f9d2a <_ZN14ScriptCommands9ActorGoTo5setupEv+0x42>
  2f9d70:	6822      	ldr	r2, [r4, #0]
  2f9d72:	2386      	movs	r3, #134
  2f9d74:	005b      	lsls	r3, r3, #1
  2f9d76:	58d3      	ldr	r3, [r2, r3]
  2f9d78:	1c20      	adds	r0, r4, #0
  2f9d7a:	4798      	blx	r3
  2f9d7c:	2800      	cmp	r0, #0
  2f9d7e:	d1d4      	bne.n	2f9d2a <_ZN14ScriptCommands9ActorGoTo5setupEv+0x42>
  2f9d80:	e7c1      	b.n	2f9d06 <_ZN14ScriptCommands9ActorGoTo5setupEv+0x1e>
  2f9d82:	1c20      	adds	r0, r4, #0
  2f9d84:	f012 fefa 	bl	30cb7c <_ZN9Character30isProgressingTowardDestinationEv>
  2f9d88:	2800      	cmp	r0, #0
  2f9d8a:	d00f      	beq.n	2f9dac <_ZN14ScriptCommands9ActorGoTo5setupEv+0xc4>
  2f9d8c:	1c20      	adds	r0, r4, #0
  2f9d8e:	f012 fb6f 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2f9d92:	2800      	cmp	r0, #0
  2f9d94:	d0bd      	beq.n	2f9d12 <_ZN14ScriptCommands9ActorGoTo5setupEv+0x2a>
  2f9d96:	4b0c      	ldr	r3, [pc, #48]	(2f9dc8 <_ZN14ScriptCommands9ActorGoTo5setupEv+0xe0>)
  2f9d98:	5ce3      	ldrb	r3, [r4, r3]
  2f9d9a:	2b00      	cmp	r3, #0
  2f9d9c:	d0b9      	beq.n	2f9d12 <_ZN14ScriptCommands9ActorGoTo5setupEv+0x2a>
  2f9d9e:	21fe      	movs	r1, #254
  2f9da0:	1c20      	adds	r0, r4, #0
  2f9da2:	0589      	lsls	r1, r1, #22
  2f9da4:	2201      	movs	r2, #1
  2f9da6:	f015 f863 	bl	30ee70 <_ZN9Character16setMoveAnimationEfb>
  2f9daa:	e7b2      	b.n	2f9d12 <_ZN14ScriptCommands9ActorGoTo5setupEv+0x2a>
  2f9dac:	6823      	ldr	r3, [r4, #0]
  2f9dae:	1c20      	adds	r0, r4, #0
  2f9db0:	2170      	movs	r1, #112
  2f9db2:	6b9b      	ldr	r3, [r3, #56]
  2f9db4:	2200      	movs	r2, #0
  2f9db6:	4798      	blx	r3
  2f9db8:	e7e8      	b.n	2f9d8c <_ZN14ScriptCommands9ActorGoTo5setupEv+0xa4>
  2f9dba:	46c0      	nop			(mov r8, r8)
  2f9dbc:	00000584 	.word	0x00000584
  2f9dc0:	00379e84 	.word	0x00379e84
  2f9dc4:	000005a4 	.word	0x000005a4
  2f9dc8:	00000666 	.word	0x00000666
