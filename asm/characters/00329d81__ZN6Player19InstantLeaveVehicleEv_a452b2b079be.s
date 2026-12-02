/* _ZN6Player19InstantLeaveVehicleEv
 * Player::InstantLeaveVehicle()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61162
 * Address: 0x00329d81  Size: 0x178
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61162
 * Status: analysis listing
 */

00329d80 <_ZN6Player19InstantLeaveVehicleEv>:
  329d80:	b5f0      	push	{r4, r5, r6, r7, lr}
  329d82:	465f      	mov	r7, fp
  329d84:	4656      	mov	r6, sl
  329d86:	464d      	mov	r5, r9
  329d88:	4644      	mov	r4, r8
  329d8a:	b4f0      	push	{r4, r5, r6, r7}
  329d8c:	4d55      	ldr	r5, [pc, #340]	(329ee4 <_ZN6Player19InstantLeaveVehicleEv+0x164>)
  329d8e:	4b56      	ldr	r3, [pc, #344]	(329ee8 <_ZN6Player19InstantLeaveVehicleEv+0x168>)
  329d90:	1c04      	adds	r4, r0, #0
  329d92:	447d      	add	r5, pc
  329d94:	58eb      	ldr	r3, [r5, r3]
  329d96:	b09d      	sub	sp, #116
  329d98:	681e      	ldr	r6, [r3, #0]
  329d9a:	6803      	ldr	r3, [r0, #0]
  329d9c:	6ddb      	ldr	r3, [r3, #92]
  329d9e:	4798      	blx	r3
  329da0:	1d22      	adds	r2, r4, #4
  329da2:	4693      	mov	fp, r2
  329da4:	6863      	ldr	r3, [r4, #4]
  329da6:	4a51      	ldr	r2, [pc, #324]	(329eec <_ZN6Player19InstantLeaveVehicleEv+0x16c>)
  329da8:	4658      	mov	r0, fp
  329daa:	6adb      	ldr	r3, [r3, #44]
  329dac:	58a1      	ldr	r1, [r4, r2]
  329dae:	4798      	blx	r3
  329db0:	6823      	ldr	r3, [r4, #0]
  329db2:	1c20      	adds	r0, r4, #0
  329db4:	6d5b      	ldr	r3, [r3, #84]
  329db6:	4798      	blx	r3
  329db8:	f7f6 ffe8 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  329dbc:	f7f7 f964 	bl	321088 <_ZN10EnvZoneMgr17StartAmbientSoundEv>
  329dc0:	f758 fb22 	bl	282408 <_ZN11Application11GetInstanceEv>
  329dc4:	1c07      	adds	r7, r0, #0
  329dc6:	4658      	mov	r0, fp
  329dc8:	f7e2 fb52 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  329dcc:	2800      	cmp	r0, #0
  329dce:	d000      	beq.n	329dd2 <_ZN6Player19InstantLeaveVehicleEv+0x52>
  329dd0:	e082      	b.n	329ed8 <_ZN6Player19InstantLeaveVehicleEv+0x158>
  329dd2:	6823      	ldr	r3, [r4, #0]
  329dd4:	1c20      	adds	r0, r4, #0
  329dd6:	2100      	movs	r1, #0
  329dd8:	6b5b      	ldr	r3, [r3, #52]
  329dda:	4798      	blx	r3
  329ddc:	4b44      	ldr	r3, [pc, #272]	(329ef0 <_ZN6Player19InstantLeaveVehicleEv+0x170>)
  329dde:	aa18      	add	r2, sp, #96
  329de0:	4692      	mov	sl, r2
  329de2:	58eb      	ldr	r3, [r5, r3]
  329de4:	2500      	movs	r5, #0
  329de6:	320e      	adds	r2, #14
  329de8:	881b      	ldrh	r3, [r3, #0]
  329dea:	4650      	mov	r0, sl
  329dec:	9515      	str	r5, [sp, #84]
  329dee:	9302      	str	r3, [sp, #8]
  329df0:	ab15      	add	r3, sp, #84
  329df2:	605d      	str	r5, [r3, #4]
  329df4:	609d      	str	r5, [r3, #8]
  329df6:	9902      	ldr	r1, [sp, #8]
  329df8:	9203      	str	r2, [sp, #12]
  329dfa:	9500      	str	r5, [sp, #0]
  329dfc:	9501      	str	r5, [sp, #4]
  329dfe:	f785 fd21 	bl	2af844 <_ZN16PhysicAttributes20GetRandomDestinationEtRtRKN6glitch4core8vector3dIfEEff>
  329e02:	6873      	ldr	r3, [r6, #4]
  329e04:	1d37      	adds	r7, r6, #4
  329e06:	4651      	mov	r1, sl
  329e08:	1c38      	adds	r0, r7, #0
  329e0a:	6edb      	ldr	r3, [r3, #108]
  329e0c:	4798      	blx	r3
  329e0e:	ab08      	add	r3, sp, #32
  329e10:	605d      	str	r5, [r3, #4]
  329e12:	609d      	str	r5, [r3, #8]
  329e14:	4698      	mov	r8, r3
  329e16:	23fe      	movs	r3, #254
  329e18:	059b      	lsls	r3, r3, #22
  329e1a:	4642      	mov	r2, r8
  329e1c:	60d3      	str	r3, [r2, #12]
  329e1e:	aa12      	add	r2, sp, #72
  329e20:	9508      	str	r5, [sp, #32]
  329e22:	9512      	str	r5, [sp, #72]
  329e24:	6055      	str	r5, [r2, #4]
  329e26:	6093      	str	r3, [r2, #8]
  329e28:	6970      	ldr	r0, [r6, #20]
  329e2a:	4691      	mov	r9, r2
  329e2c:	ad04      	add	r5, sp, #16
  329e2e:	6803      	ldr	r3, [r0, #0]
  329e30:	6b9b      	ldr	r3, [r3, #56]
  329e32:	4798      	blx	r3
  329e34:	6a41      	ldr	r1, [r0, #36]
  329e36:	6a83      	ldr	r3, [r0, #40]
  329e38:	6a00      	ldr	r0, [r0, #32]
  329e3a:	aa0f      	add	r2, sp, #60
  329e3c:	6051      	str	r1, [r2, #4]
  329e3e:	900f      	str	r0, [sp, #60]
  329e40:	4649      	mov	r1, r9
  329e42:	6093      	str	r3, [r2, #8]
  329e44:	4640      	mov	r0, r8
  329e46:	f77e fd97 	bl	2a8978 <_ZN6glitch4core10quaternion14rotationFromToERKNS0_8vector3dIfEES5_>
  329e4a:	6873      	ldr	r3, [r6, #4]
  329e4c:	1c38      	adds	r0, r7, #0
  329e4e:	6f5a      	ldr	r2, [r3, #116]
  329e50:	6e1b      	ldr	r3, [r3, #96]
  329e52:	4691      	mov	r9, r2
  329e54:	4798      	blx	r3
  329e56:	4641      	mov	r1, r8
  329e58:	1c02      	adds	r2, r0, #0
  329e5a:	1c28      	adds	r0, r5, #0
  329e5c:	f7e1 ffe0 	bl	30be20 <_ZNK6glitch4core10quaternionmlERKS1_>
  329e60:	1c38      	adds	r0, r7, #0
  329e62:	1c29      	adds	r1, r5, #0
  329e64:	47c8      	blx	r9
  329e66:	69f3      	ldr	r3, [r6, #28]
  329e68:	9a03      	ldr	r2, [sp, #12]
  329e6a:	ad0c      	add	r5, sp, #48
  329e6c:	4699      	mov	r9, r3
  329e6e:	8812      	ldrh	r2, [r2, #0]
  329e70:	6873      	ldr	r3, [r6, #4]
  329e72:	1c39      	adds	r1, r7, #0
  329e74:	4690      	mov	r8, r2
  329e76:	1c28      	adds	r0, r5, #0
  329e78:	6ddb      	ldr	r3, [r3, #92]
  329e7a:	4798      	blx	r3
  329e7c:	4648      	mov	r0, r9
  329e7e:	9902      	ldr	r1, [sp, #8]
  329e80:	4642      	mov	r2, r8
  329e82:	1c2b      	adds	r3, r5, #0
  329e84:	f785 fe4e 	bl	2afb24 <_ZN16PhysicAttributes4InitEttRKN6glitch4core8vector3dIfEE>
  329e88:	6862      	ldr	r2, [r4, #4]
  329e8a:	239c      	movs	r3, #156
  329e8c:	4658      	mov	r0, fp
  329e8e:	58d3      	ldr	r3, [r2, r3]
  329e90:	69f5      	ldr	r5, [r6, #28]
  329e92:	4798      	blx	r3
  329e94:	1c03      	adds	r3, r0, #0
  329e96:	6899      	ldr	r1, [r3, #8]
  329e98:	6940      	ldr	r0, [r0, #20]
  329e9a:	f754 ed04 	blx	27e8a4 <_stack+0x1fe8a4>
  329e9e:	4651      	mov	r1, sl
  329ea0:	1c02      	adds	r2, r0, #0
  329ea2:	2300      	movs	r3, #0
  329ea4:	1c28      	adds	r0, r5, #0
  329ea6:	9300      	str	r3, [sp, #0]
  329ea8:	f784 fdc4 	bl	2aea34 <_ZN16PhysicAttributes9GetHeightERKN6glitch4core8vector3dIfEEfib>
  329eac:	4653      	mov	r3, sl
  329eae:	6098      	str	r0, [r3, #8]
  329eb0:	6873      	ldr	r3, [r6, #4]
  329eb2:	1c38      	adds	r0, r7, #0
  329eb4:	4651      	mov	r1, sl
  329eb6:	6edb      	ldr	r3, [r3, #108]
  329eb8:	4798      	blx	r3
  329eba:	1c30      	adds	r0, r6, #0
  329ebc:	2100      	movs	r1, #0
  329ebe:	2201      	movs	r2, #1
  329ec0:	f7ff fdb6 	bl	329a30 <_ZN6Player10_SetTargetEP11LevelObjectb>
  329ec4:	1c38      	adds	r0, r7, #0
  329ec6:	f7ec fbb3 	bl	316630 <_ZN9Character8goToIdleEv>
  329eca:	b01d      	add	sp, #116
  329ecc:	bc3c      	pop	{r2, r3, r4, r5}
  329ece:	4690      	mov	r8, r2
  329ed0:	4699      	mov	r9, r3
  329ed2:	46a2      	mov	sl, r4
  329ed4:	46ab      	mov	fp, r5
  329ed6:	bdf0      	pop	{r4, r5, r6, r7, pc}
  329ed8:	4b06      	ldr	r3, [pc, #24]	(329ef4 <_ZN6Player19InstantLeaveVehicleEv+0x174>)
  329eda:	58f8      	ldr	r0, [r7, r3]
  329edc:	f797 f920 	bl	2c1120 <_ZN15CControlManager4lockEv>
  329ee0:	e777      	b.n	329dd2 <_ZN6Player19InstantLeaveVehicleEv+0x52>
  329ee2:	46c0      	nop			(mov r8, r8)
  329ee4:	00349df2 	.word	0x00349df2
  329ee8:	00002844 	.word	0x00002844
  329eec:	0000055c 	.word	0x0000055c
  329ef0:	00001b2c 	.word	0x00001b2c
  329ef4:	000179e4 	.word	0x000179e4
