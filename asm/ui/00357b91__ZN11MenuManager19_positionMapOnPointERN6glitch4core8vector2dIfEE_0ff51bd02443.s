/* _ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE
 * MenuManager::_positionMapOnPoint(glitch::core::vector2d<float>&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53484
 * Address: 0x00357b91  Size: 0x248
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager_Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53484
 * Status: analysis listing
 */

00357b90 <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE>:
  357b90:	b5f0      	push	{r4, r5, r6, r7, lr}
  357b92:	465f      	mov	r7, fp
  357b94:	4656      	mov	r6, sl
  357b96:	464d      	mov	r5, r9
  357b98:	4644      	mov	r4, r8
  357b9a:	b4f0      	push	{r4, r5, r6, r7}
  357b9c:	b089      	sub	sp, #36
  357b9e:	1c04      	adds	r4, r0, #0
  357ba0:	1c0d      	adds	r5, r1, #0
  357ba2:	f72a fc31 	bl	282408 <_ZN11Application11GetInstanceEv>
  357ba6:	2300      	movs	r3, #0
  357ba8:	aa06      	add	r2, sp, #24
  357baa:	a907      	add	r1, sp, #28
  357bac:	9307      	str	r3, [sp, #28]
  357bae:	9306      	str	r3, [sp, #24]
  357bb0:	f72b fd9a 	bl	2836e8 <_ZNK11Application21GetScreenScaleFactorsERfS0_>
  357bb4:	2103      	movs	r1, #3
  357bb6:	6860      	ldr	r0, [r4, #4]
  357bb8:	f726 ee20 	blx	27e7fc <_stack+0x1fe7fc>
  357bbc:	68a3      	ldr	r3, [r4, #8]
  357bbe:	9002      	str	r0, [sp, #8]
  357bc0:	17da      	asrs	r2, r3, #31
  357bc2:	0f52      	lsrs	r2, r2, #29
  357bc4:	18d3      	adds	r3, r2, r3
  357bc6:	10db      	asrs	r3, r3, #3
  357bc8:	9301      	str	r3, [sp, #4]
  357bca:	f763 fa31 	bl	2bb030 <_ZN3Map11getInstanceEv>
  357bce:	6b42      	ldr	r2, [r0, #52]
  357bd0:	6ac6      	ldr	r6, [r0, #44]
  357bd2:	6b07      	ldr	r7, [r0, #48]
  357bd4:	6b80      	ldr	r0, [r0, #56]
  357bd6:	1c31      	adds	r1, r6, #0
  357bd8:	4690      	mov	r8, r2
  357bda:	4681      	mov	r9, r0
  357bdc:	6828      	ldr	r0, [r5, #0]
  357bde:	f726 ee62 	blx	27e8a4 <_stack+0x1fe8a4>
  357be2:	1c31      	adds	r1, r6, #0
  357be4:	4682      	mov	sl, r0
  357be6:	4640      	mov	r0, r8
  357be8:	f726 ee5c 	blx	27e8a4 <_stack+0x1fe8a4>
  357bec:	1c01      	adds	r1, r0, #0
  357bee:	4650      	mov	r0, sl
  357bf0:	f727 ea60 	blx	27f0b4 <_stack+0x1ff0b4>
  357bf4:	4680      	mov	r8, r0
  357bf6:	6868      	ldr	r0, [r5, #4]
  357bf8:	2380      	movs	r3, #128
  357bfa:	061b      	lsls	r3, r3, #24
  357bfc:	18c0      	adds	r0, r0, r3
  357bfe:	1c39      	adds	r1, r7, #0
  357c00:	f726 ee50 	blx	27e8a4 <_stack+0x1fe8a4>
  357c04:	1c39      	adds	r1, r7, #0
  357c06:	1c05      	adds	r5, r0, #0
  357c08:	4648      	mov	r0, r9
  357c0a:	f726 ee4c 	blx	27e8a4 <_stack+0x1fe8a4>
  357c0e:	1c01      	adds	r1, r0, #0
  357c10:	1c28      	adds	r0, r5, #0
  357c12:	f727 ea50 	blx	27f0b4 <_stack+0x1ff0b4>
  357c16:	1c06      	adds	r6, r0, #0
  357c18:	f763 fa0a 	bl	2bb030 <_ZN3Map11getInstanceEv>
  357c1c:	6805      	ldr	r5, [r0, #0]
  357c1e:	6a68      	ldr	r0, [r5, #36]
  357c20:	f727 e8b6 	blx	27ed90 <_stack+0x1fed90>
  357c24:	9000      	str	r0, [sp, #0]
  357c26:	9900      	ldr	r1, [sp, #0]
  357c28:	4640      	mov	r0, r8
  357c2a:	f727 eab0 	blx	27f18c <_stack+0x1ff18c>
  357c2e:	f726 eeb2 	blx	27e994 <_stack+0x1fe994>
  357c32:	4680      	mov	r8, r0
  357c34:	6aa8      	ldr	r0, [r5, #40]
  357c36:	f727 e8ac 	blx	27ed90 <_stack+0x1fed90>
  357c3a:	9003      	str	r0, [sp, #12]
  357c3c:	9903      	ldr	r1, [sp, #12]
  357c3e:	1c30      	adds	r0, r6, #0
  357c40:	f727 eaa4 	blx	27f18c <_stack+0x1ff18c>
  357c44:	f726 eea6 	blx	27e994 <_stack+0x1fe994>
  357c48:	6867      	ldr	r7, [r4, #4]
  357c4a:	9005      	str	r0, [sp, #20]
  357c4c:	1c38      	adds	r0, r7, #0
  357c4e:	f727 e8a0 	blx	27ed90 <_stack+0x1fed90>
  357c52:	9a07      	ldr	r2, [sp, #28]
  357c54:	9004      	str	r0, [sp, #16]
  357c56:	4640      	mov	r0, r8
  357c58:	4693      	mov	fp, r2
  357c5a:	f727 e89a 	blx	27ed90 <_stack+0x1fed90>
  357c5e:	21c0      	movs	r1, #192
  357c60:	1c05      	adds	r5, r0, #0
  357c62:	0609      	lsls	r1, r1, #24
  357c64:	4658      	mov	r0, fp
  357c66:	f727 ea92 	blx	27f18c <_stack+0x1ff18c>
  357c6a:	1c01      	adds	r1, r0, #0
  357c6c:	9804      	ldr	r0, [sp, #16]
  357c6e:	f727 ea22 	blx	27f0b4 <_stack+0x1ff0b4>
  357c72:	1c01      	adds	r1, r0, #0
  357c74:	1c28      	adds	r0, r5, #0
  357c76:	f727 e9b2 	blx	27efdc <_stack+0x1fefdc>
  357c7a:	f726 ee8c 	blx	27e994 <_stack+0x1fe994>
  357c7e:	68a3      	ldr	r3, [r4, #8]
  357c80:	1c06      	adds	r6, r0, #0
  357c82:	1c18      	adds	r0, r3, #0
  357c84:	4698      	mov	r8, r3
  357c86:	f727 e884 	blx	27ed90 <_stack+0x1fed90>
  357c8a:	9a06      	ldr	r2, [sp, #24]
  357c8c:	4681      	mov	r9, r0
  357c8e:	9805      	ldr	r0, [sp, #20]
  357c90:	4692      	mov	sl, r2
  357c92:	f727 e87e 	blx	27ed90 <_stack+0x1fed90>
  357c96:	21c0      	movs	r1, #192
  357c98:	1c05      	adds	r5, r0, #0
  357c9a:	0609      	lsls	r1, r1, #24
  357c9c:	4650      	mov	r0, sl
  357c9e:	f727 ea76 	blx	27f18c <_stack+0x1ff18c>
  357ca2:	1c01      	adds	r1, r0, #0
  357ca4:	4648      	mov	r0, r9
  357ca6:	f727 ea06 	blx	27f0b4 <_stack+0x1ff0b4>
  357caa:	1c01      	adds	r1, r0, #0
  357cac:	1c28      	adds	r0, r5, #0
  357cae:	f727 e996 	blx	27efdc <_stack+0x1fefdc>
  357cb2:	f726 ee70 	blx	27e994 <_stack+0x1fe994>
  357cb6:	9a02      	ldr	r2, [sp, #8]
  357cb8:	1c05      	adds	r5, r0, #0
  357cba:	4253      	negs	r3, r2
  357cbc:	429e      	cmp	r6, r3
  357cbe:	da28      	bge.n	357d12 <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x182>
  357cc0:	1c1e      	adds	r6, r3, #0
  357cc2:	9a01      	ldr	r2, [sp, #4]
  357cc4:	4253      	negs	r3, r2
  357cc6:	429d      	cmp	r5, r3
  357cc8:	da54      	bge.n	357d74 <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x1e4>
  357cca:	1c1d      	adds	r5, r3, #0
  357ccc:	23fe      	movs	r3, #254
  357cce:	60e6      	str	r6, [r4, #12]
  357cd0:	6125      	str	r5, [r4, #16]
  357cd2:	19f6      	adds	r6, r6, r7
  357cd4:	4445      	add	r5, r8
  357cd6:	059b      	lsls	r3, r3, #22
  357cd8:	6166      	str	r6, [r4, #20]
  357cda:	61a5      	str	r5, [r4, #24]
  357cdc:	6223      	str	r3, [r4, #32]
  357cde:	f763 f9a7 	bl	2bb030 <_ZN3Map11getInstanceEv>
  357ce2:	6a23      	ldr	r3, [r4, #32]
  357ce4:	6083      	str	r3, [r0, #8]
  357ce6:	f763 f9a3 	bl	2bb030 <_ZN3Map11getInstanceEv>
  357cea:	2300      	movs	r3, #0
  357cec:	60c3      	str	r3, [r0, #12]
  357cee:	6103      	str	r3, [r0, #16]
  357cf0:	f763 f99e 	bl	2bb030 <_ZN3Map11getInstanceEv>
  357cf4:	68e3      	ldr	r3, [r4, #12]
  357cf6:	b009      	add	sp, #36
  357cf8:	61c3      	str	r3, [r0, #28]
  357cfa:	6923      	ldr	r3, [r4, #16]
  357cfc:	6203      	str	r3, [r0, #32]
  357cfe:	6963      	ldr	r3, [r4, #20]
  357d00:	6243      	str	r3, [r0, #36]
  357d02:	69a3      	ldr	r3, [r4, #24]
  357d04:	6283      	str	r3, [r0, #40]
  357d06:	bc3c      	pop	{r2, r3, r4, r5}
  357d08:	4690      	mov	r8, r2
  357d0a:	4699      	mov	r9, r3
  357d0c:	46a2      	mov	sl, r4
  357d0e:	46ab      	mov	fp, r5
  357d10:	bdf0      	pop	{r4, r5, r6, r7, pc}
  357d12:	21fe      	movs	r1, #254
  357d14:	4658      	mov	r0, fp
  357d16:	0589      	lsls	r1, r1, #22
  357d18:	f726 edc4 	blx	27e8a4 <_stack+0x1fe8a4>
  357d1c:	492c      	ldr	r1, [pc, #176]	(357dd0 <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x240>)
  357d1e:	f727 ea36 	blx	27f18c <_stack+0x1ff18c>
  357d22:	1c01      	adds	r1, r0, #0
  357d24:	9800      	ldr	r0, [sp, #0]
  357d26:	f727 e95a 	blx	27efdc <_stack+0x1fefdc>
  357d2a:	2103      	movs	r1, #3
  357d2c:	9000      	str	r0, [sp, #0]
  357d2e:	9802      	ldr	r0, [sp, #8]
  357d30:	f726 ed64 	blx	27e7fc <_stack+0x1fe7fc>
  357d34:	f727 e82c 	blx	27ed90 <_stack+0x1fed90>
  357d38:	4683      	mov	fp, r0
  357d3a:	19f0      	adds	r0, r6, r7
  357d3c:	f727 e828 	blx	27ed90 <_stack+0x1fed90>
  357d40:	4659      	mov	r1, fp
  357d42:	9002      	str	r0, [sp, #8]
  357d44:	9800      	ldr	r0, [sp, #0]
  357d46:	f727 e94a 	blx	27efdc <_stack+0x1fefdc>
  357d4a:	1c01      	adds	r1, r0, #0
  357d4c:	9802      	ldr	r0, [sp, #8]
  357d4e:	f726 ed74 	blx	27e838 <_stack+0x1fe838>
  357d52:	2800      	cmp	r0, #0
  357d54:	d0b5      	beq.n	357cc2 <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x132>
  357d56:	9904      	ldr	r1, [sp, #16]
  357d58:	9800      	ldr	r0, [sp, #0]
  357d5a:	f726 eda4 	blx	27e8a4 <_stack+0x1fe8a4>
  357d5e:	1c01      	adds	r1, r0, #0
  357d60:	4658      	mov	r0, fp
  357d62:	f727 e93c 	blx	27efdc <_stack+0x1fefdc>
  357d66:	f726 ee16 	blx	27e994 <_stack+0x1fe994>
  357d6a:	9a01      	ldr	r2, [sp, #4]
  357d6c:	1c06      	adds	r6, r0, #0
  357d6e:	4253      	negs	r3, r2
  357d70:	429d      	cmp	r5, r3
  357d72:	dbaa      	blt.n	357cca <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x13a>
  357d74:	21fe      	movs	r1, #254
  357d76:	4650      	mov	r0, sl
  357d78:	0589      	lsls	r1, r1, #22
  357d7a:	f726 ed94 	blx	27e8a4 <_stack+0x1fe8a4>
  357d7e:	4915      	ldr	r1, [pc, #84]	(357dd4 <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x244>)
  357d80:	f727 ea04 	blx	27f18c <_stack+0x1ff18c>
  357d84:	1c01      	adds	r1, r0, #0
  357d86:	9803      	ldr	r0, [sp, #12]
  357d88:	f727 e928 	blx	27efdc <_stack+0x1fefdc>
  357d8c:	4682      	mov	sl, r0
  357d8e:	9801      	ldr	r0, [sp, #4]
  357d90:	f726 effe 	blx	27ed90 <_stack+0x1fed90>
  357d94:	4643      	mov	r3, r8
  357d96:	4683      	mov	fp, r0
  357d98:	18e8      	adds	r0, r5, r3
  357d9a:	f726 effa 	blx	27ed90 <_stack+0x1fed90>
  357d9e:	4659      	mov	r1, fp
  357da0:	9001      	str	r0, [sp, #4]
  357da2:	4650      	mov	r0, sl
  357da4:	f727 e91a 	blx	27efdc <_stack+0x1fefdc>
  357da8:	1c01      	adds	r1, r0, #0
  357daa:	9801      	ldr	r0, [sp, #4]
  357dac:	f726 ed44 	blx	27e838 <_stack+0x1fe838>
  357db0:	2800      	cmp	r0, #0
  357db2:	d100      	bne.n	357db6 <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x226>
  357db4:	e78a      	b.n	357ccc <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x13c>
  357db6:	4649      	mov	r1, r9
  357db8:	4650      	mov	r0, sl
  357dba:	f726 ed74 	blx	27e8a4 <_stack+0x1fe8a4>
  357dbe:	1c01      	adds	r1, r0, #0
  357dc0:	4658      	mov	r0, fp
  357dc2:	f727 e90c 	blx	27efdc <_stack+0x1fefdc>
  357dc6:	f726 ede6 	blx	27e994 <_stack+0x1fe994>
  357dca:	1c05      	adds	r5, r0, #0
  357dcc:	e77e      	b.n	357ccc <_ZN11MenuManager19_positionMapOnPointERN6glitch4core8vector2dIfEE+0x13c>
  357dce:	46c0      	nop			(mov r8, r8)
  357dd0:	43f00000 	.word	0x43f00000
  357dd4:	43a00000 	.word	0x43a00000
