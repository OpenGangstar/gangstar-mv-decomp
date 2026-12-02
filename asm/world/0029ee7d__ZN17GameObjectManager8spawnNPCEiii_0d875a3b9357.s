/* _ZN17GameObjectManager8spawnNPCEiii
 * GameObjectManager::spawnNPC(int, int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67566
 * Address: 0x0029ee7d  Size: 0x11e
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:GameObjectManager
 * Source file candidate: GameObjectManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67566
 * Status: analysis listing
 */

0029ee7c <_ZN17GameObjectManager8spawnNPCEiii>:
  29ee7c:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  29ee7e:	1c05      	adds	r5, r0, #0
  29ee80:	1c0c      	adds	r4, r1, #0
  29ee82:	1c16      	adds	r6, r2, #0
  29ee84:	1c1f      	adds	r7, r3, #0
  29ee86:	1c4b      	adds	r3, r1, #1
  29ee88:	d004      	beq.n	29ee94 <_ZN17GameObjectManager8spawnNPCEiii+0x18>
  29ee8a:	1c28      	adds	r0, r5, #0
  29ee8c:	1c21      	adds	r1, r4, #0
  29ee8e:	f7ff ffdf 	bl	29ee50 <_ZN17GameObjectManager15SpawnGameObjectEi>
  29ee92:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  29ee94:	1c53      	adds	r3, r2, #1
  29ee96:	d05a      	beq.n	29ef4e <_ZN17GameObjectManager8spawnNPCEiii+0xd2>
  29ee98:	1c7b      	adds	r3, r7, #1
  29ee9a:	d051      	beq.n	29ef40 <_ZN17GameObjectManager8spawnNPCEiii+0xc4>
  29ee9c:	f7e0 e994 	blx	27f1c8 <_stack+0x1ff1c8>
  29eea0:	2164      	movs	r1, #100
  29eea2:	f7df ef46 	blx	27ed30 <_stack+0x1fed30>
  29eea6:	2e00      	cmp	r6, #0
  29eea8:	d118      	bne.n	29eedc <_ZN17GameObjectManager8spawnNPCEiii+0x60>
  29eeaa:	2f46      	cmp	r7, #70
  29eeac:	dc27      	bgt.n	29eefe <_ZN17GameObjectManager8spawnNPCEiii+0x82>
  29eeae:	291d      	cmp	r1, #29
  29eeb0:	d95d      	bls.n	29ef6e <_ZN17GameObjectManager8spawnNPCEiii+0xf2>
  29eeb2:	1c0b      	adds	r3, r1, #0
  29eeb4:	3b1e      	subs	r3, #30
  29eeb6:	2b09      	cmp	r3, #9
  29eeb8:	d955      	bls.n	29ef66 <_ZN17GameObjectManager8spawnNPCEiii+0xea>
  29eeba:	1c0b      	adds	r3, r1, #0
  29eebc:	3b28      	subs	r3, #40
  29eebe:	2b09      	cmp	r3, #9
  29eec0:	d95b      	bls.n	29ef7a <_ZN17GameObjectManager8spawnNPCEiii+0xfe>
  29eec2:	1c0b      	adds	r3, r1, #0
  29eec4:	3b32      	subs	r3, #50
  29eec6:	2b09      	cmp	r3, #9
  29eec8:	d95b      	bls.n	29ef82 <_ZN17GameObjectManager8spawnNPCEiii+0x106>
  29eeca:	1c0b      	adds	r3, r1, #0
  29eecc:	3b3c      	subs	r3, #60
  29eece:	2b09      	cmp	r3, #9
  29eed0:	d95b      	bls.n	29ef8a <_ZN17GameObjectManager8spawnNPCEiii+0x10e>
  29eed2:	3946      	subs	r1, #70
  29eed4:	291d      	cmp	r1, #29
  29eed6:	d8d8      	bhi.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29eed8:	24fc      	movs	r4, #252
  29eeda:	e7d6      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29eedc:	2f46      	cmp	r7, #70
  29eede:	dd2d      	ble.n	29ef3c <_ZN17GameObjectManager8spawnNPCEiii+0xc0>
  29eee0:	2922      	cmp	r1, #34
  29eee2:	d942      	bls.n	29ef6a <_ZN17GameObjectManager8spawnNPCEiii+0xee>
  29eee4:	1c0b      	adds	r3, r1, #0
  29eee6:	3b23      	subs	r3, #35
  29eee8:	2b22      	cmp	r3, #34
  29eeea:	d938      	bls.n	29ef5e <_ZN17GameObjectManager8spawnNPCEiii+0xe2>
  29eeec:	1c0b      	adds	r3, r1, #0
  29eeee:	3b46      	subs	r3, #70
  29eef0:	2b0e      	cmp	r3, #14
  29eef2:	d940      	bls.n	29ef76 <_ZN17GameObjectManager8spawnNPCEiii+0xfa>
  29eef4:	3955      	subs	r1, #85
  29eef6:	290e      	cmp	r1, #14
  29eef8:	d8c7      	bhi.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29eefa:	2499      	movs	r4, #153
  29eefc:	e7c5      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29eefe:	290e      	cmp	r1, #14
  29ef00:	d937      	bls.n	29ef72 <_ZN17GameObjectManager8spawnNPCEiii+0xf6>
  29ef02:	1c0b      	adds	r3, r1, #0
  29ef04:	3b0f      	subs	r3, #15
  29ef06:	2b11      	cmp	r3, #17
  29ef08:	d92b      	bls.n	29ef62 <_ZN17GameObjectManager8spawnNPCEiii+0xe6>
  29ef0a:	1c0b      	adds	r3, r1, #0
  29ef0c:	3b21      	subs	r3, #33
  29ef0e:	2b0a      	cmp	r3, #10
  29ef10:	d935      	bls.n	29ef7e <_ZN17GameObjectManager8spawnNPCEiii+0x102>
  29ef12:	1c0b      	adds	r3, r1, #0
  29ef14:	3b2c      	subs	r3, #44
  29ef16:	2b0a      	cmp	r3, #10
  29ef18:	d935      	bls.n	29ef86 <_ZN17GameObjectManager8spawnNPCEiii+0x10a>
  29ef1a:	1c0b      	adds	r3, r1, #0
  29ef1c:	3b37      	subs	r3, #55
  29ef1e:	2b0a      	cmp	r3, #10
  29ef20:	d935      	bls.n	29ef8e <_ZN17GameObjectManager8spawnNPCEiii+0x112>
  29ef22:	1c0b      	adds	r3, r1, #0
  29ef24:	3b42      	subs	r3, #66
  29ef26:	2b0a      	cmp	r3, #10
  29ef28:	d933      	bls.n	29ef92 <_ZN17GameObjectManager8spawnNPCEiii+0x116>
  29ef2a:	1c0b      	adds	r3, r1, #0
  29ef2c:	3b4d      	subs	r3, #77
  29ef2e:	2b0a      	cmp	r3, #10
  29ef30:	d931      	bls.n	29ef96 <_ZN17GameObjectManager8spawnNPCEiii+0x11a>
  29ef32:	3958      	subs	r1, #88
  29ef34:	290b      	cmp	r1, #11
  29ef36:	d8a8      	bhi.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef38:	246f      	movs	r4, #111
  29ef3a:	e7a6      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef3c:	24a6      	movs	r4, #166
  29ef3e:	e7a4      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef40:	f7e0 e942 	blx	27f1c8 <_stack+0x1ff1c8>
  29ef44:	2164      	movs	r1, #100
  29ef46:	f7df eef4 	blx	27ed30 <_stack+0x1fed30>
  29ef4a:	1c0f      	adds	r7, r1, #0
  29ef4c:	e7a6      	b.n	29ee9c <_ZN17GameObjectManager8spawnNPCEiii+0x20>
  29ef4e:	f7e0 e93c 	blx	27f1c8 <_stack+0x1ff1c8>
  29ef52:	0fc3      	lsrs	r3, r0, #31
  29ef54:	18c6      	adds	r6, r0, r3
  29ef56:	2201      	movs	r2, #1
  29ef58:	4016      	ands	r6, r2
  29ef5a:	1af6      	subs	r6, r6, r3
  29ef5c:	e79c      	b.n	29ee98 <_ZN17GameObjectManager8spawnNPCEiii+0x1c>
  29ef5e:	246c      	movs	r4, #108
  29ef60:	e793      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef62:	2469      	movs	r4, #105
  29ef64:	e791      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef66:	24e9      	movs	r4, #233
  29ef68:	e78f      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef6a:	246b      	movs	r4, #107
  29ef6c:	e78d      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef6e:	24a5      	movs	r4, #165
  29ef70:	e78b      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef72:	2468      	movs	r4, #104
  29ef74:	e789      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef76:	2498      	movs	r4, #152
  29ef78:	e787      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef7a:	24ea      	movs	r4, #234
  29ef7c:	e785      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef7e:	2465      	movs	r4, #101
  29ef80:	e783      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef82:	24eb      	movs	r4, #235
  29ef84:	e781      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef86:	2466      	movs	r4, #102
  29ef88:	e77f      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef8a:	24ec      	movs	r4, #236
  29ef8c:	e77d      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef8e:	2467      	movs	r4, #103
  29ef90:	e77b      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef92:	246d      	movs	r4, #109
  29ef94:	e779      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
  29ef96:	246e      	movs	r4, #110
  29ef98:	e777      	b.n	29ee8a <_ZN17GameObjectManager8spawnNPCEiii+0xe>
