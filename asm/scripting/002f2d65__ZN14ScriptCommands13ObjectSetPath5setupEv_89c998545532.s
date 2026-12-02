/* _ZN14ScriptCommands13ObjectSetPath5setupEv
 * ScriptCommands::ObjectSetPath::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67734
 * Address: 0x002f2d65  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67734
 * Status: analysis listing
 */

002f2d64 <_ZN14ScriptCommands13ObjectSetPath5setupEv>:
  2f2d64:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f2d66:	4647      	mov	r7, r8
  2f2d68:	b480      	push	{r7}
  2f2d6a:	1c04      	adds	r4, r0, #0
  2f2d6c:	6a21      	ldr	r1, [r4, #32]
  2f2d6e:	6840      	ldr	r0, [r0, #4]
  2f2d70:	f7f5 f882 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2d74:	69a1      	ldr	r1, [r4, #24]
  2f2d76:	1c07      	adds	r7, r0, #0
  2f2d78:	6860      	ldr	r0, [r4, #4]
  2f2d7a:	f7f5 f87d 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2d7e:	4e1f      	ldr	r6, [pc, #124]	(2f2dfc <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x98>)
  2f2d80:	2300      	movs	r3, #0
  2f2d82:	4680      	mov	r8, r0
  2f2d84:	6263      	str	r3, [r4, #36]
  2f2d86:	1c38      	adds	r0, r7, #0
  2f2d88:	447e      	add	r6, pc
  2f2d8a:	f7aa fd59 	bl	29d840 <_ZN17GameObjectManager11isCharacterEPK11LevelObject>
  2f2d8e:	2800      	cmp	r0, #0
  2f2d90:	d012      	beq.n	2f2db8 <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x54>
  2f2d92:	1c3d      	adds	r5, r7, #0
  2f2d94:	6267      	str	r7, [r4, #36]
  2f2d96:	4643      	mov	r3, r8
  2f2d98:	2b00      	cmp	r3, #0
  2f2d9a:	d021      	beq.n	2f2de0 <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x7c>
  2f2d9c:	7c22      	ldrb	r2, [r4, #16]
  2f2d9e:	1c28      	adds	r0, r5, #0
  2f2da0:	4641      	mov	r1, r8
  2f2da2:	2300      	movs	r3, #0
  2f2da4:	f019 f9fc 	bl	30c1a0 <_ZN9Character13setFollowPathEPK4Pathbi>
  2f2da8:	682b      	ldr	r3, [r5, #0]
  2f2daa:	1c28      	adds	r0, r5, #0
  2f2dac:	2100      	movs	r1, #0
  2f2dae:	69db      	ldr	r3, [r3, #28]
  2f2db0:	4798      	blx	r3
  2f2db2:	bc04      	pop	{r2}
  2f2db4:	4690      	mov	r8, r2
  2f2db6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2f2db8:	1c38      	adds	r0, r7, #0
  2f2dba:	f7aa fcdb 	bl	29d774 <_ZN17GameObjectManager9isVehicleEPK11LevelObject>
  2f2dbe:	2800      	cmp	r0, #0
  2f2dc0:	d0e9      	beq.n	2f2d96 <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x32>
  2f2dc2:	23a0      	movs	r3, #160
  2f2dc4:	009b      	lsls	r3, r3, #2
  2f2dc6:	58fd      	ldr	r5, [r7, r3]
  2f2dc8:	2d00      	cmp	r5, #0
  2f2dca:	d00d      	beq.n	2f2de8 <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x84>
  2f2dcc:	1c38      	adds	r0, r7, #0
  2f2dce:	f054 fddb 	bl	347988 <_ZN7Vehicle8setSpeedEv>
  2f2dd2:	1c28      	adds	r0, r5, #0
  2f2dd4:	1c39      	adds	r1, r7, #0
  2f2dd6:	f019 ff5f 	bl	30cc98 <_ZN9Character16setTaggedVehicleEP7Vehicle>
  2f2dda:	4643      	mov	r3, r8
  2f2ddc:	2b00      	cmp	r3, #0
  2f2dde:	d1dd      	bne.n	2f2d9c <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x38>
  2f2de0:	1c28      	adds	r0, r5, #0
  2f2de2:	f019 f9ef 	bl	30c1c4 <_ZN9Character15clearFollowPathEv>
  2f2de6:	e7df      	b.n	2f2da8 <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x44>
  2f2de8:	4b05      	ldr	r3, [pc, #20]	(2f2e00 <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x9c>)
  2f2dea:	2201      	movs	r2, #1
  2f2dec:	1c39      	adds	r1, r7, #0
  2f2dee:	58f3      	ldr	r3, [r6, r3]
  2f2df0:	4252      	negs	r2, r2
  2f2df2:	6818      	ldr	r0, [r3, #0]
  2f2df4:	f7ac fa4a 	bl	29f28c <_ZN17GameObjectManager17spawnNPCInVehicleEP7Vehiclei>
  2f2df8:	1c05      	adds	r5, r0, #0
  2f2dfa:	e7e7      	b.n	2f2dcc <_ZN14ScriptCommands13ObjectSetPath5setupEv+0x68>
  2f2dfc:	00380dfc 	.word	0x00380dfc
  2f2e00:	000021ac 	.word	0x000021ac
