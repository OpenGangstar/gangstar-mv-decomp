/* _ZN9GS3DStuff15streamingUpdateEi
 * GS3DStuff::streamingUpdate(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70101
 * Address: 0x00290e3d  Size: 0x110
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70101
 * Status: analysis listing
 */

00290e3c <_ZN9GS3DStuff15streamingUpdateEi>:
  290e3c:	b5f0      	push	{r4, r5, r6, r7, lr}
  290e3e:	4647      	mov	r7, r8
  290e40:	b480      	push	{r7}
  290e42:	4c39      	ldr	r4, [pc, #228]	(290f28 <_ZN9GS3DStuff15streamingUpdateEi+0xec>)
  290e44:	4b39      	ldr	r3, [pc, #228]	(290f2c <_ZN9GS3DStuff15streamingUpdateEi+0xf0>)
  290e46:	1c07      	adds	r7, r0, #0
  290e48:	447c      	add	r4, pc
  290e4a:	58e5      	ldr	r5, [r4, r3]
  290e4c:	4b38      	ldr	r3, [pc, #224]	(290f30 <_ZN9GS3DStuff15streamingUpdateEi+0xf4>)
  290e4e:	682a      	ldr	r2, [r5, #0]
  290e50:	58e6      	ldr	r6, [r4, r3]
  290e52:	1a12      	subs	r2, r2, r0
  290e54:	6833      	ldr	r3, [r6, #0]
  290e56:	602a      	str	r2, [r5, #0]
  290e58:	2b02      	cmp	r3, #2
  290e5a:	d01a      	beq.n	290e92 <_ZN9GS3DStuff15streamingUpdateEi+0x56>
  290e5c:	2b03      	cmp	r3, #3
  290e5e:	d00c      	beq.n	290e7a <_ZN9GS3DStuff15streamingUpdateEi+0x3e>
  290e60:	2b01      	cmp	r3, #1
  290e62:	d002      	beq.n	290e6a <_ZN9GS3DStuff15streamingUpdateEi+0x2e>
  290e64:	bc04      	pop	{r2}
  290e66:	4690      	mov	r8, r2
  290e68:	bdf0      	pop	{r4, r5, r6, r7, pc}
  290e6a:	2a00      	cmp	r2, #0
  290e6c:	dafa      	bge.n	290e64 <_ZN9GS3DStuff15streamingUpdateEi+0x28>
  290e6e:	4a31      	ldr	r2, [pc, #196]	(290f34 <_ZN9GS3DStuff15streamingUpdateEi+0xf8>)
  290e70:	2300      	movs	r3, #0
  290e72:	6033      	str	r3, [r6, #0]
  290e74:	58a2      	ldr	r2, [r4, r2]
  290e76:	6013      	str	r3, [r2, #0]
  290e78:	e7f4      	b.n	290e64 <_ZN9GS3DStuff15streamingUpdateEi+0x28>
  290e7a:	2a00      	cmp	r2, #0
  290e7c:	daf2      	bge.n	290e64 <_ZN9GS3DStuff15streamingUpdateEi+0x28>
  290e7e:	4a2e      	ldr	r2, [pc, #184]	(290f38 <_ZN9GS3DStuff15streamingUpdateEi+0xfc>)
  290e80:	2300      	movs	r3, #0
  290e82:	18a2      	adds	r2, r4, r2
  290e84:	6113      	str	r3, [r2, #16]
  290e86:	2202      	movs	r2, #2
  290e88:	6032      	str	r2, [r6, #0]
  290e8a:	4a2a      	ldr	r2, [pc, #168]	(290f34 <_ZN9GS3DStuff15streamingUpdateEi+0xf8>)
  290e8c:	58a2      	ldr	r2, [r4, r2]
  290e8e:	6013      	str	r3, [r2, #0]
  290e90:	e7e8      	b.n	290e64 <_ZN9GS3DStuff15streamingUpdateEi+0x28>
  290e92:	4b29      	ldr	r3, [pc, #164]	(290f38 <_ZN9GS3DStuff15streamingUpdateEi+0xfc>)
  290e94:	191b      	adds	r3, r3, r4
  290e96:	4698      	mov	r8, r3
  290e98:	691b      	ldr	r3, [r3, #16]
  290e9a:	4642      	mov	r2, r8
  290e9c:	3301      	adds	r3, #1
  290e9e:	6113      	str	r3, [r2, #16]
  290ea0:	f7ff ff86 	bl	290db0 <_ZN9GS3DStuff18IsAllStreamingDoneEv>
  290ea4:	2800      	cmp	r0, #0
  290ea6:	d010      	beq.n	290eca <_ZN9GS3DStuff15streamingUpdateEi+0x8e>
  290ea8:	4642      	mov	r2, r8
  290eaa:	6913      	ldr	r3, [r2, #16]
  290eac:	2b04      	cmp	r3, #4
  290eae:	ddd9      	ble.n	290e64 <_ZN9GS3DStuff15streamingUpdateEi+0x28>
  290eb0:	4a22      	ldr	r2, [pc, #136]	(290f3c <_ZN9GS3DStuff15streamingUpdateEi+0x100>)
  290eb2:	2301      	movs	r3, #1
  290eb4:	6033      	str	r3, [r6, #0]
  290eb6:	58a2      	ldr	r2, [r4, r2]
  290eb8:	23fa      	movs	r3, #250
  290eba:	005b      	lsls	r3, r3, #1
  290ebc:	602b      	str	r3, [r5, #0]
  290ebe:	6013      	str	r3, [r2, #0]
  290ec0:	f077 ff62 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  290ec4:	f076 fb06 	bl	3074d4 <_ZN13ScriptManager11hideLoadingEv>
  290ec8:	e7cc      	b.n	290e64 <_ZN9GS3DStuff15streamingUpdateEi+0x28>
  290eca:	4643      	mov	r3, r8
  290ecc:	6118      	str	r0, [r3, #16]
  290ece:	f7f1 fa9b 	bl	282408 <_ZN11Application11GetInstanceEv>
  290ed2:	4d1b      	ldr	r5, [pc, #108]	(290f40 <_ZN9GS3DStuff15streamingUpdateEi+0x104>)
  290ed4:	26e4      	movs	r6, #228
  290ed6:	5943      	ldr	r3, [r0, r5]
  290ed8:	69db      	ldr	r3, [r3, #28]
  290eda:	5998      	ldr	r0, [r3, r6]
  290edc:	23a2      	movs	r3, #162
  290ede:	005b      	lsls	r3, r3, #1
  290ee0:	6802      	ldr	r2, [r0, #0]
  290ee2:	58d3      	ldr	r3, [r2, r3]
  290ee4:	4798      	blx	r3
  290ee6:	4680      	mov	r8, r0
  290ee8:	f7f1 fa8e 	bl	282408 <_ZN11Application11GetInstanceEv>
  290eec:	5943      	ldr	r3, [r0, r5]
  290eee:	69db      	ldr	r3, [r3, #28]
  290ef0:	5998      	ldr	r0, [r3, r6]
  290ef2:	23a0      	movs	r3, #160
  290ef4:	6802      	ldr	r2, [r0, #0]
  290ef6:	58d3      	ldr	r3, [r2, r3]
  290ef8:	4798      	blx	r3
  290efa:	1c01      	adds	r1, r0, #0
  290efc:	4640      	mov	r0, r8
  290efe:	f7fe fc59 	bl	28f7b4 <_ZN9GS3DStuff15updateStreamingEPKN6glitch5scene12SViewFrustumERNS0_4core8vector3dIfEE>
  290f02:	4b0c      	ldr	r3, [pc, #48]	(290f34 <_ZN9GS3DStuff15streamingUpdateEi+0xf8>)
  290f04:	58e3      	ldr	r3, [r4, r3]
  290f06:	681a      	ldr	r2, [r3, #0]
  290f08:	18bf      	adds	r7, r7, r2
  290f0a:	601f      	str	r7, [r3, #0]
  290f0c:	4b0d      	ldr	r3, [pc, #52]	(290f44 <_ZN9GS3DStuff15streamingUpdateEi+0x108>)
  290f0e:	429f      	cmp	r7, r3
  290f10:	dc05      	bgt.n	290f1e <_ZN9GS3DStuff15streamingUpdateEi+0xe2>
  290f12:	f050 fc65 	bl	2e17e0 <_ZN21CStreamTextureManager3GetEv>
  290f16:	490c      	ldr	r1, [pc, #48]	(290f48 <_ZN9GS3DStuff15streamingUpdateEi+0x10c>)
  290f18:	f050 fd2a 	bl	2e1970 <_ZN21CStreamTextureManager6UpdateEi>
  290f1c:	e7a2      	b.n	290e64 <_ZN9GS3DStuff15streamingUpdateEi+0x28>
  290f1e:	f077 ff33 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  290f22:	f076 fae1 	bl	3074e8 <_ZN13ScriptManager11showLoadingEv>
  290f26:	e7f4      	b.n	290f12 <_ZN9GS3DStuff15streamingUpdateEi+0xd6>
  290f28:	003e2d3c 	.word	0x003e2d3c
  290f2c:	00002b64 	.word	0x00002b64
  290f30:	00000aa4 	.word	0x00000aa4
  290f34:	00000e48 	.word	0x00000e48
  290f38:	0000d978 	.word	0x0000d978
  290f3c:	00002244 	.word	0x00002244
  290f40:	000179bc 	.word	0x000179bc
  290f44:	00000bb7 	.word	0x00000bb7
  290f48:	00001388 	.word	0x00001388
