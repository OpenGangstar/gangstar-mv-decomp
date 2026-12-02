/* _ZN9GS3DStuff18IsAllStreamingDoneEv
 * GS3DStuff::IsAllStreamingDone()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66404
 * Address: 0x00290db1  Size: 0x8c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66404
 * Status: analysis listing
 */

00290db0 <_ZN9GS3DStuff18IsAllStreamingDoneEv>:
  290db0:	b570      	push	{r4, r5, r6, lr}
  290db2:	f050 fd15 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  290db6:	f050 fb3f 	bl	2e1438 <_ZN21CStreamTextureManager19getTexturesToStreamEv>
  290dba:	6801      	ldr	r1, [r0, #0]
  290dbc:	6840      	ldr	r0, [r0, #4]
  290dbe:	4c1c      	ldr	r4, [pc, #112]	(290e30 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x80>)
  290dc0:	1a40      	subs	r0, r0, r1
  290dc2:	1080      	asrs	r0, r0, #2
  290dc4:	447c      	add	r4, pc
  290dc6:	2800      	cmp	r0, #0
  290dc8:	d00d      	beq.n	290de6 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x36>
  290dca:	680b      	ldr	r3, [r1, #0]
  290dcc:	6bda      	ldr	r2, [r3, #60]
  290dce:	2300      	movs	r3, #0
  290dd0:	2a01      	cmp	r2, #1
  290dd2:	d005      	beq.n	290de0 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x30>
  290dd4:	e024      	b.n	290e20 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x70>
  290dd6:	009a      	lsls	r2, r3, #2
  290dd8:	5852      	ldr	r2, [r2, r1]
  290dda:	6bd2      	ldr	r2, [r2, #60]
  290ddc:	2a01      	cmp	r2, #1
  290dde:	d11f      	bne.n	290e20 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x70>
  290de0:	3301      	adds	r3, #1
  290de2:	4283      	cmp	r3, r0
  290de4:	d3f7      	bcc.n	290dd6 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x26>
  290de6:	4b13      	ldr	r3, [pc, #76]	(290e34 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x84>)
  290de8:	58e5      	ldr	r5, [r4, r3]
  290dea:	1c28      	adds	r0, r5, #0
  290dec:	f27f fed6 	bl	510b9c <_ZN3glf5Mutex4LockEv>
  290df0:	4b11      	ldr	r3, [pc, #68]	(290e38 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x88>)
  290df2:	58e3      	ldr	r3, [r4, r3]
  290df4:	681a      	ldr	r2, [r3, #0]
  290df6:	6899      	ldr	r1, [r3, #8]
  290df8:	691c      	ldr	r4, [r3, #16]
  290dfa:	68d8      	ldr	r0, [r3, #12]
  290dfc:	1a89      	subs	r1, r1, r2
  290dfe:	695a      	ldr	r2, [r3, #20]
  290e00:	1089      	asrs	r1, r1, #2
  290e02:	1aa2      	subs	r2, r4, r2
  290e04:	1092      	asrs	r2, r2, #2
  290e06:	1889      	adds	r1, r1, r2
  290e08:	69da      	ldr	r2, [r3, #28]
  290e0a:	3a04      	subs	r2, #4
  290e0c:	1a12      	subs	r2, r2, r0
  290e0e:	00d2      	lsls	r2, r2, #3
  290e10:	188b      	adds	r3, r1, r2
  290e12:	2b00      	cmp	r3, #0
  290e14:	d006      	beq.n	290e24 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x74>
  290e16:	1c28      	adds	r0, r5, #0
  290e18:	f27f feb2 	bl	510b80 <_ZN3glf5Mutex6UnlockEv>
  290e1c:	2000      	movs	r0, #0
  290e1e:	e000      	b.n	290e22 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x72>
  290e20:	2000      	movs	r0, #0
  290e22:	bd70      	pop	{r4, r5, r6, pc}
  290e24:	1c28      	adds	r0, r5, #0
  290e26:	f27f feab 	bl	510b80 <_ZN3glf5Mutex6UnlockEv>
  290e2a:	2001      	movs	r0, #1
  290e2c:	e7f9      	b.n	290e22 <_ZN9GS3DStuff18IsAllStreamingDoneEv+0x72>
  290e2e:	46c0      	nop			(mov r8, r8)
  290e30:	003e2dc0 	.word	0x003e2dc0
  290e34:	00001cfc 	.word	0x00001cfc
  290e38:	0000293c 	.word	0x0000293c
