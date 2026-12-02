/* _ZN14ScriptCommands18VehicleChasePlayer5setupEv
 * ScriptCommands::VehicleChasePlayer::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59254
 * Address: 0x002f3c35  Size: 0xb0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59254
 * Status: analysis listing
 */

002f3c34 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv>:
  2f3c34:	b570      	push	{r4, r5, r6, lr}
  2f3c36:	1c06      	adds	r6, r0, #0
  2f3c38:	6971      	ldr	r1, [r6, #20]
  2f3c3a:	6840      	ldr	r0, [r0, #4]
  2f3c3c:	f7f4 f91c 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3c40:	69f1      	ldr	r1, [r6, #28]
  2f3c42:	1c04      	adds	r4, r0, #0
  2f3c44:	6870      	ldr	r0, [r6, #4]
  2f3c46:	f7f4 f917 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3c4a:	4d22      	ldr	r5, [pc, #136]	(2f3cd4 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0xa0>)
  2f3c4c:	4b22      	ldr	r3, [pc, #136]	(2f3cd8 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0xa4>)
  2f3c4e:	1c06      	adds	r6, r0, #0
  2f3c50:	447d      	add	r5, pc
  2f3c52:	58eb      	ldr	r3, [r5, r3]
  2f3c54:	1c20      	adds	r0, r4, #0
  2f3c56:	681d      	ldr	r5, [r3, #0]
  2f3c58:	f7ab fd62 	bl	29f720 <_ZNK11LevelObject9isEnabledEv>
  2f3c5c:	2800      	cmp	r0, #0
  2f3c5e:	d02a      	beq.n	2f3cb6 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0x82>
  2f3c60:	6823      	ldr	r3, [r4, #0]
  2f3c62:	1c20      	adds	r0, r4, #0
  2f3c64:	2100      	movs	r1, #0
  2f3c66:	69db      	ldr	r3, [r3, #28]
  2f3c68:	4798      	blx	r3
  2f3c6a:	238a      	movs	r3, #138
  2f3c6c:	00db      	lsls	r3, r3, #3
  2f3c6e:	2200      	movs	r2, #0
  2f3c70:	54e2      	strb	r2, [r4, r3]
  2f3c72:	4b1a      	ldr	r3, [pc, #104]	(2f3cdc <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0xa8>)
  2f3c74:	2201      	movs	r2, #1
  2f3c76:	54e2      	strb	r2, [r4, r3]
  2f3c78:	6823      	ldr	r3, [r4, #0]
  2f3c7a:	6a5b      	ldr	r3, [r3, #36]
  2f3c7c:	2d00      	cmp	r5, #0
  2f3c7e:	d024      	beq.n	2f3cca <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0x96>
  2f3c80:	3504      	adds	r5, #4
  2f3c82:	1c20      	adds	r0, r4, #0
  2f3c84:	1c29      	adds	r1, r5, #0
  2f3c86:	4798      	blx	r3
  2f3c88:	4b15      	ldr	r3, [pc, #84]	(2f3ce0 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0xac>)
  2f3c8a:	2200      	movs	r2, #0
  2f3c8c:	1c20      	adds	r0, r4, #0
  2f3c8e:	50e5      	str	r5, [r4, r3]
  2f3c90:	239e      	movs	r3, #158
  2f3c92:	00db      	lsls	r3, r3, #3
  2f3c94:	50e2      	str	r2, [r4, r3]
  2f3c96:	6823      	ldr	r3, [r4, #0]
  2f3c98:	2176      	movs	r1, #118
  2f3c9a:	2201      	movs	r2, #1
  2f3c9c:	6b9b      	ldr	r3, [r3, #56]
  2f3c9e:	4798      	blx	r3
  2f3ca0:	6823      	ldr	r3, [r4, #0]
  2f3ca2:	1c20      	adds	r0, r4, #0
  2f3ca4:	2201      	movs	r2, #1
  2f3ca6:	6b9b      	ldr	r3, [r3, #56]
  2f3ca8:	2160      	movs	r1, #96
  2f3caa:	4798      	blx	r3
  2f3cac:	1c20      	adds	r0, r4, #0
  2f3cae:	2101      	movs	r1, #1
  2f3cb0:	f01b fe50 	bl	30f954 <_ZN9Character18setDriveRecklesslyEb>
  2f3cb4:	bd70      	pop	{r4, r5, r6, pc}
  2f3cb6:	6822      	ldr	r2, [r4, #0]
  2f3cb8:	23a8      	movs	r3, #168
  2f3cba:	1c20      	adds	r0, r4, #0
  2f3cbc:	58d3      	ldr	r3, [r2, r3]
  2f3cbe:	4798      	blx	r3
  2f3cc0:	1c20      	adds	r0, r4, #0
  2f3cc2:	1c31      	adds	r1, r6, #0
  2f3cc4:	f01d f804 	bl	310cd0 <_ZN9Character13initInVehicleEP7Vehicle>
  2f3cc8:	e7ca      	b.n	2f3c60 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0x2c>
  2f3cca:	1c20      	adds	r0, r4, #0
  2f3ccc:	2100      	movs	r1, #0
  2f3cce:	4798      	blx	r3
  2f3cd0:	2500      	movs	r5, #0
  2f3cd2:	e7d9      	b.n	2f3c88 <_ZN14ScriptCommands18VehicleChasePlayer5setupEv+0x54>
  2f3cd4:	0037ff34 	.word	0x0037ff34
  2f3cd8:	00002844 	.word	0x00002844
  2f3cdc:	00000451 	.word	0x00000451
  2f3ce0:	0000064c 	.word	0x0000064c
