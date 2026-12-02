/* _ZN9Character12getInVehicleER7Vehicle
 * Character::getInVehicle(Vehicle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48102
 * Address: 0x00310d45  Size: 0x108
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48102
 * Status: analysis listing
 */

00310d44 <_ZN9Character12getInVehicleER7Vehicle>:
  310d44:	b570      	push	{r4, r5, r6, lr}
  310d46:	23ce      	movs	r3, #206
  310d48:	00db      	lsls	r3, r3, #3
  310d4a:	58c3      	ldr	r3, [r0, r3]
  310d4c:	25ab      	movs	r5, #171
  310d4e:	00ed      	lsls	r5, r5, #3
  310d50:	5141      	str	r1, [r0, r5]
  310d52:	1c04      	adds	r4, r0, #0
  310d54:	b084      	sub	sp, #16
  310d56:	1c08      	adds	r0, r1, #0
  310d58:	1c19      	adds	r1, r3, #0
  310d5a:	f035 faf9 	bl	346350 <_ZNK7Vehicle10isLeftDoorEi>
  310d5e:	5963      	ldr	r3, [r4, r5]
  310d60:	1c06      	adds	r6, r0, #0
  310d62:	2b00      	cmp	r3, #0
  310d64:	d045      	beq.n	310df2 <_ZN9Character12getInVehicleER7Vehicle+0xae>
  310d66:	4a37      	ldr	r2, [pc, #220]	(310e44 <_ZN9Character12getInVehicleER7Vehicle+0x100>)
  310d68:	2380      	movs	r3, #128
  310d6a:	025b      	lsls	r3, r3, #9
  310d6c:	58a1      	ldr	r1, [r4, r2]
  310d6e:	03c8      	lsls	r0, r1, #15
  310d70:	d43f      	bmi.n	310df2 <_ZN9Character12getInVehicleER7Vehicle+0xae>
  310d72:	430b      	orrs	r3, r1
  310d74:	1c20      	adds	r0, r4, #0
  310d76:	50a3      	str	r3, [r4, r2]
  310d78:	f7ff ff08 	bl	310b8c <_ZN9Character16removeCollisionsEv>
  310d7c:	5960      	ldr	r0, [r4, r5]
  310d7e:	f036 ffed 	bl	347d5c <_ZN7Vehicle10immobilizeEv>
  310d82:	2e00      	cmp	r6, #0
  310d84:	d037      	beq.n	310df6 <_ZN9Character12getInVehicleER7Vehicle+0xb2>
  310d86:	5960      	ldr	r0, [r4, r5]
  310d88:	26a0      	movs	r6, #160
  310d8a:	00b6      	lsls	r6, r6, #2
  310d8c:	5983      	ldr	r3, [r0, r6]
  310d8e:	2b00      	cmp	r3, #0
  310d90:	d00c      	beq.n	310dac <_ZN9Character12getInVehicleER7Vehicle+0x68>
  310d92:	f7b2 fcb3 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  310d96:	5962      	ldr	r2, [r4, r5]
  310d98:	23b3      	movs	r3, #179
  310d9a:	00db      	lsls	r3, r3, #3
  310d9c:	5992      	ldr	r2, [r2, r6]
  310d9e:	58e1      	ldr	r1, [r4, r3]
  310da0:	58d2      	ldr	r2, [r2, r3]
  310da2:	f010 fff1 	bl	321d88 <_ZN15FactionsManager10isFriendlyEii>
  310da6:	2800      	cmp	r0, #0
  310da8:	d023      	beq.n	310df2 <_ZN9Character12getInVehicleER7Vehicle+0xae>
  310daa:	5960      	ldr	r0, [r4, r5]
  310dac:	6802      	ldr	r2, [r0, #0]
  310dae:	23fc      	movs	r3, #252
  310db0:	58d3      	ldr	r3, [r2, r3]
  310db2:	4798      	blx	r3
  310db4:	3001      	adds	r0, #1
  310db6:	d026      	beq.n	310e06 <_ZN9Character12getInVehicleER7Vehicle+0xc2>
  310db8:	f78e fa48 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  310dbc:	1c23      	adds	r3, r4, #0
  310dbe:	332c      	adds	r3, #44
  310dc0:	2295      	movs	r2, #149
  310dc2:	1c19      	adds	r1, r3, #0
  310dc4:	9200      	str	r2, [sp, #0]
  310dc6:	2294      	movs	r2, #148
  310dc8:	f01f f836 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  310dcc:	22ab      	movs	r2, #171
  310dce:	00d2      	lsls	r2, r2, #3
  310dd0:	58a1      	ldr	r1, [r4, r2]
  310dd2:	22a4      	movs	r2, #164
  310dd4:	6820      	ldr	r0, [r4, #0]
  310dd6:	0052      	lsls	r2, r2, #1
  310dd8:	588a      	ldr	r2, [r1, r2]
  310dda:	257d      	movs	r5, #125
  310ddc:	2100      	movs	r1, #0
  310dde:	23c4      	movs	r3, #196
  310de0:	005b      	lsls	r3, r3, #1
  310de2:	9100      	str	r1, [sp, #0]
  310de4:	9102      	str	r1, [sp, #8]
  310de6:	9501      	str	r5, [sp, #4]
  310de8:	58c5      	ldr	r5, [r0, r3]
  310dea:	2194      	movs	r1, #148
  310dec:	1c20      	adds	r0, r4, #0
  310dee:	2300      	movs	r3, #0
  310df0:	47a8      	blx	r5
  310df2:	b004      	add	sp, #16
  310df4:	bd70      	pop	{r4, r5, r6, pc}
  310df6:	5960      	ldr	r0, [r4, r5]
  310df8:	2380      	movs	r3, #128
  310dfa:	005b      	lsls	r3, r3, #1
  310dfc:	6802      	ldr	r2, [r0, #0]
  310dfe:	58d3      	ldr	r3, [r2, r3]
  310e00:	4798      	blx	r3
  310e02:	3001      	adds	r0, #1
  310e04:	d103      	bne.n	310e0e <_ZN9Character12getInVehicleER7Vehicle+0xca>
  310e06:	4b10      	ldr	r3, [pc, #64]	(310e48 <_ZN9Character12getInVehicleER7Vehicle+0x104>)
  310e08:	2201      	movs	r2, #1
  310e0a:	54e2      	strb	r2, [r4, r3]
  310e0c:	e7f1      	b.n	310df2 <_ZN9Character12getInVehicleER7Vehicle+0xae>
  310e0e:	f78e fa1d 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  310e12:	1c23      	adds	r3, r4, #0
  310e14:	332c      	adds	r3, #44
  310e16:	2296      	movs	r2, #150
  310e18:	9200      	str	r2, [sp, #0]
  310e1a:	1c19      	adds	r1, r3, #0
  310e1c:	2294      	movs	r2, #148
  310e1e:	f01f f80b 	bl	32fe38 <_ZNK16AnimationManager15switchAnimationERN4Data12AnimationSetEiRKS1_i>
  310e22:	5960      	ldr	r0, [r4, r5]
  310e24:	22a4      	movs	r2, #164
  310e26:	6821      	ldr	r1, [r4, #0]
  310e28:	0052      	lsls	r2, r2, #1
  310e2a:	5882      	ldr	r2, [r0, r2]
  310e2c:	23c4      	movs	r3, #196
  310e2e:	207d      	movs	r0, #125
  310e30:	9001      	str	r0, [sp, #4]
  310e32:	005b      	lsls	r3, r3, #1
  310e34:	9600      	str	r6, [sp, #0]
  310e36:	9602      	str	r6, [sp, #8]
  310e38:	58cd      	ldr	r5, [r1, r3]
  310e3a:	1c20      	adds	r0, r4, #0
  310e3c:	2194      	movs	r1, #148
  310e3e:	2300      	movs	r3, #0
  310e40:	47a8      	blx	r5
  310e42:	e7d6      	b.n	310df2 <_ZN9Character12getInVehicleER7Vehicle+0xae>
  310e44:	00000584 	.word	0x00000584
  310e48:	00000453 	.word	0x00000453
