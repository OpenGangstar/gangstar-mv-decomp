/* _ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff
 * CCustomBatchGridSceneNode::updateCells(glitch::core::vector3d<float>&, float, float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63131
 * Address: 0x002d5a05  Size: 0x538
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CCustomBatchGridSceneNode
 * Source file candidate: CCustomBatchGridSceneNode.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63131
 * Status: analysis listing
 */

002d5a04 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff>:
  2d5a04:	b5f0      	push	{r4, r5, r6, r7, lr}
  2d5a06:	465f      	mov	r7, fp
  2d5a08:	4656      	mov	r6, sl
  2d5a0a:	464d      	mov	r5, r9
  2d5a0c:	4644      	mov	r4, r8
  2d5a0e:	b4f0      	push	{r4, r5, r6, r7}
  2d5a10:	b0b3      	sub	sp, #204
  2d5a12:	1c04      	adds	r4, r0, #0
  2d5a14:	9115      	str	r1, [sp, #84]
  2d5a16:	20d0      	movs	r0, #208
  2d5a18:	21d0      	movs	r1, #208
  2d5a1a:	0040      	lsls	r0, r0, #1
  2d5a1c:	0049      	lsls	r1, r1, #1
  2d5a1e:	2600      	movs	r6, #0
  2d5a20:	9018      	str	r0, [sp, #96]
  2d5a22:	1860      	adds	r0, r4, r1
  2d5a24:	a930      	add	r1, sp, #192
  2d5a26:	931a      	str	r3, [sp, #104]
  2d5a28:	604e      	str	r6, [r1, #4]
  2d5a2a:	1c15      	adds	r5, r2, #0
  2d5a2c:	9630      	str	r6, [sp, #192]
  2d5a2e:	f7fe fa21 	bl	2d3e74 <_ZNSt6vectorIN6glitch4core8vector2dIiEESaIS3_EE6resizeEjRKS3_.clone.2>
  2d5a32:	22d6      	movs	r2, #214
  2d5a34:	23d6      	movs	r3, #214
  2d5a36:	0052      	lsls	r2, r2, #1
  2d5a38:	005b      	lsls	r3, r3, #1
  2d5a3a:	a92e      	add	r1, sp, #184
  2d5a3c:	9219      	str	r2, [sp, #100]
  2d5a3e:	18e0      	adds	r0, r4, r3
  2d5a40:	604e      	str	r6, [r1, #4]
  2d5a42:	962e      	str	r6, [sp, #184]
  2d5a44:	f7fe fa16 	bl	2d3e74 <_ZNSt6vectorIN6glitch4core8vector2dIiEESaIS3_EE6resizeEjRKS3_.clone.2>
  2d5a48:	9815      	ldr	r0, [sp, #84]
  2d5a4a:	9915      	ldr	r1, [sp, #84]
  2d5a4c:	22b8      	movs	r2, #184
  2d5a4e:	6800      	ldr	r0, [r0, #0]
  2d5a50:	0053      	lsls	r3, r2, #1
  2d5a52:	26ae      	movs	r6, #174
  2d5a54:	9003      	str	r0, [sp, #12]
  2d5a56:	6849      	ldr	r1, [r1, #4]
  2d5a58:	0076      	lsls	r6, r6, #1
  2d5a5a:	4698      	mov	r8, r3
  2d5a5c:	9104      	str	r1, [sp, #16]
  2d5a5e:	58e0      	ldr	r0, [r4, r3]
  2d5a60:	27b0      	movs	r7, #176
  2d5a62:	007f      	lsls	r7, r7, #1
  2d5a64:	900a      	str	r0, [sp, #40]
  2d5a66:	59a0      	ldr	r0, [r4, r6]
  2d5a68:	f7a8 eeda 	blx	27e820 <_stack+0x1fe820>
  2d5a6c:	21bc      	movs	r1, #188
  2d5a6e:	004a      	lsls	r2, r1, #1
  2d5a70:	58a3      	ldr	r3, [r4, r2]
  2d5a72:	4683      	mov	fp, r0
  2d5a74:	1c29      	adds	r1, r5, #0
  2d5a76:	9803      	ldr	r0, [sp, #12]
  2d5a78:	4692      	mov	sl, r2
  2d5a7a:	9309      	str	r3, [sp, #36]
  2d5a7c:	f7a8 ef12 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5a80:	990a      	ldr	r1, [sp, #40]
  2d5a82:	f7a8 ef10 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5a86:	4659      	mov	r1, fp
  2d5a88:	f7a9 eb80 	blx	27f18c <_stack+0x1ff18c>
  2d5a8c:	9909      	ldr	r1, [sp, #36]
  2d5a8e:	f7a9 eb12 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5a92:	9026      	str	r0, [sp, #152]
  2d5a94:	20ba      	movs	r0, #186
  2d5a96:	0041      	lsls	r1, r0, #1
  2d5a98:	5862      	ldr	r2, [r4, r1]
  2d5a9a:	4689      	mov	r9, r1
  2d5a9c:	9208      	str	r2, [sp, #32]
  2d5a9e:	59e0      	ldr	r0, [r4, r7]
  2d5aa0:	f7a8 eebe 	blx	27e820 <_stack+0x1fe820>
  2d5aa4:	23be      	movs	r3, #190
  2d5aa6:	005b      	lsls	r3, r3, #1
  2d5aa8:	9313      	str	r3, [sp, #76]
  2d5aaa:	900e      	str	r0, [sp, #56]
  2d5aac:	58e0      	ldr	r0, [r4, r3]
  2d5aae:	1c29      	adds	r1, r5, #0
  2d5ab0:	9007      	str	r0, [sp, #28]
  2d5ab2:	9804      	ldr	r0, [sp, #16]
  2d5ab4:	f7a8 eef6 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5ab8:	9908      	ldr	r1, [sp, #32]
  2d5aba:	f7a8 eef4 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5abe:	990e      	ldr	r1, [sp, #56]
  2d5ac0:	f7a9 eb64 	blx	27f18c <_stack+0x1ff18c>
  2d5ac4:	9907      	ldr	r1, [sp, #28]
  2d5ac6:	f7a9 eaf6 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5aca:	1c29      	adds	r1, r5, #0
  2d5acc:	901b      	str	r0, [sp, #108]
  2d5ace:	9803      	ldr	r0, [sp, #12]
  2d5ad0:	f7a9 ea84 	blx	27efdc <_stack+0x1fefdc>
  2d5ad4:	990a      	ldr	r1, [sp, #40]
  2d5ad6:	f7a8 eee6 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5ada:	1c01      	adds	r1, r0, #0
  2d5adc:	4658      	mov	r0, fp
  2d5ade:	f7a9 eb56 	blx	27f18c <_stack+0x1ff18c>
  2d5ae2:	9909      	ldr	r1, [sp, #36]
  2d5ae4:	f7a9 eae6 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5ae8:	901c      	str	r0, [sp, #112]
  2d5aea:	9904      	ldr	r1, [sp, #16]
  2d5aec:	1c28      	adds	r0, r5, #0
  2d5aee:	f7a9 ea76 	blx	27efdc <_stack+0x1fefdc>
  2d5af2:	9908      	ldr	r1, [sp, #32]
  2d5af4:	f7a8 eed6 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5af8:	1c01      	adds	r1, r0, #0
  2d5afa:	980e      	ldr	r0, [sp, #56]
  2d5afc:	f7a9 eb46 	blx	27f18c <_stack+0x1ff18c>
  2d5b00:	9907      	ldr	r1, [sp, #28]
  2d5b02:	f7a9 ead8 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5b06:	21dc      	movs	r1, #220
  2d5b08:	0049      	lsls	r1, r1, #1
  2d5b0a:	9111      	str	r1, [sp, #68]
  2d5b0c:	901d      	str	r0, [sp, #116]
  2d5b0e:	5862      	ldr	r2, [r4, r1]
  2d5b10:	23de      	movs	r3, #222
  2d5b12:	005b      	lsls	r3, r3, #1
  2d5b14:	9312      	str	r3, [sp, #72]
  2d5b16:	9205      	str	r2, [sp, #20]
  2d5b18:	58e0      	ldr	r0, [r4, r3]
  2d5b1a:	4669      	mov	r1, sp
  2d5b1c:	31a8      	adds	r1, #168
  2d5b1e:	9006      	str	r0, [sp, #24]
  2d5b20:	9114      	str	r1, [sp, #80]
  2d5b22:	1c10      	adds	r0, r2, #0
  2d5b24:	1c29      	adds	r1, r5, #0
  2d5b26:	f7a8 eebe 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5b2a:	990a      	ldr	r1, [sp, #40]
  2d5b2c:	f7a8 eeba 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5b30:	1c01      	adds	r1, r0, #0
  2d5b32:	4658      	mov	r0, fp
  2d5b34:	f7a9 eb2a 	blx	27f18c <_stack+0x1ff18c>
  2d5b38:	9909      	ldr	r1, [sp, #36]
  2d5b3a:	f7a9 eabc 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5b3e:	1c29      	adds	r1, r5, #0
  2d5b40:	902a      	str	r0, [sp, #168]
  2d5b42:	9806      	ldr	r0, [sp, #24]
  2d5b44:	f7a8 eeae 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5b48:	9908      	ldr	r1, [sp, #32]
  2d5b4a:	f7a8 eeac 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5b4e:	1c01      	adds	r1, r0, #0
  2d5b50:	980e      	ldr	r0, [sp, #56]
  2d5b52:	f7a9 eb1c 	blx	27f18c <_stack+0x1ff18c>
  2d5b56:	9907      	ldr	r1, [sp, #28]
  2d5b58:	f7a9 eaac 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5b5c:	9a14      	ldr	r2, [sp, #80]
  2d5b5e:	9905      	ldr	r1, [sp, #20]
  2d5b60:	6050      	str	r0, [r2, #4]
  2d5b62:	1c28      	adds	r0, r5, #0
  2d5b64:	f7a9 ea3a 	blx	27efdc <_stack+0x1fefdc>
  2d5b68:	990a      	ldr	r1, [sp, #40]
  2d5b6a:	f7a8 ee9c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5b6e:	1c01      	adds	r1, r0, #0
  2d5b70:	4658      	mov	r0, fp
  2d5b72:	f7a9 eb0c 	blx	27f18c <_stack+0x1ff18c>
  2d5b76:	9909      	ldr	r1, [sp, #36]
  2d5b78:	f7a9 ea9c 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5b7c:	9b14      	ldr	r3, [sp, #80]
  2d5b7e:	6098      	str	r0, [r3, #8]
  2d5b80:	9906      	ldr	r1, [sp, #24]
  2d5b82:	1c28      	adds	r0, r5, #0
  2d5b84:	f7a9 ea2a 	blx	27efdc <_stack+0x1fefdc>
  2d5b88:	9908      	ldr	r1, [sp, #32]
  2d5b8a:	f7a8 ee8c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5b8e:	1c01      	adds	r1, r0, #0
  2d5b90:	980e      	ldr	r0, [sp, #56]
  2d5b92:	f7a9 eafc 	blx	27f18c <_stack+0x1ff18c>
  2d5b96:	9907      	ldr	r1, [sp, #28]
  2d5b98:	f7a9 ea8c 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5b9c:	9914      	ldr	r1, [sp, #80]
  2d5b9e:	9a1b      	ldr	r2, [sp, #108]
  2d5ba0:	9b1c      	ldr	r3, [sp, #112]
  2d5ba2:	60c8      	str	r0, [r1, #12]
  2d5ba4:	981d      	ldr	r0, [sp, #116]
  2d5ba6:	a926      	add	r1, sp, #152
  2d5ba8:	604a      	str	r2, [r1, #4]
  2d5baa:	22c4      	movs	r2, #196
  2d5bac:	608b      	str	r3, [r1, #8]
  2d5bae:	60c8      	str	r0, [r1, #12]
  2d5bb0:	0052      	lsls	r2, r2, #1
  2d5bb2:	18a3      	adds	r3, r4, r2
  2d5bb4:	59a2      	ldr	r2, [r4, r6]
  2d5bb6:	1c20      	adds	r0, r4, #0
  2d5bb8:	9200      	str	r2, [sp, #0]
  2d5bba:	59e2      	ldr	r2, [r4, r7]
  2d5bbc:	9201      	str	r2, [sp, #4]
  2d5bbe:	9a14      	ldr	r2, [sp, #80]
  2d5bc0:	f7f9 fa12 	bl	2cefe8 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii>
  2d5bc4:	991a      	ldr	r1, [sp, #104]
  2d5bc6:	1c28      	adds	r0, r5, #0
  2d5bc8:	f7a9 ea08 	blx	27efdc <_stack+0x1fefdc>
  2d5bcc:	1c05      	adds	r5, r0, #0
  2d5bce:	9815      	ldr	r0, [sp, #84]
  2d5bd0:	9b15      	ldr	r3, [sp, #84]
  2d5bd2:	4641      	mov	r1, r8
  2d5bd4:	6840      	ldr	r0, [r0, #4]
  2d5bd6:	681b      	ldr	r3, [r3, #0]
  2d5bd8:	900b      	str	r0, [sp, #44]
  2d5bda:	5861      	ldr	r1, [r4, r1]
  2d5bdc:	469b      	mov	fp, r3
  2d5bde:	910c      	str	r1, [sp, #48]
  2d5be0:	59a0      	ldr	r0, [r4, r6]
  2d5be2:	f7a8 ee1e 	blx	27e820 <_stack+0x1fe820>
  2d5be6:	4652      	mov	r2, sl
  2d5be8:	900d      	str	r0, [sp, #52]
  2d5bea:	58a2      	ldr	r2, [r4, r2]
  2d5bec:	4658      	mov	r0, fp
  2d5bee:	1c29      	adds	r1, r5, #0
  2d5bf0:	920f      	str	r2, [sp, #60]
  2d5bf2:	f7a8 ee58 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5bf6:	990c      	ldr	r1, [sp, #48]
  2d5bf8:	f7a8 ee54 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5bfc:	990d      	ldr	r1, [sp, #52]
  2d5bfe:	f7a9 eac6 	blx	27f18c <_stack+0x1ff18c>
  2d5c02:	990f      	ldr	r1, [sp, #60]
  2d5c04:	f7a9 ea56 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5c08:	464b      	mov	r3, r9
  2d5c0a:	901e      	str	r0, [sp, #120]
  2d5c0c:	58e3      	ldr	r3, [r4, r3]
  2d5c0e:	59e0      	ldr	r0, [r4, r7]
  2d5c10:	4698      	mov	r8, r3
  2d5c12:	f7a8 ee06 	blx	27e820 <_stack+0x1fe820>
  2d5c16:	4682      	mov	sl, r0
  2d5c18:	9813      	ldr	r0, [sp, #76]
  2d5c1a:	1c29      	adds	r1, r5, #0
  2d5c1c:	5820      	ldr	r0, [r4, r0]
  2d5c1e:	4681      	mov	r9, r0
  2d5c20:	980b      	ldr	r0, [sp, #44]
  2d5c22:	f7a8 ee40 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5c26:	4641      	mov	r1, r8
  2d5c28:	f7a8 ee3c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5c2c:	4651      	mov	r1, sl
  2d5c2e:	f7a9 eaae 	blx	27f18c <_stack+0x1ff18c>
  2d5c32:	4649      	mov	r1, r9
  2d5c34:	f7a9 ea3e 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5c38:	4659      	mov	r1, fp
  2d5c3a:	9013      	str	r0, [sp, #76]
  2d5c3c:	1c28      	adds	r0, r5, #0
  2d5c3e:	f7a9 e9ce 	blx	27efdc <_stack+0x1fefdc>
  2d5c42:	990c      	ldr	r1, [sp, #48]
  2d5c44:	f7a8 ee2e 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5c48:	1c01      	adds	r1, r0, #0
  2d5c4a:	980d      	ldr	r0, [sp, #52]
  2d5c4c:	f7a9 ea9e 	blx	27f18c <_stack+0x1ff18c>
  2d5c50:	990f      	ldr	r1, [sp, #60]
  2d5c52:	f7a9 ea30 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5c56:	9016      	str	r0, [sp, #88]
  2d5c58:	990b      	ldr	r1, [sp, #44]
  2d5c5a:	1c28      	adds	r0, r5, #0
  2d5c5c:	f7a9 e9be 	blx	27efdc <_stack+0x1fefdc>
  2d5c60:	4641      	mov	r1, r8
  2d5c62:	f7a8 ee20 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5c66:	1c01      	adds	r1, r0, #0
  2d5c68:	4650      	mov	r0, sl
  2d5c6a:	f7a9 ea90 	blx	27f18c <_stack+0x1ff18c>
  2d5c6e:	4649      	mov	r1, r9
  2d5c70:	f7a9 ea20 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5c74:	9911      	ldr	r1, [sp, #68]
  2d5c76:	9017      	str	r0, [sp, #92]
  2d5c78:	9a12      	ldr	r2, [sp, #72]
  2d5c7a:	5861      	ldr	r1, [r4, r1]
  2d5c7c:	ab22      	add	r3, sp, #136
  2d5c7e:	469b      	mov	fp, r3
  2d5c80:	9110      	str	r1, [sp, #64]
  2d5c82:	58a2      	ldr	r2, [r4, r2]
  2d5c84:	1c08      	adds	r0, r1, #0
  2d5c86:	1c29      	adds	r1, r5, #0
  2d5c88:	920e      	str	r2, [sp, #56]
  2d5c8a:	f7a8 ee0c 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5c8e:	990c      	ldr	r1, [sp, #48]
  2d5c90:	f7a8 ee08 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5c94:	1c01      	adds	r1, r0, #0
  2d5c96:	980d      	ldr	r0, [sp, #52]
  2d5c98:	f7a9 ea78 	blx	27f18c <_stack+0x1ff18c>
  2d5c9c:	990f      	ldr	r1, [sp, #60]
  2d5c9e:	f7a9 ea0a 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5ca2:	1c29      	adds	r1, r5, #0
  2d5ca4:	9022      	str	r0, [sp, #136]
  2d5ca6:	980e      	ldr	r0, [sp, #56]
  2d5ca8:	f7a8 edfc 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5cac:	4641      	mov	r1, r8
  2d5cae:	f7a8 edfa 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5cb2:	1c01      	adds	r1, r0, #0
  2d5cb4:	4650      	mov	r0, sl
  2d5cb6:	f7a9 ea6a 	blx	27f18c <_stack+0x1ff18c>
  2d5cba:	4649      	mov	r1, r9
  2d5cbc:	f7a9 e9fa 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5cc0:	4659      	mov	r1, fp
  2d5cc2:	6048      	str	r0, [r1, #4]
  2d5cc4:	9910      	ldr	r1, [sp, #64]
  2d5cc6:	1c28      	adds	r0, r5, #0
  2d5cc8:	f7a9 e988 	blx	27efdc <_stack+0x1fefdc>
  2d5ccc:	990c      	ldr	r1, [sp, #48]
  2d5cce:	f7a8 edea 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5cd2:	1c01      	adds	r1, r0, #0
  2d5cd4:	980d      	ldr	r0, [sp, #52]
  2d5cd6:	f7a9 ea5a 	blx	27f18c <_stack+0x1ff18c>
  2d5cda:	990f      	ldr	r1, [sp, #60]
  2d5cdc:	f7a9 e9ea 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5ce0:	465a      	mov	r2, fp
  2d5ce2:	6090      	str	r0, [r2, #8]
  2d5ce4:	990e      	ldr	r1, [sp, #56]
  2d5ce6:	1c28      	adds	r0, r5, #0
  2d5ce8:	f7a9 e978 	blx	27efdc <_stack+0x1fefdc>
  2d5cec:	4641      	mov	r1, r8
  2d5cee:	f7a8 edda 	blx	27e8a4 <_stack+0x1fe8a4>
  2d5cf2:	1c01      	adds	r1, r0, #0
  2d5cf4:	4650      	mov	r0, sl
  2d5cf6:	f7a9 ea4a 	blx	27f18c <_stack+0x1ff18c>
  2d5cfa:	4649      	mov	r1, r9
  2d5cfc:	f7a9 e9da 	blx	27f0b4 <_stack+0x1ff0b4>
  2d5d00:	465b      	mov	r3, fp
  2d5d02:	60d8      	str	r0, [r3, #12]
  2d5d04:	9813      	ldr	r0, [sp, #76]
  2d5d06:	9916      	ldr	r1, [sp, #88]
  2d5d08:	9b17      	ldr	r3, [sp, #92]
  2d5d0a:	aa1e      	add	r2, sp, #120
  2d5d0c:	6050      	str	r0, [r2, #4]
  2d5d0e:	60d3      	str	r3, [r2, #12]
  2d5d10:	6091      	str	r1, [r2, #8]
  2d5d12:	59a1      	ldr	r1, [r4, r6]
  2d5d14:	20ca      	movs	r0, #202
  2d5d16:	0040      	lsls	r0, r0, #1
  2d5d18:	9100      	str	r1, [sp, #0]
  2d5d1a:	59e1      	ldr	r1, [r4, r7]
  2d5d1c:	1823      	adds	r3, r4, r0
  2d5d1e:	1c20      	adds	r0, r4, #0
  2d5d20:	9101      	str	r1, [sp, #4]
  2d5d22:	4659      	mov	r1, fp
  2d5d24:	f7f9 f960 	bl	2cefe8 <_ZN25CCustomBatchGridSceneNode12SViewRectSubERKNS_9SViewRectES2_RNS_13IViewCallbackEii>
  2d5d28:	9918      	ldr	r1, [sp, #96]
  2d5d2a:	22d2      	movs	r2, #210
  2d5d2c:	0052      	lsls	r2, r2, #1
  2d5d2e:	5863      	ldr	r3, [r4, r1]
  2d5d30:	58a1      	ldr	r1, [r4, r2]
  2d5d32:	2000      	movs	r0, #0
  2d5d34:	4680      	mov	r8, r0
  2d5d36:	1ac9      	subs	r1, r1, r3
  2d5d38:	10c9      	asrs	r1, r1, #3
  2d5d3a:	2900      	cmp	r1, #0
  2d5d3c:	d000      	beq.n	2d5d40 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x33c>
  2d5d3e:	e0af      	b.n	2d5ea0 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x49c>
  2d5d40:	9919      	ldr	r1, [sp, #100]
  2d5d42:	22d8      	movs	r2, #216
  2d5d44:	0052      	lsls	r2, r2, #1
  2d5d46:	5863      	ldr	r3, [r4, r1]
  2d5d48:	58a2      	ldr	r2, [r4, r2]
  2d5d4a:	1ad2      	subs	r2, r2, r3
  2d5d4c:	10d2      	asrs	r2, r2, #3
  2d5d4e:	2a00      	cmp	r2, #0
  2d5d50:	d100      	bne.n	2d5d54 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x350>
  2d5d52:	e099      	b.n	2d5e88 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x484>
  2d5d54:	2200      	movs	r2, #0
  2d5d56:	20c0      	movs	r0, #192
  2d5d58:	0041      	lsls	r1, r0, #1
  2d5d5a:	4692      	mov	sl, r2
  2d5d5c:	22b0      	movs	r2, #176
  2d5d5e:	0050      	lsls	r0, r2, #1
  2d5d60:	4689      	mov	r9, r1
  2d5d62:	22d8      	movs	r2, #216
  2d5d64:	21d6      	movs	r1, #214
  2d5d66:	27c2      	movs	r7, #194
  2d5d68:	0049      	lsls	r1, r1, #1
  2d5d6a:	0052      	lsls	r2, r2, #1
  2d5d6c:	4683      	mov	fp, r0
  2d5d6e:	007f      	lsls	r7, r7, #1
  2d5d70:	910c      	str	r1, [sp, #48]
  2d5d72:	920d      	str	r2, [sp, #52]
  2d5d74:	4650      	mov	r0, sl
  2d5d76:	00c2      	lsls	r2, r0, #3
  2d5d78:	189b      	adds	r3, r3, r2
  2d5d7a:	681d      	ldr	r5, [r3, #0]
  2d5d7c:	685e      	ldr	r6, [r3, #4]
  2d5d7e:	1c20      	adds	r0, r4, #0
  2d5d80:	1c29      	adds	r1, r5, #0
  2d5d82:	1c32      	adds	r2, r6, #0
  2d5d84:	f7fe f984 	bl	2d4090 <_ZN25CCustomBatchGridSceneNode11setReleasedEii>
  2d5d88:	4659      	mov	r1, fp
  2d5d8a:	5863      	ldr	r3, [r4, r1]
  2d5d8c:	464a      	mov	r2, r9
  2d5d8e:	435d      	muls	r5, r3
  2d5d90:	19ae      	adds	r6, r5, r6
  2d5d92:	0073      	lsls	r3, r6, #1
  2d5d94:	199e      	adds	r6, r3, r6
  2d5d96:	58a3      	ldr	r3, [r4, r2]
  2d5d98:	00b6      	lsls	r6, r6, #2
  2d5d9a:	199b      	adds	r3, r3, r6
  2d5d9c:	681d      	ldr	r5, [r3, #0]
  2d5d9e:	685b      	ldr	r3, [r3, #4]
  2d5da0:	4698      	mov	r8, r3
  2d5da2:	4545      	cmp	r5, r8
  2d5da4:	d10c      	bne.n	2d5dc0 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3bc>
  2d5da6:	e01e      	b.n	2d5de6 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3e2>
  2d5da8:	59e3      	ldr	r3, [r4, r7]
  2d5daa:	0076      	lsls	r6, r6, #1
  2d5dac:	199e      	adds	r6, r3, r6
  2d5dae:	7833      	ldrb	r3, [r6, #0]
  2d5db0:	2b01      	cmp	r3, #1
  2d5db2:	d100      	bne.n	2d5db6 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3b2>
  2d5db4:	e06f      	b.n	2d5e96 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x492>
  2d5db6:	2b00      	cmp	r3, #0
  2d5db8:	d110      	bne.n	2d5ddc <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3d8>
  2d5dba:	3504      	adds	r5, #4
  2d5dbc:	4545      	cmp	r5, r8
  2d5dbe:	d012      	beq.n	2d5de6 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3e2>
  2d5dc0:	682b      	ldr	r3, [r5, #0]
  2d5dc2:	1c20      	adds	r0, r4, #0
  2d5dc4:	685e      	ldr	r6, [r3, #4]
  2d5dc6:	1c31      	adds	r1, r6, #0
  2d5dc8:	f7ff fd5e 	bl	2d5888 <_ZNK25CCustomBatchGridSceneNode9doReleaseEPv>
  2d5dcc:	2800      	cmp	r0, #0
  2d5dce:	d1eb      	bne.n	2d5da8 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3a4>
  2d5dd0:	59e3      	ldr	r3, [r4, r7]
  2d5dd2:	0076      	lsls	r6, r6, #1
  2d5dd4:	199e      	adds	r6, r3, r6
  2d5dd6:	7833      	ldrb	r3, [r6, #0]
  2d5dd8:	2b00      	cmp	r3, #0
  2d5dda:	d0ee      	beq.n	2d5dba <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3b6>
  2d5ddc:	3b01      	subs	r3, #1
  2d5dde:	3504      	adds	r5, #4
  2d5de0:	7033      	strb	r3, [r6, #0]
  2d5de2:	4545      	cmp	r5, r8
  2d5de4:	d1ec      	bne.n	2d5dc0 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3bc>
  2d5de6:	980c      	ldr	r0, [sp, #48]
  2d5de8:	990d      	ldr	r1, [sp, #52]
  2d5dea:	2301      	movs	r3, #1
  2d5dec:	449a      	add	sl, r3
  2d5dee:	5862      	ldr	r2, [r4, r1]
  2d5df0:	5823      	ldr	r3, [r4, r0]
  2d5df2:	1ad2      	subs	r2, r2, r3
  2d5df4:	10d2      	asrs	r2, r2, #3
  2d5df6:	4592      	cmp	sl, r2
  2d5df8:	d3bc      	bcc.n	2d5d74 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x370>
  2d5dfa:	21d0      	movs	r1, #208
  2d5dfc:	22d2      	movs	r2, #210
  2d5dfe:	0049      	lsls	r1, r1, #1
  2d5e00:	0052      	lsls	r2, r2, #1
  2d5e02:	5863      	ldr	r3, [r4, r1]
  2d5e04:	58a0      	ldr	r0, [r4, r2]
  2d5e06:	1ac0      	subs	r0, r0, r3
  2d5e08:	10c0      	asrs	r0, r0, #3
  2d5e0a:	2800      	cmp	r0, #0
  2d5e0c:	d02f      	beq.n	2d5e6e <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x46a>
  2d5e0e:	27b0      	movs	r7, #176
  2d5e10:	007f      	lsls	r7, r7, #1
  2d5e12:	20c0      	movs	r0, #192
  2d5e14:	0040      	lsls	r0, r0, #1
  2d5e16:	25c2      	movs	r5, #194
  2d5e18:	4690      	mov	r8, r2
  2d5e1a:	1c3a      	adds	r2, r7, #0
  2d5e1c:	2600      	movs	r6, #0
  2d5e1e:	006d      	lsls	r5, r5, #1
  2d5e20:	468a      	mov	sl, r1
  2d5e22:	1c07      	adds	r7, r0, #0
  2d5e24:	4694      	mov	ip, r2
  2d5e26:	00f2      	lsls	r2, r6, #3
  2d5e28:	189a      	adds	r2, r3, r2
  2d5e2a:	4660      	mov	r0, ip
  2d5e2c:	6813      	ldr	r3, [r2, #0]
  2d5e2e:	5821      	ldr	r1, [r4, r0]
  2d5e30:	6852      	ldr	r2, [r2, #4]
  2d5e32:	434b      	muls	r3, r1
  2d5e34:	189b      	adds	r3, r3, r2
  2d5e36:	005a      	lsls	r2, r3, #1
  2d5e38:	18d3      	adds	r3, r2, r3
  2d5e3a:	59e2      	ldr	r2, [r4, r7]
  2d5e3c:	009b      	lsls	r3, r3, #2
  2d5e3e:	18d2      	adds	r2, r2, r3
  2d5e40:	6813      	ldr	r3, [r2, #0]
  2d5e42:	6850      	ldr	r0, [r2, #4]
  2d5e44:	4283      	cmp	r3, r0
  2d5e46:	d009      	beq.n	2d5e5c <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x458>
  2d5e48:	cb04      	ldmia	r3!, {r2}
  2d5e4a:	5961      	ldr	r1, [r4, r5]
  2d5e4c:	6852      	ldr	r2, [r2, #4]
  2d5e4e:	0052      	lsls	r2, r2, #1
  2d5e50:	188a      	adds	r2, r1, r2
  2d5e52:	7851      	ldrb	r1, [r2, #1]
  2d5e54:	3901      	subs	r1, #1
  2d5e56:	7051      	strb	r1, [r2, #1]
  2d5e58:	4283      	cmp	r3, r0
  2d5e5a:	d1f5      	bne.n	2d5e48 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x444>
  2d5e5c:	4651      	mov	r1, sl
  2d5e5e:	4640      	mov	r0, r8
  2d5e60:	5863      	ldr	r3, [r4, r1]
  2d5e62:	5822      	ldr	r2, [r4, r0]
  2d5e64:	3601      	adds	r6, #1
  2d5e66:	1ad2      	subs	r2, r2, r3
  2d5e68:	10d2      	asrs	r2, r2, #3
  2d5e6a:	4296      	cmp	r6, r2
  2d5e6c:	d3db      	bcc.n	2d5e26 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x422>
  2d5e6e:	9915      	ldr	r1, [sp, #84]
  2d5e70:	23dc      	movs	r3, #220
  2d5e72:	005b      	lsls	r3, r3, #1
  2d5e74:	680a      	ldr	r2, [r1, #0]
  2d5e76:	50e2      	str	r2, [r4, r3]
  2d5e78:	684a      	ldr	r2, [r1, #4]
  2d5e7a:	23de      	movs	r3, #222
  2d5e7c:	005b      	lsls	r3, r3, #1
  2d5e7e:	50e2      	str	r2, [r4, r3]
  2d5e80:	688a      	ldr	r2, [r1, #8]
  2d5e82:	23e0      	movs	r3, #224
  2d5e84:	005b      	lsls	r3, r3, #1
  2d5e86:	50e2      	str	r2, [r4, r3]
  2d5e88:	b033      	add	sp, #204
  2d5e8a:	bc3c      	pop	{r2, r3, r4, r5}
  2d5e8c:	4690      	mov	r8, r2
  2d5e8e:	4699      	mov	r9, r3
  2d5e90:	46a2      	mov	sl, r4
  2d5e92:	46ab      	mov	fp, r5
  2d5e94:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2d5e96:	7872      	ldrb	r2, [r6, #1]
  2d5e98:	2a00      	cmp	r2, #0
  2d5e9a:	d19f      	bne.n	2d5ddc <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3d8>
  2d5e9c:	7032      	strb	r2, [r6, #0]
  2d5e9e:	e78c      	b.n	2d5dba <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3b6>
  2d5ea0:	20c0      	movs	r0, #192
  2d5ea2:	0041      	lsls	r1, r0, #1
  2d5ea4:	26c2      	movs	r6, #194
  2d5ea6:	468a      	mov	sl, r1
  2d5ea8:	46b9      	mov	r9, r7
  2d5eaa:	0076      	lsls	r6, r6, #1
  2d5eac:	4693      	mov	fp, r2
  2d5eae:	1c25      	adds	r5, r4, #0
  2d5eb0:	4640      	mov	r0, r8
  2d5eb2:	00c2      	lsls	r2, r0, #3
  2d5eb4:	189b      	adds	r3, r3, r2
  2d5eb6:	681c      	ldr	r4, [r3, #0]
  2d5eb8:	685f      	ldr	r7, [r3, #4]
  2d5eba:	1c28      	adds	r0, r5, #0
  2d5ebc:	1c21      	adds	r1, r4, #0
  2d5ebe:	1c3a      	adds	r2, r7, #0
  2d5ec0:	f7fe f8be 	bl	2d4040 <_ZN25CCustomBatchGridSceneNode9setLoadedEii>
  2d5ec4:	4649      	mov	r1, r9
  2d5ec6:	586b      	ldr	r3, [r5, r1]
  2d5ec8:	4652      	mov	r2, sl
  2d5eca:	435c      	muls	r4, r3
  2d5ecc:	19e7      	adds	r7, r4, r7
  2d5ece:	007b      	lsls	r3, r7, #1
  2d5ed0:	19df      	adds	r7, r3, r7
  2d5ed2:	58ab      	ldr	r3, [r5, r2]
  2d5ed4:	00bf      	lsls	r7, r7, #2
  2d5ed6:	19db      	adds	r3, r3, r7
  2d5ed8:	681c      	ldr	r4, [r3, #0]
  2d5eda:	685f      	ldr	r7, [r3, #4]
  2d5edc:	42bc      	cmp	r4, r7
  2d5ede:	d015      	beq.n	2d5f0c <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x508>
  2d5ee0:	6821      	ldr	r1, [r4, #0]
  2d5ee2:	1c28      	adds	r0, r5, #0
  2d5ee4:	f7ff fd0a 	bl	2d58fc <_ZN25CCustomBatchGridSceneNode8doStreamEPN6glitch5scene10CBatchMesh8SSegmentE>
  2d5ee8:	2800      	cmp	r0, #0
  2d5eea:	d00c      	beq.n	2d5f06 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x502>
  2d5eec:	6823      	ldr	r3, [r4, #0]
  2d5eee:	59aa      	ldr	r2, [r5, r6]
  2d5ef0:	685b      	ldr	r3, [r3, #4]
  2d5ef2:	005b      	lsls	r3, r3, #1
  2d5ef4:	18d2      	adds	r2, r2, r3
  2d5ef6:	7811      	ldrb	r1, [r2, #0]
  2d5ef8:	3101      	adds	r1, #1
  2d5efa:	7011      	strb	r1, [r2, #0]
  2d5efc:	59aa      	ldr	r2, [r5, r6]
  2d5efe:	18d3      	adds	r3, r2, r3
  2d5f00:	785a      	ldrb	r2, [r3, #1]
  2d5f02:	3201      	adds	r2, #1
  2d5f04:	705a      	strb	r2, [r3, #1]
  2d5f06:	3404      	adds	r4, #4
  2d5f08:	42bc      	cmp	r4, r7
  2d5f0a:	d1e9      	bne.n	2d5ee0 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x4dc>
  2d5f0c:	20d0      	movs	r0, #208
  2d5f0e:	2301      	movs	r3, #1
  2d5f10:	0040      	lsls	r0, r0, #1
  2d5f12:	4659      	mov	r1, fp
  2d5f14:	4498      	add	r8, r3
  2d5f16:	586a      	ldr	r2, [r5, r1]
  2d5f18:	582b      	ldr	r3, [r5, r0]
  2d5f1a:	1ad2      	subs	r2, r2, r3
  2d5f1c:	10d2      	asrs	r2, r2, #3
  2d5f1e:	4590      	cmp	r8, r2
  2d5f20:	d3c6      	bcc.n	2d5eb0 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x4ac>
  2d5f22:	23d6      	movs	r3, #214
  2d5f24:	22d8      	movs	r2, #216
  2d5f26:	005b      	lsls	r3, r3, #1
  2d5f28:	0052      	lsls	r2, r2, #1
  2d5f2a:	58eb      	ldr	r3, [r5, r3]
  2d5f2c:	58aa      	ldr	r2, [r5, r2]
  2d5f2e:	1c2c      	adds	r4, r5, #0
  2d5f30:	1ad2      	subs	r2, r2, r3
  2d5f32:	10d2      	asrs	r2, r2, #3
  2d5f34:	2a00      	cmp	r2, #0
  2d5f36:	d000      	beq.n	2d5f3a <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x536>
  2d5f38:	e70c      	b.n	2d5d54 <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x350>
  2d5f3a:	e75e      	b.n	2d5dfa <_ZN25CCustomBatchGridSceneNode11updateCellsERN6glitch4core8vector3dIfEEff+0x3f6>
