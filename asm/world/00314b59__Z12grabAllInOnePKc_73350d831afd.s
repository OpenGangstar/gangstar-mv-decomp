/* _Z12grabAllInOnePKc
 * grabAllInOne(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61087
 * Address: 0x00314b59  Size: 0x14c
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:grabAllInOne; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61087
 * Status: analysis listing
 */

00314b58 <_Z12grabAllInOnePKc>:
  314b58:	b5f0      	push	{r4, r5, r6, r7, lr}
  314b5a:	4657      	mov	r7, sl
  314b5c:	464e      	mov	r6, r9
  314b5e:	4645      	mov	r5, r8
  314b60:	b4e0      	push	{r5, r6, r7}
  314b62:	4c49      	ldr	r4, [pc, #292]	(314c88 <_Z12grabAllInOnePKc+0x130>)
  314b64:	4b49      	ldr	r3, [pc, #292]	(314c8c <_Z12grabAllInOnePKc+0x134>)
  314b66:	b082      	sub	sp, #8
  314b68:	447c      	add	r4, pc
  314b6a:	58e3      	ldr	r3, [r4, r3]
  314b6c:	1c05      	adds	r5, r0, #0
  314b6e:	781b      	ldrb	r3, [r3, #0]
  314b70:	2b00      	cmp	r3, #0
  314b72:	d106      	bne.n	314b82 <_Z12grabAllInOnePKc+0x2a>
  314b74:	2000      	movs	r0, #0
  314b76:	b002      	add	sp, #8
  314b78:	bc1c      	pop	{r2, r3, r4}
  314b7a:	4690      	mov	r8, r2
  314b7c:	4699      	mov	r9, r3
  314b7e:	46a2      	mov	sl, r4
  314b80:	bdf0      	pop	{r4, r5, r6, r7, pc}
  314b82:	4943      	ldr	r1, [pc, #268]	(314c90 <_Z12grabAllInOnePKc+0x138>)
  314b84:	1861      	adds	r1, r4, r1
  314b86:	f76a ea42 	blx	27f00c <_stack+0x1ff00c>
  314b8a:	2800      	cmp	r0, #0
  314b8c:	d0f2      	beq.n	314b74 <_Z12grabAllInOnePKc+0x1c>
  314b8e:	4b41      	ldr	r3, [pc, #260]	(314c94 <_Z12grabAllInOnePKc+0x13c>)
  314b90:	2700      	movs	r7, #0
  314b92:	58e6      	ldr	r6, [r4, r3]
  314b94:	017b      	lsls	r3, r7, #5
  314b96:	199b      	adds	r3, r3, r6
  314b98:	1c18      	adds	r0, r3, #0
  314b9a:	1c29      	adds	r1, r5, #0
  314b9c:	4699      	mov	r9, r3
  314b9e:	f7fe fa9b 	bl	3130d8 <_ZNK18AllInOneDefinition10GetMeshIdxEPKc>
  314ba2:	4682      	mov	sl, r0
  314ba4:	2800      	cmp	r0, #0
  314ba6:	db6a      	blt.n	314c7e <_Z12grabAllInOnePKc+0x126>
  314ba8:	493b      	ldr	r1, [pc, #236]	(314c98 <_Z12grabAllInOnePKc+0x140>)
  314baa:	0078      	lsls	r0, r7, #1
  314bac:	19c3      	adds	r3, r0, r7
  314bae:	5862      	ldr	r2, [r4, r1]
  314bb0:	009b      	lsls	r3, r3, #2
  314bb2:	4688      	mov	r8, r1
  314bb4:	589d      	ldr	r5, [r3, r2]
  314bb6:	18d3      	adds	r3, r2, r3
  314bb8:	46ac      	mov	ip, r5
  314bba:	685d      	ldr	r5, [r3, #4]
  314bbc:	4661      	mov	r1, ip
  314bbe:	1a6d      	subs	r5, r5, r1
  314bc0:	10ad      	asrs	r5, r5, #2
  314bc2:	2d00      	cmp	r5, #0
  314bc4:	d00e      	beq.n	314be4 <_Z12grabAllInOnePKc+0x8c>
  314bc6:	680e      	ldr	r6, [r1, #0]
  314bc8:	2300      	movs	r3, #0
  314bca:	7832      	ldrb	r2, [r6, #0]
  314bcc:	2a00      	cmp	r2, #0
  314bce:	d106      	bne.n	314bde <_Z12grabAllInOnePKc+0x86>
  314bd0:	e031      	b.n	314c36 <_Z12grabAllInOnePKc+0xde>
  314bd2:	009a      	lsls	r2, r3, #2
  314bd4:	4661      	mov	r1, ip
  314bd6:	5856      	ldr	r6, [r2, r1]
  314bd8:	7832      	ldrb	r2, [r6, #0]
  314bda:	2a00      	cmp	r2, #0
  314bdc:	d02b      	beq.n	314c36 <_Z12grabAllInOnePKc+0xde>
  314bde:	3301      	adds	r3, #1
  314be0:	429d      	cmp	r5, r3
  314be2:	d8f6      	bhi.n	314bd2 <_Z12grabAllInOnePKc+0x7a>
  314be4:	4641      	mov	r1, r8
  314be6:	5861      	ldr	r1, [r4, r1]
  314be8:	19c7      	adds	r7, r0, r7
  314bea:	00bf      	lsls	r7, r7, #2
  314bec:	2600      	movs	r6, #0
  314bee:	4688      	mov	r8, r1
  314bf0:	19c8      	adds	r0, r1, r7
  314bf2:	aa01      	add	r2, sp, #4
  314bf4:	1c69      	adds	r1, r5, #1
  314bf6:	9601      	str	r6, [sp, #4]
  314bf8:	f7ff fe56 	bl	3148a8 <_ZNSt6vectorIP12AllInOneInfoSaIS1_EE6resizeEjRKS1_>
  314bfc:	4927      	ldr	r1, [pc, #156]	(314c9c <_Z12grabAllInOnePKc+0x144>)
  314bfe:	4a28      	ldr	r2, [pc, #160]	(314ca0 <_Z12grabAllInOnePKc+0x148>)
  314c00:	2301      	movs	r3, #1
  314c02:	1861      	adds	r1, r4, r1
  314c04:	2038      	movs	r0, #56
  314c06:	f76c fc8b 	bl	281520 <_Z11CustomAllocjPKcii>
  314c0a:	4642      	mov	r2, r8
  314c0c:	6086      	str	r6, [r0, #8]
  314c0e:	60c6      	str	r6, [r0, #12]
  314c10:	6106      	str	r6, [r0, #16]
  314c12:	61c6      	str	r6, [r0, #28]
  314c14:	6206      	str	r6, [r0, #32]
  314c16:	6246      	str	r6, [r0, #36]
  314c18:	6306      	str	r6, [r0, #48]
  314c1a:	6346      	str	r6, [r0, #52]
  314c1c:	7006      	strb	r6, [r0, #0]
  314c1e:	6046      	str	r6, [r0, #4]
  314c20:	6146      	str	r6, [r0, #20]
  314c22:	6186      	str	r6, [r0, #24]
  314c24:	58bb      	ldr	r3, [r7, r2]
  314c26:	00ad      	lsls	r5, r5, #2
  314c28:	4649      	mov	r1, r9
  314c2a:	5158      	str	r0, [r3, r5]
  314c2c:	f7ff fee0 	bl	3149f0 <_ZN12AllInOneInfo9ConstructER18AllInOneDefinition>
  314c30:	4641      	mov	r1, r8
  314c32:	587b      	ldr	r3, [r7, r1]
  314c34:	595e      	ldr	r6, [r3, r5]
  314c36:	68b3      	ldr	r3, [r6, #8]
  314c38:	4655      	mov	r5, sl
  314c3a:	00aa      	lsls	r2, r5, #2
  314c3c:	58d4      	ldr	r4, [r2, r3]
  314c3e:	23c4      	movs	r3, #196
  314c40:	1c31      	adds	r1, r6, #0
  314c42:	6822      	ldr	r2, [r4, #0]
  314c44:	1c20      	adds	r0, r4, #0
  314c46:	58d3      	ldr	r3, [r2, r3]
  314c48:	4798      	blx	r3
  314c4a:	6823      	ldr	r3, [r4, #0]
  314c4c:	1c20      	adds	r0, r4, #0
  314c4e:	2101      	movs	r1, #1
  314c50:	6c9b      	ldr	r3, [r3, #72]
  314c52:	4798      	blx	r3
  314c54:	6822      	ldr	r2, [r4, #0]
  314c56:	23d4      	movs	r3, #212
  314c58:	1c20      	adds	r0, r4, #0
  314c5a:	58d3      	ldr	r3, [r2, r3]
  314c5c:	2196      	movs	r1, #150
  314c5e:	4798      	blx	r3
  314c60:	2301      	movs	r3, #1
  314c62:	7033      	strb	r3, [r6, #0]
  314c64:	6b70      	ldr	r0, [r6, #52]
  314c66:	f01d ff6f 	bl	332b48 <_ZN20AnimatorTreeSelector5resetEv>
  314c6a:	6873      	ldr	r3, [r6, #4]
  314c6c:	681a      	ldr	r2, [r3, #0]
  314c6e:	3a0c      	subs	r2, #12
  314c70:	6812      	ldr	r2, [r2, #0]
  314c72:	189b      	adds	r3, r3, r2
  314c74:	685a      	ldr	r2, [r3, #4]
  314c76:	3201      	adds	r2, #1
  314c78:	605a      	str	r2, [r3, #4]
  314c7a:	6870      	ldr	r0, [r6, #4]
  314c7c:	e77b      	b.n	314b76 <_Z12grabAllInOnePKc+0x1e>
  314c7e:	3701      	adds	r7, #1
  314c80:	2f04      	cmp	r7, #4
  314c82:	d187      	bne.n	314b94 <_Z12grabAllInOnePKc+0x3c>
  314c84:	e776      	b.n	314b74 <_Z12grabAllInOnePKc+0x1c>
  314c86:	46c0      	nop			(mov r8, r8)
  314c88:	0035f01c 	.word	0x0035f01c
  314c8c:	00001aa4 	.word	0x00001aa4
  314c90:	fff47810 	.word	0xfff47810
  314c94:	000023f4 	.word	0x000023f4
  314c98:	00000f48 	.word	0x00000f48
  314c9c:	fff49878 	.word	0xfff49878
  314ca0:	00000149 	.word	0x00000149
