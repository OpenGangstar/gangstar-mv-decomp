/* _ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE
 * CLowResCitySceneManager::drawAllLowRes(glitch::scene::CSceneManager*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60886
 * Address: 0x002d8cd1  Size: 0x170
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CLowResCitySceneManager
 * Source file candidate: CCustomSceneManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60886
 * Status: analysis listing
 */

002d8cd0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE>:
  2d8cd0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2d8cd2:	4657      	mov	r7, sl
  2d8cd4:	4646      	mov	r6, r8
  2d8cd6:	b4c0      	push	{r6, r7}
  2d8cd8:	22a4      	movs	r2, #164
  2d8cda:	0092      	lsls	r2, r2, #2
  2d8cdc:	2401      	movs	r4, #1
  2d8cde:	5484      	strb	r4, [r0, r2]
  2d8ce0:	22a5      	movs	r2, #165
  2d8ce2:	0092      	lsls	r2, r2, #2
  2d8ce4:	1c0e      	adds	r6, r1, #0
  2d8ce6:	2100      	movs	r1, #0
  2d8ce8:	5081      	str	r1, [r0, r2]
  2d8cea:	4a52      	ldr	r2, [pc, #328]	(2d8e34 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x164>)
  2d8cec:	4b52      	ldr	r3, [pc, #328]	(2d8e38 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x168>)
  2d8cee:	1c05      	adds	r5, r0, #0
  2d8cf0:	5481      	strb	r1, [r0, r2]
  2d8cf2:	4a52      	ldr	r2, [pc, #328]	(2d8e3c <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x16c>)
  2d8cf4:	447b      	add	r3, pc
  2d8cf6:	589b      	ldr	r3, [r3, r2]
  2d8cf8:	781b      	ldrb	r3, [r3, #0]
  2d8cfa:	2b00      	cmp	r3, #0
  2d8cfc:	d103      	bne.n	2d8d06 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x36>
  2d8cfe:	bc0c      	pop	{r2, r3}
  2d8d00:	4690      	mov	r8, r2
  2d8d02:	469a      	mov	sl, r3
  2d8d04:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2d8d06:	f7fd ff6b 	bl	2d6be0 <_Z17GetLowResFarPlanev>
  2d8d0a:	1c01      	adds	r1, r0, #0
  2d8d0c:	1c28      	adds	r0, r5, #0
  2d8d0e:	f7fd ffc7 	bl	2d6ca0 <_ZN23CLowResCitySceneManager12setNearPlaneEf>
  2d8d12:	6968      	ldr	r0, [r5, #20]
  2d8d14:	2388      	movs	r3, #136
  2d8d16:	58c3      	ldr	r3, [r0, r3]
  2d8d18:	0a1b      	lsrs	r3, r3, #8
  2d8d1a:	4023      	ands	r3, r4
  2d8d1c:	4698      	mov	r8, r3
  2d8d1e:	d000      	beq.n	2d8d22 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x52>
  2d8d20:	e080      	b.n	2d8e24 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x154>
  2d8d22:	23e4      	movs	r3, #228
  2d8d24:	58f4      	ldr	r4, [r6, r3]
  2d8d26:	2c00      	cmp	r4, #0
  2d8d28:	d069      	beq.n	2d8dfe <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x12e>
  2d8d2a:	6823      	ldr	r3, [r4, #0]
  2d8d2c:	2100      	movs	r1, #0
  2d8d2e:	1c30      	adds	r0, r6, #0
  2d8d30:	3b0c      	subs	r3, #12
  2d8d32:	681b      	ldr	r3, [r3, #0]
  2d8d34:	18e3      	adds	r3, r4, r3
  2d8d36:	685a      	ldr	r2, [r3, #4]
  2d8d38:	3201      	adds	r2, #1
  2d8d3a:	605a      	str	r2, [r3, #4]
  2d8d3c:	f101 fe9e 	bl	3daa7c <_ZN6glitch5scene13CSceneManager15setActiveCameraEPNS0_16ICameraSceneNodeE>
  2d8d40:	6822      	ldr	r2, [r4, #0]
  2d8d42:	238e      	movs	r3, #142
  2d8d44:	005b      	lsls	r3, r3, #1
  2d8d46:	58d3      	ldr	r3, [r2, r3]
  2d8d48:	1c20      	adds	r0, r4, #0
  2d8d4a:	4798      	blx	r3
  2d8d4c:	6822      	ldr	r2, [r4, #0]
  2d8d4e:	2390      	movs	r3, #144
  2d8d50:	005b      	lsls	r3, r3, #1
  2d8d52:	58d3      	ldr	r3, [r2, r3]
  2d8d54:	4682      	mov	sl, r0
  2d8d56:	1c20      	adds	r0, r4, #0
  2d8d58:	4798      	blx	r3
  2d8d5a:	6822      	ldr	r2, [r4, #0]
  2d8d5c:	2398      	movs	r3, #152
  2d8d5e:	1c07      	adds	r7, r0, #0
  2d8d60:	005b      	lsls	r3, r3, #1
  2d8d62:	58d3      	ldr	r3, [r2, r3]
  2d8d64:	1c20      	adds	r0, r4, #0
  2d8d66:	1c39      	adds	r1, r7, #0
  2d8d68:	4798      	blx	r3
  2d8d6a:	6820      	ldr	r0, [r4, #0]
  2d8d6c:	239a      	movs	r3, #154
  2d8d6e:	22ad      	movs	r2, #173
  2d8d70:	0092      	lsls	r2, r2, #2
  2d8d72:	005b      	lsls	r3, r3, #1
  2d8d74:	58a9      	ldr	r1, [r5, r2]
  2d8d76:	58c3      	ldr	r3, [r0, r3]
  2d8d78:	1c20      	adds	r0, r4, #0
  2d8d7a:	4798      	blx	r3
  2d8d7c:	6823      	ldr	r3, [r4, #0]
  2d8d7e:	1c20      	adds	r0, r4, #0
  2d8d80:	691b      	ldr	r3, [r3, #16]
  2d8d82:	4798      	blx	r3
  2d8d84:	6823      	ldr	r3, [r4, #0]
  2d8d86:	1c20      	adds	r0, r4, #0
  2d8d88:	2100      	movs	r1, #0
  2d8d8a:	69db      	ldr	r3, [r3, #28]
  2d8d8c:	4798      	blx	r3
  2d8d8e:	1c28      	adds	r0, r5, #0
  2d8d90:	1c21      	adds	r1, r4, #0
  2d8d92:	f101 fe73 	bl	3daa7c <_ZN6glitch5scene13CSceneManager15setActiveCameraEPNS0_16ICameraSceneNodeE>
  2d8d96:	23a4      	movs	r3, #164
  2d8d98:	009b      	lsls	r3, r3, #2
  2d8d9a:	5ceb      	ldrb	r3, [r5, r3]
  2d8d9c:	2b00      	cmp	r3, #0
  2d8d9e:	d13b      	bne.n	2d8e18 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x148>
  2d8da0:	6fa8      	ldr	r0, [r5, #120]
  2d8da2:	6fe9      	ldr	r1, [r5, #124]
  2d8da4:	1a09      	subs	r1, r1, r0
  2d8da6:	1109      	asrs	r1, r1, #4
  2d8da8:	2901      	cmp	r1, #1
  2d8daa:	d901      	bls.n	2d8db0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0xe0>
  2d8dac:	f7ff fb44 	bl	2d8438 <_ZN6glitch4core8heapsortINS_5scene13CSceneManager17SDefaultNodeEntryEEEvPT_i>
  2d8db0:	1c29      	adds	r1, r5, #0
  2d8db2:	3178      	adds	r1, #120
  2d8db4:	1c28      	adds	r0, r5, #0
  2d8db6:	2201      	movs	r2, #1
  2d8db8:	f7ff fe0c 	bl	2d89d4 <_ZN6glitch5scene13CSceneManager22renderListAutoBatchingINS1_17SDefaultNodeEntryEEEvNS0_24E_SCENE_NODE_RENDER_PASSERSt6vectorIT_NS_4core10SAllocatorIS6_LNS_6memory13E_MEMORY_HINTE0EEEEbb.clone.1>
  2d8dbc:	6822      	ldr	r2, [r4, #0]
  2d8dbe:	2398      	movs	r3, #152
  2d8dc0:	005b      	lsls	r3, r3, #1
  2d8dc2:	58d3      	ldr	r3, [r2, r3]
  2d8dc4:	1c20      	adds	r0, r4, #0
  2d8dc6:	4651      	mov	r1, sl
  2d8dc8:	4798      	blx	r3
  2d8dca:	6822      	ldr	r2, [r4, #0]
  2d8dcc:	239a      	movs	r3, #154
  2d8dce:	005b      	lsls	r3, r3, #1
  2d8dd0:	58d3      	ldr	r3, [r2, r3]
  2d8dd2:	1c39      	adds	r1, r7, #0
  2d8dd4:	1c20      	adds	r0, r4, #0
  2d8dd6:	4798      	blx	r3
  2d8dd8:	6823      	ldr	r3, [r4, #0]
  2d8dda:	1c20      	adds	r0, r4, #0
  2d8ddc:	691b      	ldr	r3, [r3, #16]
  2d8dde:	4798      	blx	r3
  2d8de0:	6823      	ldr	r3, [r4, #0]
  2d8de2:	1c20      	adds	r0, r4, #0
  2d8de4:	2100      	movs	r1, #0
  2d8de6:	69db      	ldr	r3, [r3, #28]
  2d8de8:	4798      	blx	r3
  2d8dea:	1c30      	adds	r0, r6, #0
  2d8dec:	1c21      	adds	r1, r4, #0
  2d8dee:	f101 fe45 	bl	3daa7c <_ZN6glitch5scene13CSceneManager15setActiveCameraEPNS0_16ICameraSceneNodeE>
  2d8df2:	6823      	ldr	r3, [r4, #0]
  2d8df4:	3b0c      	subs	r3, #12
  2d8df6:	6818      	ldr	r0, [r3, #0]
  2d8df8:	1820      	adds	r0, r4, r0
  2d8dfa:	f7a9 f977 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2d8dfe:	4643      	mov	r3, r8
  2d8e00:	2b00      	cmp	r3, #0
  2d8e02:	d100      	bne.n	2d8e06 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x136>
  2d8e04:	e77b      	b.n	2d8cfe <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x2e>
  2d8e06:	6968      	ldr	r0, [r5, #20]
  2d8e08:	2380      	movs	r3, #128
  2d8e0a:	2180      	movs	r1, #128
  2d8e0c:	6802      	ldr	r2, [r0, #0]
  2d8e0e:	0049      	lsls	r1, r1, #1
  2d8e10:	58d3      	ldr	r3, [r2, r3]
  2d8e12:	2201      	movs	r2, #1
  2d8e14:	4798      	blx	r3
  2d8e16:	e772      	b.n	2d8cfe <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x2e>
  2d8e18:	682b      	ldr	r3, [r5, #0]
  2d8e1a:	1c28      	adds	r0, r5, #0
  2d8e1c:	2100      	movs	r1, #0
  2d8e1e:	6a9b      	ldr	r3, [r3, #40]
  2d8e20:	4798      	blx	r3
  2d8e22:	e7bd      	b.n	2d8da0 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0xd0>
  2d8e24:	6802      	ldr	r2, [r0, #0]
  2d8e26:	2380      	movs	r3, #128
  2d8e28:	2180      	movs	r1, #128
  2d8e2a:	58d3      	ldr	r3, [r2, r3]
  2d8e2c:	0049      	lsls	r1, r1, #1
  2d8e2e:	2200      	movs	r2, #0
  2d8e30:	4798      	blx	r3
  2d8e32:	e776      	b.n	2d8d22 <_ZN23CLowResCitySceneManager13drawAllLowResEPN6glitch5scene13CSceneManagerE+0x52>
  2d8e34:	00000289 	.word	0x00000289
  2d8e38:	0039ae90 	.word	0x0039ae90
  2d8e3c:	00001218 	.word	0x00001218
