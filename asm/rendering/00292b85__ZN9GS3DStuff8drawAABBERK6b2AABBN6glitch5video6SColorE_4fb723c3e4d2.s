/* _ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE
 * GS3DStuff::drawAABB(b2AABB const&, glitch::video::SColor)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49064
 * Address: 0x00292b85  Size: 0x154
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49064
 * Status: analysis listing
 */

00292b84 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE>:
  292b84:	b5f0      	push	{r4, r5, r6, r7, lr}
  292b86:	4647      	mov	r7, r8
  292b88:	b480      	push	{r7}
  292b8a:	4b4f      	ldr	r3, [pc, #316]	(292cc8 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x144>)
  292b8c:	4a4f      	ldr	r2, [pc, #316]	(292ccc <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x148>)
  292b8e:	b0a0      	sub	sp, #128
  292b90:	447b      	add	r3, pc
  292b92:	589d      	ldr	r5, [r3, r2]
  292b94:	9101      	str	r1, [sp, #4]
  292b96:	ae1d      	add	r6, sp, #116
  292b98:	682b      	ldr	r3, [r5, #0]
  292b9a:	1c04      	adds	r4, r0, #0
  292b9c:	1c30      	adds	r0, r6, #0
  292b9e:	1d19      	adds	r1, r3, #4
  292ba0:	685b      	ldr	r3, [r3, #4]
  292ba2:	6ddb      	ldr	r3, [r3, #92]
  292ba4:	4798      	blx	r3
  292ba6:	6828      	ldr	r0, [r5, #0]
  292ba8:	68b6      	ldr	r6, [r6, #8]
  292baa:	6803      	ldr	r3, [r0, #0]
  292bac:	6c5b      	ldr	r3, [r3, #68]
  292bae:	4798      	blx	r3
  292bb0:	2800      	cmp	r0, #0
  292bb2:	d100      	bne.n	292bb6 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x32>
  292bb4:	e082      	b.n	292cbc <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x138>
  292bb6:	6828      	ldr	r0, [r5, #0]
  292bb8:	ad1a      	add	r5, sp, #104
  292bba:	6803      	ldr	r3, [r0, #0]
  292bbc:	6c5b      	ldr	r3, [r3, #68]
  292bbe:	4798      	blx	r3
  292bc0:	6803      	ldr	r3, [r0, #0]
  292bc2:	1c01      	adds	r1, r0, #0
  292bc4:	1c28      	adds	r0, r5, #0
  292bc6:	6ddb      	ldr	r3, [r3, #92]
  292bc8:	4798      	blx	r3
  292bca:	68a8      	ldr	r0, [r5, #8]
  292bcc:	4940      	ldr	r1, [pc, #256]	(292cd0 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x14c>)
  292bce:	f7ec ea06 	blx	27efdc <_stack+0x1fefdc>
  292bd2:	1c05      	adds	r5, r0, #0
  292bd4:	f7ef fc18 	bl	282408 <_ZN11Application11GetInstanceEv>
  292bd8:	6860      	ldr	r0, [r4, #4]
  292bda:	493e      	ldr	r1, [pc, #248]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292bdc:	f7ec ead6 	blx	27f18c <_stack+0x1ff18c>
  292be0:	493c      	ldr	r1, [pc, #240]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292be2:	4680      	mov	r8, r0
  292be4:	6820      	ldr	r0, [r4, #0]
  292be6:	f7ec ead2 	blx	27f18c <_stack+0x1ff18c>
  292bea:	ae17      	add	r6, sp, #92
  292bec:	4643      	mov	r3, r8
  292bee:	6073      	str	r3, [r6, #4]
  292bf0:	60b5      	str	r5, [r6, #8]
  292bf2:	1c07      	adds	r7, r0, #0
  292bf4:	9017      	str	r0, [sp, #92]
  292bf6:	4937      	ldr	r1, [pc, #220]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292bf8:	68e0      	ldr	r0, [r4, #12]
  292bfa:	f7ec eac8 	blx	27f18c <_stack+0x1ff18c>
  292bfe:	a914      	add	r1, sp, #80
  292c00:	608d      	str	r5, [r1, #8]
  292c02:	6048      	str	r0, [r1, #4]
  292c04:	9a01      	ldr	r2, [sp, #4]
  292c06:	1c30      	adds	r0, r6, #0
  292c08:	9714      	str	r7, [sp, #80]
  292c0a:	f7ff fda7 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292c0e:	6860      	ldr	r0, [r4, #4]
  292c10:	4930      	ldr	r1, [pc, #192]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c12:	f7ec eabc 	blx	27f18c <_stack+0x1ff18c>
  292c16:	492f      	ldr	r1, [pc, #188]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c18:	4680      	mov	r8, r0
  292c1a:	6820      	ldr	r0, [r4, #0]
  292c1c:	f7ec eab6 	blx	27f18c <_stack+0x1ff18c>
  292c20:	ae11      	add	r6, sp, #68
  292c22:	4643      	mov	r3, r8
  292c24:	60b5      	str	r5, [r6, #8]
  292c26:	6073      	str	r3, [r6, #4]
  292c28:	9011      	str	r0, [sp, #68]
  292c2a:	492a      	ldr	r1, [pc, #168]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c2c:	68a0      	ldr	r0, [r4, #8]
  292c2e:	f7ec eaae 	blx	27f18c <_stack+0x1ff18c>
  292c32:	af0e      	add	r7, sp, #56
  292c34:	4643      	mov	r3, r8
  292c36:	607b      	str	r3, [r7, #4]
  292c38:	60bd      	str	r5, [r7, #8]
  292c3a:	9a01      	ldr	r2, [sp, #4]
  292c3c:	900e      	str	r0, [sp, #56]
  292c3e:	1c39      	adds	r1, r7, #0
  292c40:	1c30      	adds	r0, r6, #0
  292c42:	f7ff fd8b 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292c46:	68e0      	ldr	r0, [r4, #12]
  292c48:	4922      	ldr	r1, [pc, #136]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c4a:	f7ec eaa0 	blx	27f18c <_stack+0x1ff18c>
  292c4e:	4921      	ldr	r1, [pc, #132]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c50:	4680      	mov	r8, r0
  292c52:	68a0      	ldr	r0, [r4, #8]
  292c54:	f7ec ea9a 	blx	27f18c <_stack+0x1ff18c>
  292c58:	ae0b      	add	r6, sp, #44
  292c5a:	4643      	mov	r3, r8
  292c5c:	6073      	str	r3, [r6, #4]
  292c5e:	60b5      	str	r5, [r6, #8]
  292c60:	1c07      	adds	r7, r0, #0
  292c62:	900b      	str	r0, [sp, #44]
  292c64:	491b      	ldr	r1, [pc, #108]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c66:	6860      	ldr	r0, [r4, #4]
  292c68:	f7ec ea90 	blx	27f18c <_stack+0x1ff18c>
  292c6c:	a908      	add	r1, sp, #32
  292c6e:	608d      	str	r5, [r1, #8]
  292c70:	6048      	str	r0, [r1, #4]
  292c72:	9a01      	ldr	r2, [sp, #4]
  292c74:	1c30      	adds	r0, r6, #0
  292c76:	9708      	str	r7, [sp, #32]
  292c78:	f7ff fd70 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292c7c:	68e0      	ldr	r0, [r4, #12]
  292c7e:	4915      	ldr	r1, [pc, #84]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c80:	f7ec ea84 	blx	27f18c <_stack+0x1ff18c>
  292c84:	4913      	ldr	r1, [pc, #76]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c86:	4680      	mov	r8, r0
  292c88:	68a0      	ldr	r0, [r4, #8]
  292c8a:	f7ec ea80 	blx	27f18c <_stack+0x1ff18c>
  292c8e:	ae05      	add	r6, sp, #20
  292c90:	4643      	mov	r3, r8
  292c92:	6073      	str	r3, [r6, #4]
  292c94:	60b5      	str	r5, [r6, #8]
  292c96:	9005      	str	r0, [sp, #20]
  292c98:	490e      	ldr	r1, [pc, #56]	(292cd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x150>)
  292c9a:	6820      	ldr	r0, [r4, #0]
  292c9c:	f7ec ea76 	blx	27f18c <_stack+0x1ff18c>
  292ca0:	af02      	add	r7, sp, #8
  292ca2:	4643      	mov	r3, r8
  292ca4:	60bd      	str	r5, [r7, #8]
  292ca6:	607b      	str	r3, [r7, #4]
  292ca8:	9002      	str	r0, [sp, #8]
  292caa:	1c39      	adds	r1, r7, #0
  292cac:	1c30      	adds	r0, r6, #0
  292cae:	9a01      	ldr	r2, [sp, #4]
  292cb0:	f7ff fd54 	bl	29275c <_ZN9GS3DStuff18draw3DLineBufferedERKN6glitch4core8vector3dIfEES5_NS0_5video6SColorE>
  292cb4:	b020      	add	sp, #128
  292cb6:	bc04      	pop	{r2}
  292cb8:	4690      	mov	r8, r2
  292cba:	bdf0      	pop	{r4, r5, r6, r7, pc}
  292cbc:	1c30      	adds	r0, r6, #0
  292cbe:	4904      	ldr	r1, [pc, #16]	(292cd0 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x14c>)
  292cc0:	f7ec e98c 	blx	27efdc <_stack+0x1fefdc>
  292cc4:	1c05      	adds	r5, r0, #0
  292cc6:	e785      	b.n	292bd4 <_ZN9GS3DStuff8drawAABBERK6b2AABBN6glitch5video6SColorE+0x50>
  292cc8:	003e0ff4 	.word	0x003e0ff4
  292ccc:	00002844 	.word	0x00002844
  292cd0:	43480000 	.word	0x43480000
  292cd4:	42c80000 	.word	0x42c80000
