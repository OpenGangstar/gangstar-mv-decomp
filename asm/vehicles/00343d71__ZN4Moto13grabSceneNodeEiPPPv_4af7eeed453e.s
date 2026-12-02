/* _ZN4Moto13grabSceneNodeEiPPPv
 * Moto::grabSceneNode(int, void***)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57484
 * Address: 0x00343d71  Size: 0x130
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Moto
 * Source file candidate: Moto.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57484
 * Status: analysis listing
 */

00343d70 <_ZN4Moto13grabSceneNodeEiPPPv>:
  343d70:	b5f0      	push	{r4, r5, r6, r7, lr}
  343d72:	465f      	mov	r7, fp
  343d74:	4656      	mov	r6, sl
  343d76:	464d      	mov	r5, r9
  343d78:	4644      	mov	r4, r8
  343d7a:	b4f0      	push	{r4, r5, r6, r7}
  343d7c:	b08d      	sub	sp, #52
  343d7e:	1c04      	adds	r4, r0, #0
  343d80:	2900      	cmp	r1, #0
  343d82:	d100      	bne.n	343d86 <_ZN4Moto13grabSceneNodeEiPPPv+0x16>
  343d84:	2115      	movs	r1, #21
  343d86:	aa0b      	add	r2, sp, #44
  343d88:	1c20      	adds	r0, r4, #0
  343d8a:	f007 ff8f 	bl	34bcac <_ZN7Vehicle13grabSceneNodeEiPPPv>
  343d8e:	990b      	ldr	r1, [sp, #44]
  343d90:	9003      	str	r0, [sp, #12]
  343d92:	2388      	movs	r3, #136
  343d94:	6c49      	ldr	r1, [r1, #68]
  343d96:	58e2      	ldr	r2, [r4, r3]
  343d98:	6011      	str	r1, [r2, #0]
  343d9a:	9a0b      	ldr	r2, [sp, #44]
  343d9c:	58e3      	ldr	r3, [r4, r3]
  343d9e:	6c92      	ldr	r2, [r2, #72]
  343da0:	649a      	str	r2, [r3, #72]
  343da2:	9b0b      	ldr	r3, [sp, #44]
  343da4:	4a3d      	ldr	r2, [pc, #244]	(343e9c <_ZN4Moto13grabSceneNodeEiPPPv+0x12c>)
  343da6:	6cd9      	ldr	r1, [r3, #76]
  343da8:	50a1      	str	r1, [r4, r2]
  343daa:	6d1b      	ldr	r3, [r3, #80]
  343dac:	3230      	adds	r2, #48
  343dae:	50a3      	str	r3, [r4, r2]
  343db0:	2384      	movs	r3, #132
  343db2:	58e3      	ldr	r3, [r4, r3]
  343db4:	2b00      	cmp	r3, #0
  343db6:	dd5e      	ble.n	343e76 <_ZN4Moto13grabSceneNodeEiPPPv+0x106>
  343db8:	ab08      	add	r3, sp, #32
  343dba:	4698      	mov	r8, r3
  343dbc:	466b      	mov	r3, sp
  343dbe:	2500      	movs	r5, #0
  343dc0:	3314      	adds	r3, #20
  343dc2:	46aa      	mov	sl, r5
  343dc4:	9302      	str	r3, [sp, #8]
  343dc6:	2688      	movs	r6, #136
  343dc8:	4693      	mov	fp, r2
  343dca:	59a7      	ldr	r7, [r4, r6]
  343dcc:	f76f fdac 	bl	2b3928 <_ZN16SceneNodeManager11getInstanceEv>
  343dd0:	465a      	mov	r2, fp
  343dd2:	58a1      	ldr	r1, [r4, r2]
  343dd4:	2300      	movs	r3, #0
  343dd6:	2200      	movs	r2, #0
  343dd8:	9300      	str	r3, [sp, #0]
  343dda:	f770 f8c1 	bl	2b3f60 <_ZN16SceneNodeManager4grabEiP11LevelObjectiPPPv>
  343dde:	197f      	adds	r7, r7, r5
  343de0:	6078      	str	r0, [r7, #4]
  343de2:	59a3      	ldr	r3, [r4, r6]
  343de4:	2100      	movs	r1, #0
  343de6:	195b      	adds	r3, r3, r5
  343de8:	6858      	ldr	r0, [r3, #4]
  343dea:	6803      	ldr	r3, [r0, #0]
  343dec:	6c9b      	ldr	r3, [r3, #72]
  343dee:	4798      	blx	r3
  343df0:	59a3      	ldr	r3, [r4, r6]
  343df2:	195b      	adds	r3, r3, r5
  343df4:	6858      	ldr	r0, [r3, #4]
  343df6:	f0a5 fb7d 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  343dfa:	6803      	ldr	r3, [r0, #0]
  343dfc:	6898      	ldr	r0, [r3, #8]
  343dfe:	6803      	ldr	r3, [r0, #0]
  343e00:	6c5b      	ldr	r3, [r3, #68]
  343e02:	4798      	blx	r3
  343e04:	2800      	cmp	r0, #0
  343e06:	d003      	beq.n	343e10 <_ZN4Moto13grabSceneNodeEiPPPv+0xa0>
  343e08:	6803      	ldr	r3, [r0, #0]
  343e0a:	2100      	movs	r1, #0
  343e0c:	6c1b      	ldr	r3, [r3, #64]
  343e0e:	4798      	blx	r3
  343e10:	59a3      	ldr	r3, [r4, r6]
  343e12:	195b      	adds	r3, r3, r5
  343e14:	6818      	ldr	r0, [r3, #0]
  343e16:	6859      	ldr	r1, [r3, #4]
  343e18:	6802      	ldr	r2, [r0, #0]
  343e1a:	6dd3      	ldr	r3, [r2, #92]
  343e1c:	4798      	blx	r3
  343e1e:	59a3      	ldr	r3, [r4, r6]
  343e20:	22a4      	movs	r2, #164
  343e22:	195b      	adds	r3, r3, r5
  343e24:	685f      	ldr	r7, [r3, #4]
  343e26:	683b      	ldr	r3, [r7, #0]
  343e28:	589b      	ldr	r3, [r3, r2]
  343e2a:	4699      	mov	r9, r3
  343e2c:	23fc      	movs	r3, #252
  343e2e:	58e0      	ldr	r0, [r4, r3]
  343e30:	0840      	lsrs	r0, r0, #1
  343e32:	f73a ecf6 	blx	27e820 <_stack+0x1fe820>
  343e36:	2280      	movs	r2, #128
  343e38:	0612      	lsls	r2, r2, #24
  343e3a:	4643      	mov	r3, r8
  343e3c:	1880      	adds	r0, r0, r2
  343e3e:	2200      	movs	r2, #0
  343e40:	601a      	str	r2, [r3, #0]
  343e42:	605a      	str	r2, [r3, #4]
  343e44:	6098      	str	r0, [r3, #8]
  343e46:	4641      	mov	r1, r8
  343e48:	1c38      	adds	r0, r7, #0
  343e4a:	47c8      	blx	r9
  343e4c:	59a3      	ldr	r3, [r4, r6]
  343e4e:	22b8      	movs	r2, #184
  343e50:	2100      	movs	r1, #0
  343e52:	195b      	adds	r3, r3, r5
  343e54:	6858      	ldr	r0, [r3, #4]
  343e56:	6803      	ldr	r3, [r0, #0]
  343e58:	589b      	ldr	r3, [r3, r2]
  343e5a:	4798      	blx	r3
  343e5c:	59a3      	ldr	r3, [r4, r6]
  343e5e:	9802      	ldr	r0, [sp, #8]
  343e60:	195b      	adds	r3, r3, r5
  343e62:	6859      	ldr	r1, [r3, #4]
  343e64:	f0a5 fb9c 	bl	3e95a0 <_ZNK6glitch5scene10ISceneNode19getAbsolutePositionEv>
  343e68:	2301      	movs	r3, #1
  343e6a:	2284      	movs	r2, #132
  343e6c:	449a      	add	sl, r3
  343e6e:	58a3      	ldr	r3, [r4, r2]
  343e70:	3548      	adds	r5, #72
  343e72:	4553      	cmp	r3, sl
  343e74:	dca9      	bgt.n	343dca <_ZN4Moto13grabSceneNodeEiPPPv+0x5a>
  343e76:	1c20      	adds	r0, r4, #0
  343e78:	2101      	movs	r1, #1
  343e7a:	f002 fb03 	bl	346484 <_ZN7Vehicle21enableBackfaceCullingEb>
  343e7e:	88a3      	ldrh	r3, [r4, #4]
  343e80:	07da      	lsls	r2, r3, #31
  343e82:	d502      	bpl.n	343e8a <_ZN4Moto13grabSceneNodeEiPPPv+0x11a>
  343e84:	1c20      	adds	r0, r4, #0
  343e86:	f007 fb69 	bl	34b55c <_ZN7Vehicle10CreateBodyEv>
  343e8a:	9803      	ldr	r0, [sp, #12]
  343e8c:	b00d      	add	sp, #52
  343e8e:	bc3c      	pop	{r2, r3, r4, r5}
  343e90:	4690      	mov	r8, r2
  343e92:	4699      	mov	r9, r3
  343e94:	46a2      	mov	sl, r4
  343e96:	46ab      	mov	fp, r5
  343e98:	bdf0      	pop	{r4, r5, r6, r7, pc}
  343e9a:	46c0      	nop			(mov r8, r8)
  343e9c:	00000424 	.word	0x00000424
