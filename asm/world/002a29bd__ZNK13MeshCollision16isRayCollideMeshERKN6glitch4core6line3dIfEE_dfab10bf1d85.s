/* _ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE
 * MeshCollision::isRayCollideMesh(glitch::core::line3d<float> const&) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66984
 * Address: 0x002a29bd  Size: 0x4cc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:MeshCollision
 * Source file candidate: MeshCollision.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66984
 * Status: analysis listing
 */

002a29bc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE>:
  2a29bc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2a29be:	465f      	mov	r7, fp
  2a29c0:	4656      	mov	r6, sl
  2a29c2:	464d      	mov	r5, r9
  2a29c4:	4644      	mov	r4, r8
  2a29c6:	b4f0      	push	{r4, r5, r6, r7}
  2a29c8:	b0b3      	sub	sp, #204
  2a29ca:	ac0e      	add	r4, sp, #56
  2a29cc:	1c0d      	adds	r5, r1, #0
  2a29ce:	4680      	mov	r8, r0
  2a29d0:	2100      	movs	r1, #0
  2a29d2:	1c20      	adds	r0, r4, #0
  2a29d4:	2240      	movs	r2, #64
  2a29d6:	f7db efc0 	blx	27e958 <_stack+0x1fe958>
  2a29da:	23fe      	movs	r3, #254
  2a29dc:	059b      	lsls	r3, r3, #22
  2a29de:	6163      	str	r3, [r4, #20]
  2a29e0:	62a3      	str	r3, [r4, #40]
  2a29e2:	63e3      	str	r3, [r4, #60]
  2a29e4:	930e      	str	r3, [sp, #56]
  2a29e6:	2201      	movs	r2, #1
  2a29e8:	2340      	movs	r3, #64
  2a29ea:	54e2      	strb	r2, [r4, r3]
  2a29ec:	4641      	mov	r1, r8
  2a29ee:	6808      	ldr	r0, [r1, #0]
  2a29f0:	af28      	add	r7, sp, #160
  2a29f2:	6803      	ldr	r3, [r0, #0]
  2a29f4:	6b9b      	ldr	r3, [r3, #56]
  2a29f6:	4798      	blx	r3
  2a29f8:	1c21      	adds	r1, r4, #0
  2a29fa:	f7e1 ffcf 	bl	28499c <_ZNK6glitch4core8CMatrix4IfE10getInverseERS2_>
  2a29fe:	68e8      	ldr	r0, [r5, #12]
  2a2a00:	682e      	ldr	r6, [r5, #0]
  2a2a02:	686a      	ldr	r2, [r5, #4]
  2a2a04:	68ab      	ldr	r3, [r5, #8]
  2a2a06:	9001      	str	r0, [sp, #4]
  2a2a08:	6929      	ldr	r1, [r5, #16]
  2a2a0a:	6b20      	ldr	r0, [r4, #48]
  2a2a0c:	4692      	mov	sl, r2
  2a2a0e:	4699      	mov	r9, r3
  2a2a10:	6922      	ldr	r2, [r4, #16]
  2a2a12:	6a23      	ldr	r3, [r4, #32]
  2a2a14:	9100      	str	r1, [sp, #0]
  2a2a16:	696d      	ldr	r5, [r5, #20]
  2a2a18:	990e      	ldr	r1, [sp, #56]
  2a2a1a:	9005      	str	r0, [sp, #20]
  2a2a1c:	1c30      	adds	r0, r6, #0
  2a2a1e:	9203      	str	r2, [sp, #12]
  2a2a20:	9304      	str	r3, [sp, #16]
  2a2a22:	f7dc ebb4 	blx	27f18c <_stack+0x1ff18c>
  2a2a26:	46ab      	mov	fp, r5
  2a2a28:	9903      	ldr	r1, [sp, #12]
  2a2a2a:	1c05      	adds	r5, r0, #0
  2a2a2c:	4650      	mov	r0, sl
  2a2a2e:	f7dc ebae 	blx	27f18c <_stack+0x1ff18c>
  2a2a32:	1c01      	adds	r1, r0, #0
  2a2a34:	1c28      	adds	r0, r5, #0
  2a2a36:	f7dc ead2 	blx	27efdc <_stack+0x1fefdc>
  2a2a3a:	9904      	ldr	r1, [sp, #16]
  2a2a3c:	1c05      	adds	r5, r0, #0
  2a2a3e:	4648      	mov	r0, r9
  2a2a40:	f7dc eba4 	blx	27f18c <_stack+0x1ff18c>
  2a2a44:	1c01      	adds	r1, r0, #0
  2a2a46:	1c28      	adds	r0, r5, #0
  2a2a48:	f7dc eac8 	blx	27efdc <_stack+0x1fefdc>
  2a2a4c:	9905      	ldr	r1, [sp, #20]
  2a2a4e:	f7dc eac6 	blx	27efdc <_stack+0x1fefdc>
  2a2a52:	6861      	ldr	r1, [r4, #4]
  2a2a54:	6962      	ldr	r2, [r4, #20]
  2a2a56:	6a63      	ldr	r3, [r4, #36]
  2a2a58:	1c05      	adds	r5, r0, #0
  2a2a5a:	9106      	str	r1, [sp, #24]
  2a2a5c:	6b60      	ldr	r0, [r4, #52]
  2a2a5e:	68a1      	ldr	r1, [r4, #8]
  2a2a60:	9207      	str	r2, [sp, #28]
  2a2a62:	9308      	str	r3, [sp, #32]
  2a2a64:	69a2      	ldr	r2, [r4, #24]
  2a2a66:	6aa3      	ldr	r3, [r4, #40]
  2a2a68:	6ba4      	ldr	r4, [r4, #56]
  2a2a6a:	920b      	str	r2, [sp, #44]
  2a2a6c:	930c      	str	r3, [sp, #48]
  2a2a6e:	9009      	str	r0, [sp, #36]
  2a2a70:	910a      	str	r1, [sp, #40]
  2a2a72:	1c30      	adds	r0, r6, #0
  2a2a74:	940d      	str	r4, [sp, #52]
  2a2a76:	9906      	ldr	r1, [sp, #24]
  2a2a78:	9528      	str	r5, [sp, #160]
  2a2a7a:	f7dc eb88 	blx	27f18c <_stack+0x1ff18c>
  2a2a7e:	9907      	ldr	r1, [sp, #28]
  2a2a80:	1c04      	adds	r4, r0, #0
  2a2a82:	4650      	mov	r0, sl
  2a2a84:	f7dc eb82 	blx	27f18c <_stack+0x1ff18c>
  2a2a88:	1c01      	adds	r1, r0, #0
  2a2a8a:	1c20      	adds	r0, r4, #0
  2a2a8c:	f7dc eaa6 	blx	27efdc <_stack+0x1fefdc>
  2a2a90:	9908      	ldr	r1, [sp, #32]
  2a2a92:	1c04      	adds	r4, r0, #0
  2a2a94:	4648      	mov	r0, r9
  2a2a96:	f7dc eb7a 	blx	27f18c <_stack+0x1ff18c>
  2a2a9a:	1c01      	adds	r1, r0, #0
  2a2a9c:	1c20      	adds	r0, r4, #0
  2a2a9e:	f7dc ea9e 	blx	27efdc <_stack+0x1fefdc>
  2a2aa2:	9909      	ldr	r1, [sp, #36]
  2a2aa4:	f7dc ea9a 	blx	27efdc <_stack+0x1fefdc>
  2a2aa8:	990a      	ldr	r1, [sp, #40]
  2a2aaa:	6078      	str	r0, [r7, #4]
  2a2aac:	1c30      	adds	r0, r6, #0
  2a2aae:	f7dc eb6e 	blx	27f18c <_stack+0x1ff18c>
  2a2ab2:	990b      	ldr	r1, [sp, #44]
  2a2ab4:	1c04      	adds	r4, r0, #0
  2a2ab6:	4650      	mov	r0, sl
  2a2ab8:	f7dc eb68 	blx	27f18c <_stack+0x1ff18c>
  2a2abc:	1c01      	adds	r1, r0, #0
  2a2abe:	1c20      	adds	r0, r4, #0
  2a2ac0:	f7dc ea8c 	blx	27efdc <_stack+0x1fefdc>
  2a2ac4:	990c      	ldr	r1, [sp, #48]
  2a2ac6:	1c04      	adds	r4, r0, #0
  2a2ac8:	4648      	mov	r0, r9
  2a2aca:	f7dc eb60 	blx	27f18c <_stack+0x1ff18c>
  2a2ace:	1c01      	adds	r1, r0, #0
  2a2ad0:	1c20      	adds	r0, r4, #0
  2a2ad2:	f7dc ea84 	blx	27efdc <_stack+0x1fefdc>
  2a2ad6:	990d      	ldr	r1, [sp, #52]
  2a2ad8:	f7dc ea80 	blx	27efdc <_stack+0x1fefdc>
  2a2adc:	990e      	ldr	r1, [sp, #56]
  2a2ade:	60b8      	str	r0, [r7, #8]
  2a2ae0:	9801      	ldr	r0, [sp, #4]
  2a2ae2:	f7dc eb54 	blx	27f18c <_stack+0x1ff18c>
  2a2ae6:	9903      	ldr	r1, [sp, #12]
  2a2ae8:	1c04      	adds	r4, r0, #0
  2a2aea:	9800      	ldr	r0, [sp, #0]
  2a2aec:	f7dc eb4e 	blx	27f18c <_stack+0x1ff18c>
  2a2af0:	1c01      	adds	r1, r0, #0
  2a2af2:	1c20      	adds	r0, r4, #0
  2a2af4:	f7dc ea72 	blx	27efdc <_stack+0x1fefdc>
  2a2af8:	9904      	ldr	r1, [sp, #16]
  2a2afa:	1c04      	adds	r4, r0, #0
  2a2afc:	4658      	mov	r0, fp
  2a2afe:	f7dc eb46 	blx	27f18c <_stack+0x1ff18c>
  2a2b02:	1c01      	adds	r1, r0, #0
  2a2b04:	1c20      	adds	r0, r4, #0
  2a2b06:	f7dc ea6a 	blx	27efdc <_stack+0x1fefdc>
  2a2b0a:	1c01      	adds	r1, r0, #0
  2a2b0c:	9805      	ldr	r0, [sp, #20]
  2a2b0e:	f7dc ea66 	blx	27efdc <_stack+0x1fefdc>
  2a2b12:	9906      	ldr	r1, [sp, #24]
  2a2b14:	1c04      	adds	r4, r0, #0
  2a2b16:	60f8      	str	r0, [r7, #12]
  2a2b18:	9801      	ldr	r0, [sp, #4]
  2a2b1a:	f7dc eb38 	blx	27f18c <_stack+0x1ff18c>
  2a2b1e:	9907      	ldr	r1, [sp, #28]
  2a2b20:	1c06      	adds	r6, r0, #0
  2a2b22:	9800      	ldr	r0, [sp, #0]
  2a2b24:	f7dc eb32 	blx	27f18c <_stack+0x1ff18c>
  2a2b28:	1c01      	adds	r1, r0, #0
  2a2b2a:	1c30      	adds	r0, r6, #0
  2a2b2c:	f7dc ea56 	blx	27efdc <_stack+0x1fefdc>
  2a2b30:	9908      	ldr	r1, [sp, #32]
  2a2b32:	1c06      	adds	r6, r0, #0
  2a2b34:	4658      	mov	r0, fp
  2a2b36:	f7dc eb2a 	blx	27f18c <_stack+0x1ff18c>
  2a2b3a:	1c01      	adds	r1, r0, #0
  2a2b3c:	1c30      	adds	r0, r6, #0
  2a2b3e:	f7dc ea4e 	blx	27efdc <_stack+0x1fefdc>
  2a2b42:	1c01      	adds	r1, r0, #0
  2a2b44:	9809      	ldr	r0, [sp, #36]
  2a2b46:	f7dc ea4a 	blx	27efdc <_stack+0x1fefdc>
  2a2b4a:	6138      	str	r0, [r7, #16]
  2a2b4c:	990a      	ldr	r1, [sp, #40]
  2a2b4e:	9801      	ldr	r0, [sp, #4]
  2a2b50:	f7dc eb1c 	blx	27f18c <_stack+0x1ff18c>
  2a2b54:	990b      	ldr	r1, [sp, #44]
  2a2b56:	1c06      	adds	r6, r0, #0
  2a2b58:	9800      	ldr	r0, [sp, #0]
  2a2b5a:	f7dc eb18 	blx	27f18c <_stack+0x1ff18c>
  2a2b5e:	1c01      	adds	r1, r0, #0
  2a2b60:	1c30      	adds	r0, r6, #0
  2a2b62:	f7dc ea3c 	blx	27efdc <_stack+0x1fefdc>
  2a2b66:	990c      	ldr	r1, [sp, #48]
  2a2b68:	1c06      	adds	r6, r0, #0
  2a2b6a:	4658      	mov	r0, fp
  2a2b6c:	f7dc eb0e 	blx	27f18c <_stack+0x1ff18c>
  2a2b70:	1c01      	adds	r1, r0, #0
  2a2b72:	1c30      	adds	r0, r6, #0
  2a2b74:	f7dc ea32 	blx	27efdc <_stack+0x1fefdc>
  2a2b78:	1c01      	adds	r1, r0, #0
  2a2b7a:	980d      	ldr	r0, [sp, #52]
  2a2b7c:	f7dc ea2e 	blx	27efdc <_stack+0x1fefdc>
  2a2b80:	1c21      	adds	r1, r4, #0
  2a2b82:	6178      	str	r0, [r7, #20]
  2a2b84:	1c28      	adds	r0, r5, #0
  2a2b86:	f7dc e82c 	blx	27ebe0 <_stack+0x1febe0>
  2a2b8a:	2800      	cmp	r0, #0
  2a2b8c:	d100      	bne.n	2a2b90 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x1d4>
  2a2b8e:	1c25      	adds	r5, r4, #0
  2a2b90:	4640      	mov	r0, r8
  2a2b92:	6085      	str	r5, [r0, #8]
  2a2b94:	9d28      	ldr	r5, [sp, #160]
  2a2b96:	68fc      	ldr	r4, [r7, #12]
  2a2b98:	1c28      	adds	r0, r5, #0
  2a2b9a:	1c21      	adds	r1, r4, #0
  2a2b9c:	f7dc e820 	blx	27ebe0 <_stack+0x1febe0>
  2a2ba0:	2800      	cmp	r0, #0
  2a2ba2:	d100      	bne.n	2a2ba6 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x1ea>
  2a2ba4:	1c2c      	adds	r4, r5, #0
  2a2ba6:	4641      	mov	r1, r8
  2a2ba8:	60cc      	str	r4, [r1, #12]
  2a2baa:	687c      	ldr	r4, [r7, #4]
  2a2bac:	693d      	ldr	r5, [r7, #16]
  2a2bae:	1c20      	adds	r0, r4, #0
  2a2bb0:	1c29      	adds	r1, r5, #0
  2a2bb2:	f7dc e816 	blx	27ebe0 <_stack+0x1febe0>
  2a2bb6:	2800      	cmp	r0, #0
  2a2bb8:	d100      	bne.n	2a2bbc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x200>
  2a2bba:	1c2c      	adds	r4, r5, #0
  2a2bbc:	4642      	mov	r2, r8
  2a2bbe:	6114      	str	r4, [r2, #16]
  2a2bc0:	687d      	ldr	r5, [r7, #4]
  2a2bc2:	693c      	ldr	r4, [r7, #16]
  2a2bc4:	1c28      	adds	r0, r5, #0
  2a2bc6:	1c21      	adds	r1, r4, #0
  2a2bc8:	f7dc e80a 	blx	27ebe0 <_stack+0x1febe0>
  2a2bcc:	2800      	cmp	r0, #0
  2a2bce:	d100      	bne.n	2a2bd2 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x216>
  2a2bd0:	1c2c      	adds	r4, r5, #0
  2a2bd2:	4643      	mov	r3, r8
  2a2bd4:	615c      	str	r4, [r3, #20]
  2a2bd6:	68bc      	ldr	r4, [r7, #8]
  2a2bd8:	697d      	ldr	r5, [r7, #20]
  2a2bda:	1c20      	adds	r0, r4, #0
  2a2bdc:	1c29      	adds	r1, r5, #0
  2a2bde:	f7dc e800 	blx	27ebe0 <_stack+0x1febe0>
  2a2be2:	2800      	cmp	r0, #0
  2a2be4:	d100      	bne.n	2a2be8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x22c>
  2a2be6:	1c2c      	adds	r4, r5, #0
  2a2be8:	4640      	mov	r0, r8
  2a2bea:	6184      	str	r4, [r0, #24]
  2a2bec:	68bd      	ldr	r5, [r7, #8]
  2a2bee:	697c      	ldr	r4, [r7, #20]
  2a2bf0:	1c28      	adds	r0, r5, #0
  2a2bf2:	1c21      	adds	r1, r4, #0
  2a2bf4:	f7db eff4 	blx	27ebe0 <_stack+0x1febe0>
  2a2bf8:	2800      	cmp	r0, #0
  2a2bfa:	d100      	bne.n	2a2bfe <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x242>
  2a2bfc:	1c2c      	adds	r4, r5, #0
  2a2bfe:	4641      	mov	r1, r8
  2a2c00:	61cc      	str	r4, [r1, #28]
  2a2c02:	6879      	ldr	r1, [r7, #4]
  2a2c04:	6938      	ldr	r0, [r7, #16]
  2a2c06:	f7db ee4e 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2c0a:	68b9      	ldr	r1, [r7, #8]
  2a2c0c:	1c05      	adds	r5, r0, #0
  2a2c0e:	6978      	ldr	r0, [r7, #20]
  2a2c10:	f7db ee48 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2c14:	9928      	ldr	r1, [sp, #160]
  2a2c16:	1c06      	adds	r6, r0, #0
  2a2c18:	68f8      	ldr	r0, [r7, #12]
  2a2c1a:	f7db ee44 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2c1e:	ac2e      	add	r4, sp, #184
  2a2c20:	6065      	str	r5, [r4, #4]
  2a2c22:	60a6      	str	r6, [r4, #8]
  2a2c24:	902e      	str	r0, [sp, #184]
  2a2c26:	1c20      	adds	r0, r4, #0
  2a2c28:	f7ed f926 	bl	28fe78 <_ZN6glitch4core8vector3dIfE9normalizeEv>
  2a2c2c:	6803      	ldr	r3, [r0, #0]
  2a2c2e:	4642      	mov	r2, r8
  2a2c30:	6253      	str	r3, [r2, #36]
  2a2c32:	6843      	ldr	r3, [r0, #4]
  2a2c34:	68f9      	ldr	r1, [r7, #12]
  2a2c36:	6293      	str	r3, [r2, #40]
  2a2c38:	6883      	ldr	r3, [r0, #8]
  2a2c3a:	9828      	ldr	r0, [sp, #160]
  2a2c3c:	62d3      	str	r3, [r2, #44]
  2a2c3e:	f7db ee32 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2c42:	6939      	ldr	r1, [r7, #16]
  2a2c44:	1c04      	adds	r4, r0, #0
  2a2c46:	6878      	ldr	r0, [r7, #4]
  2a2c48:	f7db ee2c 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2c4c:	6979      	ldr	r1, [r7, #20]
  2a2c4e:	1c05      	adds	r5, r0, #0
  2a2c50:	68b8      	ldr	r0, [r7, #8]
  2a2c52:	f7db ee28 	blx	27e8a4 <_stack+0x1fe8a4>
  2a2c56:	1c21      	adds	r1, r4, #0
  2a2c58:	1c06      	adds	r6, r0, #0
  2a2c5a:	1c20      	adds	r0, r4, #0
  2a2c5c:	f7dc ea96 	blx	27f18c <_stack+0x1ff18c>
  2a2c60:	1c29      	adds	r1, r5, #0
  2a2c62:	1c04      	adds	r4, r0, #0
  2a2c64:	1c28      	adds	r0, r5, #0
  2a2c66:	f7dc ea92 	blx	27f18c <_stack+0x1ff18c>
  2a2c6a:	1c01      	adds	r1, r0, #0
  2a2c6c:	1c20      	adds	r0, r4, #0
  2a2c6e:	f7dc e9b6 	blx	27efdc <_stack+0x1fefdc>
  2a2c72:	1c31      	adds	r1, r6, #0
  2a2c74:	1c04      	adds	r4, r0, #0
  2a2c76:	1c30      	adds	r0, r6, #0
  2a2c78:	f7dc ea88 	blx	27f18c <_stack+0x1ff18c>
  2a2c7c:	1c01      	adds	r1, r0, #0
  2a2c7e:	1c20      	adds	r0, r4, #0
  2a2c80:	f7dc e9ac 	blx	27efdc <_stack+0x1fefdc>
  2a2c84:	4643      	mov	r3, r8
  2a2c86:	6218      	str	r0, [r3, #32]
  2a2c88:	6858      	ldr	r0, [r3, #4]
  2a2c8a:	6803      	ldr	r3, [r0, #0]
  2a2c8c:	691b      	ldr	r3, [r3, #16]
  2a2c8e:	4798      	blx	r3
  2a2c90:	9009      	str	r0, [sp, #36]
  2a2c92:	4640      	mov	r0, r8
  2a2c94:	6840      	ldr	r0, [r0, #4]
  2a2c96:	9004      	str	r0, [sp, #16]
  2a2c98:	2800      	cmp	r0, #0
  2a2c9a:	d002      	beq.n	2a2ca2 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x2e6>
  2a2c9c:	6843      	ldr	r3, [r0, #4]
  2a2c9e:	3301      	adds	r3, #1
  2a2ca0:	6043      	str	r3, [r0, #4]
  2a2ca2:	9909      	ldr	r1, [sp, #36]
  2a2ca4:	2900      	cmp	r1, #0
  2a2ca6:	d100      	bne.n	2a2caa <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x2ee>
  2a2ca8:	e0be      	b.n	2a2e28 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x46c>
  2a2caa:	466b      	mov	r3, sp
  2a2cac:	2200      	movs	r2, #0
  2a2cae:	33c4      	adds	r3, #196
  2a2cb0:	4640      	mov	r0, r8
  2a2cb2:	9207      	str	r2, [sp, #28]
  2a2cb4:	9306      	str	r3, [sp, #24]
  2a2cb6:	ac1f      	add	r4, sp, #124
  2a2cb8:	9002      	str	r0, [sp, #8]
  2a2cba:	9703      	str	r7, [sp, #12]
  2a2cbc:	9804      	ldr	r0, [sp, #16]
  2a2cbe:	9904      	ldr	r1, [sp, #16]
  2a2cc0:	9a07      	ldr	r2, [sp, #28]
  2a2cc2:	6803      	ldr	r3, [r0, #0]
  2a2cc4:	9806      	ldr	r0, [sp, #24]
  2a2cc6:	695b      	ldr	r3, [r3, #20]
  2a2cc8:	4798      	blx	r3
  2a2cca:	9906      	ldr	r1, [sp, #24]
  2a2ccc:	680f      	ldr	r7, [r1, #0]
  2a2cce:	2f00      	cmp	r7, #0
  2a2cd0:	d007      	beq.n	2a2ce2 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x326>
  2a2cd2:	687b      	ldr	r3, [r7, #4]
  2a2cd4:	3301      	adds	r3, #1
  2a2cd6:	607b      	str	r3, [r7, #4]
  2a2cd8:	6808      	ldr	r0, [r1, #0]
  2a2cda:	2800      	cmp	r0, #0
  2a2cdc:	d001      	beq.n	2a2ce2 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x326>
  2a2cde:	f7df fa05 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a2ce2:	2101      	movs	r1, #1
  2a2ce4:	68f8      	ldr	r0, [r7, #12]
  2a2ce6:	f188 fc6d 	bl	42b5c4 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  2a2cea:	693b      	ldr	r3, [r7, #16]
  2a2cec:	2101      	movs	r1, #1
  2a2cee:	18c3      	adds	r3, r0, r3
  2a2cf0:	9308      	str	r3, [sp, #32]
  2a2cf2:	68ba      	ldr	r2, [r7, #8]
  2a2cf4:	9205      	str	r2, [sp, #20]
  2a2cf6:	9b05      	ldr	r3, [sp, #20]
  2a2cf8:	3214      	adds	r2, #20
  2a2cfa:	9200      	str	r2, [sp, #0]
  2a2cfc:	6958      	ldr	r0, [r3, #20]
  2a2cfe:	f188 fc61 	bl	42b5c4 <_ZNK6glitch5video7IBuffer3mapENS0_24E_BUFFER_READ_MAP_ACCESSE>
  2a2d02:	9900      	ldr	r1, [sp, #0]
  2a2d04:	697a      	ldr	r2, [r7, #20]
  2a2d06:	684b      	ldr	r3, [r1, #4]
  2a2d08:	9201      	str	r2, [sp, #4]
  2a2d0a:	18c6      	adds	r6, r0, r3
  2a2d0c:	2a00      	cmp	r2, #0
  2a2d0e:	d065      	beq.n	2a2ddc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x420>
  2a2d10:	89cb      	ldrh	r3, [r1, #14]
  2a2d12:	2200      	movs	r2, #0
  2a2d14:	2500      	movs	r5, #0
  2a2d16:	970a      	str	r7, [sp, #40]
  2a2d18:	e006      	b.n	2a2d28 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x36c>
  2a2d1a:	9801      	ldr	r0, [sp, #4]
  2a2d1c:	3503      	adds	r5, #3
  2a2d1e:	1c2a      	adds	r2, r5, #0
  2a2d20:	42a8      	cmp	r0, r5
  2a2d22:	d95a      	bls.n	2a2dda <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x41e>
  2a2d24:	9900      	ldr	r1, [sp, #0]
  2a2d26:	89cb      	ldrh	r3, [r1, #14]
  2a2d28:	1ca9      	adds	r1, r5, #2
  2a2d2a:	4359      	muls	r1, r3
  2a2d2c:	435a      	muls	r2, r3
  2a2d2e:	1871      	adds	r1, r6, r1
  2a2d30:	680f      	ldr	r7, [r1, #0]
  2a2d32:	6848      	ldr	r0, [r1, #4]
  2a2d34:	6889      	ldr	r1, [r1, #8]
  2a2d36:	46bb      	mov	fp, r7
  2a2d38:	4681      	mov	r9, r0
  2a2d3a:	468a      	mov	sl, r1
  2a2d3c:	1c69      	adds	r1, r5, #1
  2a2d3e:	4359      	muls	r1, r3
  2a2d40:	18b2      	adds	r2, r6, r2
  2a2d42:	1871      	adds	r1, r6, r1
  2a2d44:	680f      	ldr	r7, [r1, #0]
  2a2d46:	6848      	ldr	r0, [r1, #4]
  2a2d48:	6853      	ldr	r3, [r2, #4]
  2a2d4a:	46b8      	mov	r8, r7
  2a2d4c:	465f      	mov	r7, fp
  2a2d4e:	4684      	mov	ip, r0
  2a2d50:	6888      	ldr	r0, [r1, #8]
  2a2d52:	6811      	ldr	r1, [r2, #0]
  2a2d54:	6027      	str	r7, [r4, #0]
  2a2d56:	464f      	mov	r7, r9
  2a2d58:	6892      	ldr	r2, [r2, #8]
  2a2d5a:	6067      	str	r7, [r4, #4]
  2a2d5c:	4657      	mov	r7, sl
  2a2d5e:	60a7      	str	r7, [r4, #8]
  2a2d60:	4647      	mov	r7, r8
  2a2d62:	60e7      	str	r7, [r4, #12]
  2a2d64:	4667      	mov	r7, ip
  2a2d66:	6160      	str	r0, [r4, #20]
  2a2d68:	61a1      	str	r1, [r4, #24]
  2a2d6a:	6222      	str	r2, [r4, #32]
  2a2d6c:	6127      	str	r7, [r4, #16]
  2a2d6e:	61e3      	str	r3, [r4, #28]
  2a2d70:	9802      	ldr	r0, [sp, #8]
  2a2d72:	1c21      	adds	r1, r4, #0
  2a2d74:	9a03      	ldr	r2, [sp, #12]
  2a2d76:	f7ff fd23 	bl	2a27c0 <_ZNK13MeshCollision14checkCollisionERKN6glitch4core10triangle3dIfEERKNS1_6line3dIfEE>
  2a2d7a:	2800      	cmp	r0, #0
  2a2d7c:	d0cd      	beq.n	2a2d1a <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x35e>
  2a2d7e:	9d0a      	ldr	r5, [sp, #40]
  2a2d80:	2e00      	cmp	r6, #0
  2a2d82:	d00b      	beq.n	2a2d9c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x3e0>
  2a2d84:	9800      	ldr	r0, [sp, #0]
  2a2d86:	221f      	movs	r2, #31
  2a2d88:	6804      	ldr	r4, [r0, #0]
  2a2d8a:	7de3      	ldrb	r3, [r4, #23]
  2a2d8c:	1c19      	adds	r1, r3, #0
  2a2d8e:	4011      	ands	r1, r2
  2a2d90:	2901      	cmp	r1, #1
  2a2d92:	d95f      	bls.n	2a2e54 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x498>
  2a2d94:	3901      	subs	r1, #1
  2a2d96:	4393      	bics	r3, r2
  2a2d98:	430b      	orrs	r3, r1
  2a2d9a:	75e3      	strb	r3, [r4, #23]
  2a2d9c:	9a08      	ldr	r2, [sp, #32]
  2a2d9e:	2a00      	cmp	r2, #0
  2a2da0:	d00a      	beq.n	2a2db8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x3fc>
  2a2da2:	68ec      	ldr	r4, [r5, #12]
  2a2da4:	221f      	movs	r2, #31
  2a2da6:	7de3      	ldrb	r3, [r4, #23]
  2a2da8:	1c19      	adds	r1, r3, #0
  2a2daa:	4011      	ands	r1, r2
  2a2dac:	2901      	cmp	r1, #1
  2a2dae:	d94b      	bls.n	2a2e48 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x48c>
  2a2db0:	3901      	subs	r1, #1
  2a2db2:	4393      	bics	r3, r2
  2a2db4:	430b      	orrs	r3, r1
  2a2db6:	75e3      	strb	r3, [r4, #23]
  2a2db8:	1c28      	adds	r0, r5, #0
  2a2dba:	f7df f997 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a2dbe:	2401      	movs	r4, #1
  2a2dc0:	9804      	ldr	r0, [sp, #16]
  2a2dc2:	2800      	cmp	r0, #0
  2a2dc4:	d001      	beq.n	2a2dca <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x40e>
  2a2dc6:	f7df f991 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a2dca:	b033      	add	sp, #204
  2a2dcc:	1c20      	adds	r0, r4, #0
  2a2dce:	bc3c      	pop	{r2, r3, r4, r5}
  2a2dd0:	4690      	mov	r8, r2
  2a2dd2:	4699      	mov	r9, r3
  2a2dd4:	46a2      	mov	sl, r4
  2a2dd6:	46ab      	mov	fp, r5
  2a2dd8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2a2dda:	9f0a      	ldr	r7, [sp, #40]
  2a2ddc:	2e00      	cmp	r6, #0
  2a2dde:	d00b      	beq.n	2a2df8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x43c>
  2a2de0:	9a05      	ldr	r2, [sp, #20]
  2a2de2:	6955      	ldr	r5, [r2, #20]
  2a2de4:	221f      	movs	r2, #31
  2a2de6:	7deb      	ldrb	r3, [r5, #23]
  2a2de8:	401a      	ands	r2, r3
  2a2dea:	2a01      	cmp	r2, #1
  2a2dec:	d925      	bls.n	2a2e3a <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x47e>
  2a2dee:	201f      	movs	r0, #31
  2a2df0:	3a01      	subs	r2, #1
  2a2df2:	4383      	bics	r3, r0
  2a2df4:	4313      	orrs	r3, r2
  2a2df6:	75eb      	strb	r3, [r5, #23]
  2a2df8:	9b08      	ldr	r3, [sp, #32]
  2a2dfa:	2b00      	cmp	r3, #0
  2a2dfc:	d00a      	beq.n	2a2e14 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x458>
  2a2dfe:	68fd      	ldr	r5, [r7, #12]
  2a2e00:	221f      	movs	r2, #31
  2a2e02:	7deb      	ldrb	r3, [r5, #23]
  2a2e04:	401a      	ands	r2, r3
  2a2e06:	2a01      	cmp	r2, #1
  2a2e08:	d910      	bls.n	2a2e2c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x470>
  2a2e0a:	201f      	movs	r0, #31
  2a2e0c:	3a01      	subs	r2, #1
  2a2e0e:	4383      	bics	r3, r0
  2a2e10:	4313      	orrs	r3, r2
  2a2e12:	75eb      	strb	r3, [r5, #23]
  2a2e14:	1c38      	adds	r0, r7, #0
  2a2e16:	f7df f969 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  2a2e1a:	9b07      	ldr	r3, [sp, #28]
  2a2e1c:	9f09      	ldr	r7, [sp, #36]
  2a2e1e:	3301      	adds	r3, #1
  2a2e20:	9307      	str	r3, [sp, #28]
  2a2e22:	429f      	cmp	r7, r3
  2a2e24:	d900      	bls.n	2a2e28 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x46c>
  2a2e26:	e749      	b.n	2a2cbc <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x300>
  2a2e28:	2400      	movs	r4, #0
  2a2e2a:	e7c9      	b.n	2a2dc0 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x404>
  2a2e2c:	7dab      	ldrb	r3, [r5, #22]
  2a2e2e:	2120      	movs	r1, #32
  2a2e30:	420b      	tst	r3, r1
  2a2e32:	d11a      	bne.n	2a2e6a <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x4ae>
  2a2e34:	2200      	movs	r2, #0
  2a2e36:	75ea      	strb	r2, [r5, #23]
  2a2e38:	e7ec      	b.n	2a2e14 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x458>
  2a2e3a:	7dab      	ldrb	r3, [r5, #22]
  2a2e3c:	2120      	movs	r1, #32
  2a2e3e:	420b      	tst	r3, r1
  2a2e40:	d10e      	bne.n	2a2e60 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x4a4>
  2a2e42:	2200      	movs	r2, #0
  2a2e44:	75ea      	strb	r2, [r5, #23]
  2a2e46:	e7d7      	b.n	2a2df8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x43c>
  2a2e48:	7da3      	ldrb	r3, [r4, #22]
  2a2e4a:	069f      	lsls	r7, r3, #26
  2a2e4c:	d417      	bmi.n	2a2e7e <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x4c2>
  2a2e4e:	2300      	movs	r3, #0
  2a2e50:	75e3      	strb	r3, [r4, #23]
  2a2e52:	e7b1      	b.n	2a2db8 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x3fc>
  2a2e54:	7da3      	ldrb	r3, [r4, #22]
  2a2e56:	0699      	lsls	r1, r3, #26
  2a2e58:	d40c      	bmi.n	2a2e74 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x4b8>
  2a2e5a:	2300      	movs	r3, #0
  2a2e5c:	75e3      	strb	r3, [r4, #23]
  2a2e5e:	e79d      	b.n	2a2d9c <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x3e0>
  2a2e60:	682b      	ldr	r3, [r5, #0]
  2a2e62:	1c28      	adds	r0, r5, #0
  2a2e64:	6a5b      	ldr	r3, [r3, #36]
  2a2e66:	4798      	blx	r3
  2a2e68:	e7eb      	b.n	2a2e42 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x486>
  2a2e6a:	682b      	ldr	r3, [r5, #0]
  2a2e6c:	1c28      	adds	r0, r5, #0
  2a2e6e:	6a5b      	ldr	r3, [r3, #36]
  2a2e70:	4798      	blx	r3
  2a2e72:	e7df      	b.n	2a2e34 <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x478>
  2a2e74:	6823      	ldr	r3, [r4, #0]
  2a2e76:	1c20      	adds	r0, r4, #0
  2a2e78:	6a5b      	ldr	r3, [r3, #36]
  2a2e7a:	4798      	blx	r3
  2a2e7c:	e7ed      	b.n	2a2e5a <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x49e>
  2a2e7e:	6823      	ldr	r3, [r4, #0]
  2a2e80:	1c20      	adds	r0, r4, #0
  2a2e82:	6a5b      	ldr	r3, [r3, #36]
  2a2e84:	4798      	blx	r3
  2a2e86:	e7e2      	b.n	2a2e4e <_ZNK13MeshCollision16isRayCollideMeshERKN6glitch4core6line3dIfEE+0x492>
