/* _ZN4Item4dropEiN6glitch4core8vector3dIfEEib
 * Item::drop(int, glitch::core::vector3d<float>, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56981
 * Address: 0x00322b39  Size: 0x1c8
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:Item
 * Source file candidate: Item.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56981
 * Status: analysis listing
 */

00322b38 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib>:
  322b38:	b5f0      	push	{r4, r5, r6, r7, lr}
  322b3a:	465f      	mov	r7, fp
  322b3c:	4656      	mov	r6, sl
  322b3e:	464d      	mov	r5, r9
  322b40:	4644      	mov	r4, r8
  322b42:	b4f0      	push	{r4, r5, r6, r7}
  322b44:	4e67      	ldr	r6, [pc, #412]	(322ce4 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1ac>)
  322b46:	b087      	sub	sp, #28
  322b48:	1c04      	adds	r4, r0, #0
  322b4a:	447e      	add	r6, pc
  322b4c:	1c0f      	adds	r7, r1, #0
  322b4e:	4692      	mov	sl, r2
  322b50:	4699      	mov	r9, r3
  322b52:	284d      	cmp	r0, #77
  322b54:	d100      	bne.n	322b58 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x20>
  322b56:	e0b6      	b.n	322cc6 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x18e>
  322b58:	284d      	cmp	r0, #77
  322b5a:	dc00      	bgt.n	322b5e <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x26>
  322b5c:	e089      	b.n	322c72 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x13a>
  322b5e:	28b0      	cmp	r0, #176
  322b60:	d100      	bne.n	322b64 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x2c>
  322b62:	e0b4      	b.n	322cce <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x196>
  322b64:	28b0      	cmp	r0, #176
  322b66:	dc00      	bgt.n	322b6a <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x32>
  322b68:	e093      	b.n	322c92 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x15a>
  322b6a:	28c5      	cmp	r0, #197
  322b6c:	d100      	bne.n	322b70 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x38>
  322b6e:	e0b0      	b.n	322cd2 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x19a>
  322b70:	28f5      	cmp	r0, #245
  322b72:	d100      	bne.n	322b76 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x3e>
  322b74:	e0a7      	b.n	322cc6 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x18e>
  322b76:	28c2      	cmp	r0, #194
  322b78:	d100      	bne.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322b7a:	e09a      	b.n	322cb2 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x17a>
  322b7c:	4b5a      	ldr	r3, [pc, #360]	(322ce8 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1b0>)
  322b7e:	1c21      	adds	r1, r4, #0
  322b80:	58f5      	ldr	r5, [r6, r3]
  322b82:	4698      	mov	r8, r3
  322b84:	6828      	ldr	r0, [r5, #0]
  322b86:	f77c f913 	bl	29edb0 <_ZN17GameObjectManager28CreateGameObjectFromMetatypeEi>
  322b8a:	4b58      	ldr	r3, [pc, #352]	(322cec <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1b4>)
  322b8c:	1c04      	adds	r4, r0, #0
  322b8e:	6828      	ldr	r0, [r5, #0]
  322b90:	58f2      	ldr	r2, [r6, r3]
  322b92:	2324      	movs	r3, #36
  322b94:	5ce3      	ldrb	r3, [r4, r3]
  322b96:	56d1      	ldrsb	r1, [r2, r3]
  322b98:	f77a fe86 	bl	29d8a8 <_ZN17GameObjectManager19AddGameObjectOfTypeEi>
  322b9c:	464a      	mov	r2, r9
  322b9e:	2a00      	cmp	r2, #0
  322ba0:	d100      	bne.n	322ba4 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x6c>
  322ba2:	e088      	b.n	322cb6 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x17e>
  322ba4:	2300      	movs	r3, #0
  322ba6:	ad03      	add	r5, sp, #12
  322ba8:	606b      	str	r3, [r5, #4]
  322baa:	60ab      	str	r3, [r5, #8]
  322bac:	9303      	str	r3, [sp, #12]
  322bae:	f75c eb0c 	blx	27f1c8 <_stack+0x1ff1c8>
  322bb2:	21c9      	movs	r1, #201
  322bb4:	f75c e8bc 	blx	27ed30 <_stack+0x1fed30>
  322bb8:	1c08      	adds	r0, r1, #0
  322bba:	3864      	subs	r0, #100
  322bbc:	f75c e8e8 	blx	27ed90 <_stack+0x1fed90>
  322bc0:	494b      	ldr	r1, [pc, #300]	(322cf0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1b8>)
  322bc2:	f75c eae4 	blx	27f18c <_stack+0x1ff18c>
  322bc6:	9003      	str	r0, [sp, #12]
  322bc8:	f75c eafe 	blx	27f1c8 <_stack+0x1ff1c8>
  322bcc:	21c9      	movs	r1, #201
  322bce:	f75c e8b0 	blx	27ed30 <_stack+0x1fed30>
  322bd2:	1c08      	adds	r0, r1, #0
  322bd4:	3864      	subs	r0, #100
  322bd6:	f75c e8dc 	blx	27ed90 <_stack+0x1fed90>
  322bda:	4945      	ldr	r1, [pc, #276]	(322cf0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1b8>)
  322bdc:	f75c ead6 	blx	27f18c <_stack+0x1ff18c>
  322be0:	6068      	str	r0, [r5, #4]
  322be2:	1c28      	adds	r0, r5, #0
  322be4:	f76d f948 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  322be8:	9803      	ldr	r0, [sp, #12]
  322bea:	4942      	ldr	r1, [pc, #264]	(322cf4 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1bc>)
  322bec:	f75c eace 	blx	27f18c <_stack+0x1ff18c>
  322bf0:	4940      	ldr	r1, [pc, #256]	(322cf4 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1bc>)
  322bf2:	4681      	mov	r9, r0
  322bf4:	6868      	ldr	r0, [r5, #4]
  322bf6:	f75c eaca 	blx	27f18c <_stack+0x1ff18c>
  322bfa:	493e      	ldr	r1, [pc, #248]	(322cf4 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1bc>)
  322bfc:	4683      	mov	fp, r0
  322bfe:	68a8      	ldr	r0, [r5, #8]
  322c00:	f75c eac4 	blx	27f18c <_stack+0x1ff18c>
  322c04:	9001      	str	r0, [sp, #4]
  322c06:	6839      	ldr	r1, [r7, #0]
  322c08:	4648      	mov	r0, r9
  322c0a:	f75c e9e8 	blx	27efdc <_stack+0x1fefdc>
  322c0e:	6879      	ldr	r1, [r7, #4]
  322c10:	9003      	str	r0, [sp, #12]
  322c12:	4658      	mov	r0, fp
  322c14:	f75c e9e2 	blx	27efdc <_stack+0x1fefdc>
  322c18:	68b9      	ldr	r1, [r7, #8]
  322c1a:	6068      	str	r0, [r5, #4]
  322c1c:	9801      	ldr	r0, [sp, #4]
  322c1e:	f75c e9de 	blx	27efdc <_stack+0x1fefdc>
  322c22:	4935      	ldr	r1, [pc, #212]	(322cf8 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1c0>)
  322c24:	f75c e9da 	blx	27efdc <_stack+0x1fefdc>
  322c28:	60a8      	str	r0, [r5, #8]
  322c2a:	6823      	ldr	r3, [r4, #0]
  322c2c:	1c20      	adds	r0, r4, #0
  322c2e:	1c29      	adds	r1, r5, #0
  322c30:	6edb      	ldr	r3, [r3, #108]
  322c32:	4798      	blx	r3
  322c34:	4653      	mov	r3, sl
  322c36:	2b00      	cmp	r3, #0
  322c38:	d002      	beq.n	322c40 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x108>
  322c3a:	2360      	movs	r3, #96
  322c3c:	4652      	mov	r2, sl
  322c3e:	52e2      	strh	r2, [r4, r3]
  322c40:	88a2      	ldrh	r2, [r4, #4]
  322c42:	4b2e      	ldr	r3, [pc, #184]	(322cfc <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1c4>)
  322c44:	1c21      	adds	r1, r4, #0
  322c46:	4313      	orrs	r3, r2
  322c48:	4642      	mov	r2, r8
  322c4a:	80a3      	strh	r3, [r4, #4]
  322c4c:	58b3      	ldr	r3, [r6, r2]
  322c4e:	2201      	movs	r2, #1
  322c50:	6818      	ldr	r0, [r3, #0]
  322c52:	f77a ff1d 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  322c56:	1c20      	adds	r0, r4, #0
  322c58:	f7ff f9b2 	bl	321fc0 <_ZN4Item6unlockEv>
  322c5c:	6823      	ldr	r3, [r4, #0]
  322c5e:	1c20      	adds	r0, r4, #0
  322c60:	6c5b      	ldr	r3, [r3, #68]
  322c62:	4798      	blx	r3
  322c64:	b007      	add	sp, #28
  322c66:	bc3c      	pop	{r2, r3, r4, r5}
  322c68:	4690      	mov	r8, r2
  322c6a:	4699      	mov	r9, r3
  322c6c:	46a2      	mov	sl, r4
  322c6e:	46ab      	mov	fp, r5
  322c70:	bdf0      	pop	{r4, r5, r6, r7, pc}
  322c72:	280c      	cmp	r0, #12
  322c74:	d025      	beq.n	322cc2 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x18a>
  322c76:	280c      	cmp	r0, #12
  322c78:	dd14      	ble.n	322ca4 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x16c>
  322c7a:	2821      	cmp	r0, #33
  322c7c:	d02b      	beq.n	322cd6 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x19e>
  322c7e:	284c      	cmp	r0, #76
  322c80:	d01f      	beq.n	322cc2 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x18a>
  322c82:	2820      	cmp	r0, #32
  322c84:	d000      	beq.n	322c88 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x150>
  322c86:	e779      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322c88:	2a00      	cmp	r2, #0
  322c8a:	d100      	bne.n	322c8e <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x156>
  322c8c:	e776      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322c8e:	2421      	movs	r4, #33
  322c90:	e774      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322c92:	287c      	cmp	r0, #124
  322c94:	d023      	beq.n	322cde <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1a6>
  322c96:	289f      	cmp	r0, #159
  322c98:	d01f      	beq.n	322cda <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x1a2>
  322c9a:	285e      	cmp	r0, #94
  322c9c:	d000      	beq.n	322ca0 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x168>
  322c9e:	e76d      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322ca0:	245f      	movs	r4, #95
  322ca2:	e76b      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322ca4:	2800      	cmp	r0, #0
  322ca6:	d010      	beq.n	322cca <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x192>
  322ca8:	280a      	cmp	r0, #10
  322caa:	d000      	beq.n	322cae <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x176>
  322cac:	e766      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cae:	240b      	movs	r4, #11
  322cb0:	e764      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cb2:	24c3      	movs	r4, #195
  322cb4:	e762      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cb6:	6823      	ldr	r3, [r4, #0]
  322cb8:	1c20      	adds	r0, r4, #0
  322cba:	1c39      	adds	r1, r7, #0
  322cbc:	6edb      	ldr	r3, [r3, #108]
  322cbe:	4798      	blx	r3
  322cc0:	e7b8      	b.n	322c34 <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0xfc>
  322cc2:	240d      	movs	r4, #13
  322cc4:	e75a      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cc6:	24f6      	movs	r4, #246
  322cc8:	e758      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cca:	2401      	movs	r4, #1
  322ccc:	e756      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cce:	24b1      	movs	r4, #177
  322cd0:	e754      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cd2:	24c6      	movs	r4, #198
  322cd4:	e752      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cd6:	2420      	movs	r4, #32
  322cd8:	e750      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cda:	24a0      	movs	r4, #160
  322cdc:	e74e      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322cde:	247d      	movs	r4, #125
  322ce0:	e74c      	b.n	322b7c <_ZN4Item4dropEiN6glitch4core8vector3dIfEEib+0x44>
  322ce2:	46c0      	nop			(mov r8, r8)
  322ce4:	0035103a 	.word	0x0035103a
  322ce8:	000021ac 	.word	0x000021ac
  322cec:	000005a4 	.word	0x000005a4
  322cf0:	3c23d70a 	.word	0x3c23d70a
  322cf4:	41f00000 	.word	0x41f00000
  322cf8:	42960000 	.word	0x42960000
  322cfc:	00000201 	.word	0x00000201
