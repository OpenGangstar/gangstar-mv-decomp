/* _ZN3NPC12requestTokenEPKS_b
 * NPC::requestToken(NPC const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59015
 * Address: 0x00326a4d  Size: 0x20c
 * Instruction mode: Thumb
 * Gameplay area: ai
 * Component: unassigned
 * Attribution evidence: symbol scope:NPC
 * Source file candidate: NPC.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59015
 * Status: analysis listing
 */

00326a4c <_ZN3NPC12requestTokenEPKS_b>:
  326a4c:	b5f0      	push	{r4, r5, r6, r7, lr}
  326a4e:	4657      	mov	r7, sl
  326a50:	4646      	mov	r6, r8
  326a52:	b4c0      	push	{r6, r7}
  326a54:	b093      	sub	sp, #76
  326a56:	4688      	mov	r8, r1
  326a58:	1c07      	adds	r7, r0, #0
  326a5a:	f75b fcd5 	bl	282408 <_ZN11Application11GetInstanceEv>
  326a5e:	4b75      	ldr	r3, [pc, #468]	(326c34 <_ZN3NPC12requestTokenEPKS_b+0x1e8>)
  326a60:	4c75      	ldr	r4, [pc, #468]	(326c38 <_ZN3NPC12requestTokenEPKS_b+0x1ec>)
  326a62:	4d76      	ldr	r5, [pc, #472]	(326c3c <_ZN3NPC12requestTokenEPKS_b+0x1f0>)
  326a64:	58c3      	ldr	r3, [r0, r3]
  326a66:	447c      	add	r4, pc
  326a68:	6a18      	ldr	r0, [r3, #32]
  326a6a:	6803      	ldr	r3, [r0, #0]
  326a6c:	691b      	ldr	r3, [r3, #16]
  326a6e:	4798      	blx	r3
  326a70:	5966      	ldr	r6, [r4, r5]
  326a72:	4682      	mov	sl, r0
  326a74:	6830      	ldr	r0, [r6, #0]
  326a76:	42b8      	cmp	r0, r7
  326a78:	d100      	bne.n	326a7c <_ZN3NPC12requestTokenEPKS_b+0x30>
  326a7a:	e0c4      	b.n	326c06 <_ZN3NPC12requestTokenEPKS_b+0x1ba>
  326a7c:	4b70      	ldr	r3, [pc, #448]	(326c40 <_ZN3NPC12requestTokenEPKS_b+0x1f4>)
  326a7e:	58e3      	ldr	r3, [r4, r3]
  326a80:	4698      	mov	r8, r3
  326a82:	781b      	ldrb	r3, [r3, #0]
  326a84:	2b00      	cmp	r3, #0
  326a86:	d111      	bne.n	326aac <_ZN3NPC12requestTokenEPKS_b+0x60>
  326a88:	2800      	cmp	r0, #0
  326a8a:	d003      	beq.n	326a94 <_ZN3NPC12requestTokenEPKS_b+0x48>
  326a8c:	4b6d      	ldr	r3, [pc, #436]	(326c44 <_ZN3NPC12requestTokenEPKS_b+0x1f8>)
  326a8e:	58c3      	ldr	r3, [r0, r3]
  326a90:	2b00      	cmp	r3, #0
  326a92:	d016      	beq.n	326ac2 <_ZN3NPC12requestTokenEPKS_b+0x76>
  326a94:	5963      	ldr	r3, [r4, r5]
  326a96:	4650      	mov	r0, sl
  326a98:	601f      	str	r7, [r3, #0]
  326a9a:	4b6b      	ldr	r3, [pc, #428]	(326c48 <_ZN3NPC12requestTokenEPKS_b+0x1fc>)
  326a9c:	58e3      	ldr	r3, [r4, r3]
  326a9e:	6018      	str	r0, [r3, #0]
  326aa0:	2001      	movs	r0, #1
  326aa2:	b013      	add	sp, #76
  326aa4:	bc0c      	pop	{r2, r3}
  326aa6:	4690      	mov	r8, r2
  326aa8:	469a      	mov	sl, r3
  326aaa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  326aac:	2800      	cmp	r0, #0
  326aae:	d0f1      	beq.n	326a94 <_ZN3NPC12requestTokenEPKS_b+0x48>
  326ab0:	f7e5 fed4 	bl	30c85c <_ZNK9Character12isKnockedOutEv>
  326ab4:	4640      	mov	r0, r8
  326ab6:	7803      	ldrb	r3, [r0, #0]
  326ab8:	2b00      	cmp	r3, #0
  326aba:	d000      	beq.n	326abe <_ZN3NPC12requestTokenEPKS_b+0x72>
  326abc:	e09c      	b.n	326bf8 <_ZN3NPC12requestTokenEPKS_b+0x1ac>
  326abe:	6830      	ldr	r0, [r6, #0]
  326ac0:	e7e2      	b.n	326a88 <_ZN3NPC12requestTokenEPKS_b+0x3c>
  326ac2:	f7e5 fecb 	bl	30c85c <_ZNK9Character12isKnockedOutEv>
  326ac6:	2800      	cmp	r0, #0
  326ac8:	d1e4      	bne.n	326a94 <_ZN3NPC12requestTokenEPKS_b+0x48>
  326aca:	5966      	ldr	r6, [r4, r5]
  326acc:	6830      	ldr	r0, [r6, #0]
  326ace:	8883      	ldrh	r3, [r0, #4]
  326ad0:	079a      	lsls	r2, r3, #30
  326ad2:	d5df      	bpl.n	326a94 <_ZN3NPC12requestTokenEPKS_b+0x48>
  326ad4:	6802      	ldr	r2, [r0, #0]
  326ad6:	2388      	movs	r3, #136
  326ad8:	58d3      	ldr	r3, [r2, r3]
  326ada:	4798      	blx	r3
  326adc:	2800      	cmp	r0, #0
  326ade:	d1d9      	bne.n	326a94 <_ZN3NPC12requestTokenEPKS_b+0x48>
  326ae0:	4b5a      	ldr	r3, [pc, #360]	(326c4c <_ZN3NPC12requestTokenEPKS_b+0x200>)
  326ae2:	6831      	ldr	r1, [r6, #0]
  326ae4:	4698      	mov	r8, r3
  326ae6:	58c8      	ldr	r0, [r1, r3]
  326ae8:	4b59      	ldr	r3, [pc, #356]	(326c50 <_ZN3NPC12requestTokenEPKS_b+0x204>)
  326aea:	9001      	str	r0, [sp, #4]
  326aec:	58e3      	ldr	r3, [r4, r3]
  326aee:	681a      	ldr	r2, [r3, #0]
  326af0:	1d13      	adds	r3, r2, #4
  326af2:	1e50      	subs	r0, r2, #1
  326af4:	4182      	sbcs	r2, r0
  326af6:	4252      	negs	r2, r2
  326af8:	4013      	ands	r3, r2
  326afa:	9a01      	ldr	r2, [sp, #4]
  326afc:	4293      	cmp	r3, r2
  326afe:	d1c9      	bne.n	326a94 <_ZN3NPC12requestTokenEPKS_b+0x48>
  326b00:	466b      	mov	r3, sp
  326b02:	333c      	adds	r3, #60
  326b04:	9302      	str	r3, [sp, #8]
  326b06:	680b      	ldr	r3, [r1, #0]
  326b08:	9802      	ldr	r0, [sp, #8]
  326b0a:	6ddb      	ldr	r3, [r3, #92]
  326b0c:	4798      	blx	r3
  326b0e:	6833      	ldr	r3, [r6, #0]
  326b10:	4640      	mov	r0, r8
  326b12:	466a      	mov	r2, sp
  326b14:	5819      	ldr	r1, [r3, r0]
  326b16:	3230      	adds	r2, #48
  326b18:	9203      	str	r2, [sp, #12]
  326b1a:	680b      	ldr	r3, [r1, #0]
  326b1c:	1c10      	adds	r0, r2, #0
  326b1e:	6ddb      	ldr	r3, [r3, #92]
  326b20:	4798      	blx	r3
  326b22:	990c      	ldr	r1, [sp, #48]
  326b24:	980f      	ldr	r0, [sp, #60]
  326b26:	f757 eebe 	blx	27e8a4 <_stack+0x1fe8a4>
  326b2a:	9b02      	ldr	r3, [sp, #8]
  326b2c:	9a03      	ldr	r2, [sp, #12]
  326b2e:	9004      	str	r0, [sp, #16]
  326b30:	6858      	ldr	r0, [r3, #4]
  326b32:	6851      	ldr	r1, [r2, #4]
  326b34:	f757 eeb6 	blx	27e8a4 <_stack+0x1fe8a4>
  326b38:	9a03      	ldr	r2, [sp, #12]
  326b3a:	9b02      	ldr	r3, [sp, #8]
  326b3c:	9005      	str	r0, [sp, #20]
  326b3e:	6891      	ldr	r1, [r2, #8]
  326b40:	6898      	ldr	r0, [r3, #8]
  326b42:	f757 eeb0 	blx	27e8a4 <_stack+0x1fe8a4>
  326b46:	9002      	str	r0, [sp, #8]
  326b48:	9804      	ldr	r0, [sp, #16]
  326b4a:	1c01      	adds	r1, r0, #0
  326b4c:	f758 eb1e 	blx	27f18c <_stack+0x1ff18c>
  326b50:	9003      	str	r0, [sp, #12]
  326b52:	9805      	ldr	r0, [sp, #20]
  326b54:	1c01      	adds	r1, r0, #0
  326b56:	f758 eb1a 	blx	27f18c <_stack+0x1ff18c>
  326b5a:	1c01      	adds	r1, r0, #0
  326b5c:	9803      	ldr	r0, [sp, #12]
  326b5e:	f758 ea3e 	blx	27efdc <_stack+0x1fefdc>
  326b62:	9003      	str	r0, [sp, #12]
  326b64:	9802      	ldr	r0, [sp, #8]
  326b66:	1c01      	adds	r1, r0, #0
  326b68:	f758 eb10 	blx	27f18c <_stack+0x1ff18c>
  326b6c:	1c01      	adds	r1, r0, #0
  326b6e:	9803      	ldr	r0, [sp, #12]
  326b70:	f758 ea34 	blx	27efdc <_stack+0x1fefdc>
  326b74:	466b      	mov	r3, sp
  326b76:	3324      	adds	r3, #36
  326b78:	9004      	str	r0, [sp, #16]
  326b7a:	9302      	str	r3, [sp, #8]
  326b7c:	683b      	ldr	r3, [r7, #0]
  326b7e:	9802      	ldr	r0, [sp, #8]
  326b80:	1c39      	adds	r1, r7, #0
  326b82:	6ddb      	ldr	r3, [r3, #92]
  326b84:	4798      	blx	r3
  326b86:	6833      	ldr	r3, [r6, #0]
  326b88:	4640      	mov	r0, r8
  326b8a:	ae06      	add	r6, sp, #24
  326b8c:	5819      	ldr	r1, [r3, r0]
  326b8e:	1c30      	adds	r0, r6, #0
  326b90:	680b      	ldr	r3, [r1, #0]
  326b92:	6ddb      	ldr	r3, [r3, #92]
  326b94:	4798      	blx	r3
  326b96:	9906      	ldr	r1, [sp, #24]
  326b98:	9809      	ldr	r0, [sp, #36]
  326b9a:	f757 ee84 	blx	27e8a4 <_stack+0x1fe8a4>
  326b9e:	9a02      	ldr	r2, [sp, #8]
  326ba0:	4680      	mov	r8, r0
  326ba2:	6871      	ldr	r1, [r6, #4]
  326ba4:	6850      	ldr	r0, [r2, #4]
  326ba6:	f757 ee7e 	blx	27e8a4 <_stack+0x1fe8a4>
  326baa:	9b02      	ldr	r3, [sp, #8]
  326bac:	9003      	str	r0, [sp, #12]
  326bae:	68b1      	ldr	r1, [r6, #8]
  326bb0:	6898      	ldr	r0, [r3, #8]
  326bb2:	f757 ee78 	blx	27e8a4 <_stack+0x1fe8a4>
  326bb6:	4641      	mov	r1, r8
  326bb8:	1c06      	adds	r6, r0, #0
  326bba:	4640      	mov	r0, r8
  326bbc:	f758 eae6 	blx	27f18c <_stack+0x1ff18c>
  326bc0:	4680      	mov	r8, r0
  326bc2:	9803      	ldr	r0, [sp, #12]
  326bc4:	1c01      	adds	r1, r0, #0
  326bc6:	f758 eae2 	blx	27f18c <_stack+0x1ff18c>
  326bca:	1c01      	adds	r1, r0, #0
  326bcc:	4640      	mov	r0, r8
  326bce:	f758 ea06 	blx	27efdc <_stack+0x1fefdc>
  326bd2:	1c31      	adds	r1, r6, #0
  326bd4:	4680      	mov	r8, r0
  326bd6:	1c30      	adds	r0, r6, #0
  326bd8:	f758 ead8 	blx	27f18c <_stack+0x1ff18c>
  326bdc:	1c01      	adds	r1, r0, #0
  326bde:	4640      	mov	r0, r8
  326be0:	f758 e9fc 	blx	27efdc <_stack+0x1fefdc>
  326be4:	1c01      	adds	r1, r0, #0
  326be6:	9804      	ldr	r0, [sp, #16]
  326be8:	f757 ee26 	blx	27e838 <_stack+0x1fe838>
  326bec:	1c03      	adds	r3, r0, #0
  326bee:	2000      	movs	r0, #0
  326bf0:	2b00      	cmp	r3, #0
  326bf2:	d100      	bne.n	326bf6 <_ZN3NPC12requestTokenEPKS_b+0x1aa>
  326bf4:	e755      	b.n	326aa2 <_ZN3NPC12requestTokenEPKS_b+0x56>
  326bf6:	e74d      	b.n	326a94 <_ZN3NPC12requestTokenEPKS_b+0x48>
  326bf8:	6830      	ldr	r0, [r6, #0]
  326bfa:	2388      	movs	r3, #136
  326bfc:	6802      	ldr	r2, [r0, #0]
  326bfe:	58d3      	ldr	r3, [r2, r3]
  326c00:	4798      	blx	r3
  326c02:	6830      	ldr	r0, [r6, #0]
  326c04:	e740      	b.n	326a88 <_ZN3NPC12requestTokenEPKS_b+0x3c>
  326c06:	4640      	mov	r0, r8
  326c08:	2800      	cmp	r0, #0
  326c0a:	d10c      	bne.n	326c26 <_ZN3NPC12requestTokenEPKS_b+0x1da>
  326c0c:	4b0e      	ldr	r3, [pc, #56]	(326c48 <_ZN3NPC12requestTokenEPKS_b+0x1fc>)
  326c0e:	4811      	ldr	r0, [pc, #68]	(326c54 <_ZN3NPC12requestTokenEPKS_b+0x208>)
  326c10:	58e3      	ldr	r3, [r4, r3]
  326c12:	681b      	ldr	r3, [r3, #0]
  326c14:	181b      	adds	r3, r3, r0
  326c16:	2001      	movs	r0, #1
  326c18:	459a      	cmp	sl, r3
  326c1a:	d200      	bcs.n	326c1e <_ZN3NPC12requestTokenEPKS_b+0x1d2>
  326c1c:	e741      	b.n	326aa2 <_ZN3NPC12requestTokenEPKS_b+0x56>
  326c1e:	4642      	mov	r2, r8
  326c20:	6032      	str	r2, [r6, #0]
  326c22:	2000      	movs	r0, #0
  326c24:	e73d      	b.n	326aa2 <_ZN3NPC12requestTokenEPKS_b+0x56>
  326c26:	4b08      	ldr	r3, [pc, #32]	(326c48 <_ZN3NPC12requestTokenEPKS_b+0x1fc>)
  326c28:	4652      	mov	r2, sl
  326c2a:	2001      	movs	r0, #1
  326c2c:	58e3      	ldr	r3, [r4, r3]
  326c2e:	601a      	str	r2, [r3, #0]
  326c30:	e737      	b.n	326aa2 <_ZN3NPC12requestTokenEPKS_b+0x56>
  326c32:	46c0      	nop			(mov r8, r8)
  326c34:	000179bc 	.word	0x000179bc
  326c38:	0034d11e 	.word	0x0034d11e
  326c3c:	00000870 	.word	0x00000870
  326c40:	000005a8 	.word	0x000005a8
  326c44:	000005ac 	.word	0x000005ac
  326c48:	00002bd4 	.word	0x00002bd4
  326c4c:	0000064c 	.word	0x0000064c
  326c50:	00002844 	.word	0x00002844
  326c54:	00000bb8 	.word	0x00000bb8
