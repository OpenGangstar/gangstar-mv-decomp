/* _ZN9Character18thrownOutOfVehicleEb
 * Character::thrownOutOfVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58107
 * Address: 0x00315be9  Size: 0x1d4
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58107
 * Status: analysis listing
 */

00315be8 <_ZN9Character18thrownOutOfVehicleEb>:
  315be8:	b5f0      	push	{r4, r5, r6, r7, lr}
  315bea:	4657      	mov	r7, sl
  315bec:	4646      	mov	r6, r8
  315bee:	b4c0      	push	{r6, r7}
  315bf0:	25ab      	movs	r5, #171
  315bf2:	00ed      	lsls	r5, r5, #3
  315bf4:	5943      	ldr	r3, [r0, r5]
  315bf6:	b099      	sub	sp, #100
  315bf8:	1c04      	adds	r4, r0, #0
  315bfa:	1c0e      	adds	r6, r1, #0
  315bfc:	2b00      	cmp	r3, #0
  315bfe:	d060      	beq.n	315cc2 <_ZN9Character18thrownOutOfVehicleEb+0xda>
  315c00:	4a6c      	ldr	r2, [pc, #432]	(315db4 <_ZN9Character18thrownOutOfVehicleEb+0x1cc>)
  315c02:	2380      	movs	r3, #128
  315c04:	025b      	lsls	r3, r3, #9
  315c06:	5881      	ldr	r1, [r0, r2]
  315c08:	430b      	orrs	r3, r1
  315c0a:	5083      	str	r3, [r0, r2]
  315c0c:	2100      	movs	r1, #0
  315c0e:	f7f6 fe83 	bl	30c918 <_ZN9Character18removeSubAnimationEi>
  315c12:	2e00      	cmp	r6, #0
  315c14:	d15a      	bne.n	315ccc <_ZN9Character18thrownOutOfVehicleEb+0xe4>
  315c16:	f789 fb19 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  315c1a:	1c21      	adds	r1, r4, #0
  315c1c:	312c      	adds	r1, #44
  315c1e:	2292      	movs	r2, #146
  315c20:	f01a f8ee 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  315c24:	2192      	movs	r1, #146
  315c26:	2800      	cmp	r0, #0
  315c28:	da00      	bge.n	315c2c <_ZN9Character18thrownOutOfVehicleEb+0x44>
  315c2a:	e0ad      	b.n	315d88 <_ZN9Character18thrownOutOfVehicleEb+0x1a0>
  315c2c:	2006      	movs	r0, #6
  315c2e:	6822      	ldr	r2, [r4, #0]
  315c30:	9000      	str	r0, [sp, #0]
  315c32:	207d      	movs	r0, #125
  315c34:	9001      	str	r0, [sp, #4]
  315c36:	23c4      	movs	r3, #196
  315c38:	2000      	movs	r0, #0
  315c3a:	005b      	lsls	r3, r3, #1
  315c3c:	9002      	str	r0, [sp, #8]
  315c3e:	58d5      	ldr	r5, [r2, r3]
  315c40:	22fe      	movs	r2, #254
  315c42:	1c20      	adds	r0, r4, #0
  315c44:	0592      	lsls	r2, r2, #22
  315c46:	2300      	movs	r3, #0
  315c48:	47a8      	blx	r5
  315c4a:	1c20      	adds	r0, r4, #0
  315c4c:	f7ff faea 	bl	315224 <_ZN9Character15reparentToWorldEv>
  315c50:	6920      	ldr	r0, [r4, #16]
  315c52:	ad04      	add	r5, sp, #16
  315c54:	26ab      	movs	r6, #171
  315c56:	6803      	ldr	r3, [r0, #0]
  315c58:	00f6      	lsls	r6, r6, #3
  315c5a:	af15      	add	r7, sp, #84
  315c5c:	6b9b      	ldr	r3, [r3, #56]
  315c5e:	4798      	blx	r3
  315c60:	1c01      	adds	r1, r0, #0
  315c62:	1c28      	adds	r0, r5, #0
  315c64:	f7fd feac 	bl	3139c0 <_ZN6glitch4core8CMatrix4IfEC1ERKS2_NS2_12eConstructorE.clone.2>
  315c68:	2240      	movs	r2, #64
  315c6a:	2300      	movs	r3, #0
  315c6c:	54ab      	strb	r3, [r5, r2]
  315c6e:	59a1      	ldr	r1, [r4, r6]
  315c70:	4698      	mov	r8, r3
  315c72:	1c38      	adds	r0, r7, #0
  315c74:	680b      	ldr	r3, [r1, #0]
  315c76:	4692      	mov	sl, r2
  315c78:	6ddb      	ldr	r3, [r3, #92]
  315c7a:	4798      	blx	r3
  315c7c:	68bb      	ldr	r3, [r7, #8]
  315c7e:	63ab      	str	r3, [r5, #56]
  315c80:	59a0      	ldr	r0, [r4, r6]
  315c82:	f788 fc4b 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  315c86:	2800      	cmp	r0, #0
  315c88:	d007      	beq.n	315c9a <_ZN9Character18thrownOutOfVehicleEb+0xb2>
  315c8a:	4643      	mov	r3, r8
  315c8c:	4652      	mov	r2, sl
  315c8e:	6ba8      	ldr	r0, [r5, #56]
  315c90:	54ab      	strb	r3, [r5, r2]
  315c92:	4949      	ldr	r1, [pc, #292]	(315db8 <_ZN9Character18thrownOutOfVehicleEb+0x1d0>)
  315c94:	f769 e9a2 	blx	27efdc <_stack+0x1fefdc>
  315c98:	63a8      	str	r0, [r5, #56]
  315c9a:	6920      	ldr	r0, [r4, #16]
  315c9c:	1c29      	adds	r1, r5, #0
  315c9e:	25ab      	movs	r5, #171
  315ca0:	6803      	ldr	r3, [r0, #0]
  315ca2:	00ed      	lsls	r5, r5, #3
  315ca4:	6bdb      	ldr	r3, [r3, #60]
  315ca6:	4798      	blx	r3
  315ca8:	5963      	ldr	r3, [r4, r5]
  315caa:	69a0      	ldr	r0, [r4, #24]
  315cac:	2200      	movs	r2, #0
  315cae:	6999      	ldr	r1, [r3, #24]
  315cb0:	2300      	movs	r3, #0
  315cb2:	f797 fc05 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  315cb6:	5960      	ldr	r0, [r4, r5]
  315cb8:	23a0      	movs	r3, #160
  315cba:	009b      	lsls	r3, r3, #2
  315cbc:	58c3      	ldr	r3, [r0, r3]
  315cbe:	429c      	cmp	r4, r3
  315cc0:	d03a      	beq.n	315d38 <_ZN9Character18thrownOutOfVehicleEb+0x150>
  315cc2:	b019      	add	sp, #100
  315cc4:	bc0c      	pop	{r2, r3}
  315cc6:	4690      	mov	r8, r2
  315cc8:	469a      	mov	sl, r3
  315cca:	bdf0      	pop	{r4, r5, r6, r7, pc}
  315ccc:	1c26      	adds	r6, r4, #0
  315cce:	362c      	adds	r6, #44
  315cd0:	f789 fabc 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  315cd4:	1c31      	adds	r1, r6, #0
  315cd6:	2291      	movs	r2, #145
  315cd8:	f01a f892 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  315cdc:	2191      	movs	r1, #145
  315cde:	2800      	cmp	r0, #0
  315ce0:	daa4      	bge.n	315c2c <_ZN9Character18thrownOutOfVehicleEb+0x44>
  315ce2:	5960      	ldr	r0, [r4, r5]
  315ce4:	239a      	movs	r3, #154
  315ce6:	005b      	lsls	r3, r3, #1
  315ce8:	6802      	ldr	r2, [r0, #0]
  315cea:	58d3      	ldr	r3, [r2, r3]
  315cec:	4798      	blx	r3
  315cee:	2800      	cmp	r0, #0
  315cf0:	d14d      	bne.n	315d8e <_ZN9Character18thrownOutOfVehicleEb+0x1a6>
  315cf2:	23ab      	movs	r3, #171
  315cf4:	00db      	lsls	r3, r3, #3
  315cf6:	58e2      	ldr	r2, [r4, r3]
  315cf8:	23a8      	movs	r3, #168
  315cfa:	005b      	lsls	r3, r3, #1
  315cfc:	58d1      	ldr	r1, [r2, r3]
  315cfe:	1c20      	adds	r0, r4, #0
  315d00:	6922      	ldr	r2, [r4, #16]
  315d02:	f7ff fdd5 	bl	3158b0 <_ZN9Character33reparentNodeAndInheritOrientationEPN6glitch5scene10ISceneNodeES3_>
  315d06:	1c20      	adds	r0, r4, #0
  315d08:	f7f6 fa2c 	bl	30c164 <_ZNK9Character13isInDeepWaterEv>
  315d0c:	2800      	cmp	r0, #0
  315d0e:	d02b      	beq.n	315d68 <_ZN9Character18thrownOutOfVehicleEb+0x180>
  315d10:	2106      	movs	r1, #6
  315d12:	6822      	ldr	r2, [r4, #0]
  315d14:	9100      	str	r1, [sp, #0]
  315d16:	217d      	movs	r1, #125
  315d18:	9101      	str	r1, [sp, #4]
  315d1a:	23c4      	movs	r3, #196
  315d1c:	2100      	movs	r1, #0
  315d1e:	005b      	lsls	r3, r3, #1
  315d20:	9102      	str	r1, [sp, #8]
  315d22:	58d5      	ldr	r5, [r2, r3]
  315d24:	22fe      	movs	r2, #254
  315d26:	1c20      	adds	r0, r4, #0
  315d28:	2186      	movs	r1, #134
  315d2a:	0592      	lsls	r2, r2, #22
  315d2c:	2300      	movs	r3, #0
  315d2e:	47a8      	blx	r5
  315d30:	1c20      	adds	r0, r4, #0
  315d32:	f7f9 facf 	bl	30f2d4 <_ZN9Character24finishThrownOutOfVehicleEv>
  315d36:	e788      	b.n	315c4a <_ZN9Character18thrownOutOfVehicleEb+0x62>
  315d38:	6962      	ldr	r2, [r4, #20]
  315d3a:	2a00      	cmp	r2, #0
  315d3c:	d009      	beq.n	315d52 <_ZN9Character18thrownOutOfVehicleEb+0x16a>
  315d3e:	238e      	movs	r3, #142
  315d40:	005b      	lsls	r3, r3, #1
  315d42:	58d3      	ldr	r3, [r2, r3]
  315d44:	07da      	lsls	r2, r3, #31
  315d46:	d504      	bpl.n	315d52 <_ZN9Character18thrownOutOfVehicleEb+0x16a>
  315d48:	2101      	movs	r1, #1
  315d4a:	4249      	negs	r1, r1
  315d4c:	f78b ffc0 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  315d50:	5960      	ldr	r0, [r4, r5]
  315d52:	6802      	ldr	r2, [r0, #0]
  315d54:	23f4      	movs	r3, #244
  315d56:	58d3      	ldr	r3, [r2, r3]
  315d58:	4798      	blx	r3
  315d5a:	23ab      	movs	r3, #171
  315d5c:	00db      	lsls	r3, r3, #3
  315d5e:	58e0      	ldr	r0, [r4, r3]
  315d60:	2100      	movs	r1, #0
  315d62:	f030 fc99 	bl	346698 <_ZN7Vehicle9setDriverEP9Character>
  315d66:	e7ac      	b.n	315cc2 <_ZN9Character18thrownOutOfVehicleEb+0xda>
  315d68:	6822      	ldr	r2, [r4, #0]
  315d6a:	2106      	movs	r1, #6
  315d6c:	9100      	str	r1, [sp, #0]
  315d6e:	23c4      	movs	r3, #196
  315d70:	217d      	movs	r1, #125
  315d72:	9101      	str	r1, [sp, #4]
  315d74:	9002      	str	r0, [sp, #8]
  315d76:	005b      	lsls	r3, r3, #1
  315d78:	58d5      	ldr	r5, [r2, r3]
  315d7a:	22fe      	movs	r2, #254
  315d7c:	1c20      	adds	r0, r4, #0
  315d7e:	2149      	movs	r1, #73
  315d80:	0592      	lsls	r2, r2, #22
  315d82:	2300      	movs	r3, #0
  315d84:	47a8      	blx	r5
  315d86:	e7d3      	b.n	315d30 <_ZN9Character18thrownOutOfVehicleEb+0x148>
  315d88:	5962      	ldr	r2, [r4, r5]
  315d8a:	23aa      	movs	r3, #170
  315d8c:	e7b5      	b.n	315cfa <_ZN9Character18thrownOutOfVehicleEb+0x112>
  315d8e:	f789 fa5d 	bl	29f24c <_ZN16AnimationManager11getInstanceEv>
  315d92:	1c07      	adds	r7, r0, #0
  315d94:	5960      	ldr	r0, [r4, r5]
  315d96:	f030 fbbb 	bl	346510 <_ZN7Vehicle21getLeftEjectAnimationEv>
  315d9a:	1c31      	adds	r1, r6, #0
  315d9c:	1c02      	adds	r2, r0, #0
  315d9e:	1c38      	adds	r0, r7, #0
  315da0:	f01a f82e 	bl	32fe00 <_ZNK16AnimationManager12getAnimationERKN4Data12AnimationSetEi>
  315da4:	2800      	cmp	r0, #0
  315da6:	dba4      	blt.n	315cf2 <_ZN9Character18thrownOutOfVehicleEb+0x10a>
  315da8:	5960      	ldr	r0, [r4, r5]
  315daa:	f030 fbb1 	bl	346510 <_ZN7Vehicle21getLeftEjectAnimationEv>
  315dae:	1e01      	subs	r1, r0, #0
  315db0:	db9f      	blt.n	315cf2 <_ZN9Character18thrownOutOfVehicleEb+0x10a>
  315db2:	e73b      	b.n	315c2c <_ZN9Character18thrownOutOfVehicleEb+0x44>
  315db4:	00000584 	.word	0x00000584
  315db8:	42480000 	.word	0x42480000
