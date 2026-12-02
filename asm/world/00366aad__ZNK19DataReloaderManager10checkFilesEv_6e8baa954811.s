/* _ZNK19DataReloaderManager10checkFilesEv
 * DataReloaderManager::checkFiles() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66025
 * Address: 0x00366aad  Size: 0x168
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DataReloaderManager
 * Source file candidate: DataReloaderManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66025
 * Status: analysis listing
 */

00366aac <_ZNK19DataReloaderManager10checkFilesEv>:
  366aac:	b5f0      	push	{r4, r5, r6, r7, lr}
  366aae:	465f      	mov	r7, fp
  366ab0:	4656      	mov	r6, sl
  366ab2:	464d      	mov	r5, r9
  366ab4:	4644      	mov	r4, r8
  366ab6:	b4f0      	push	{r4, r5, r6, r7}
  366ab8:	4951      	ldr	r1, [pc, #324]	(366c00 <_ZNK19DataReloaderManager10checkFilesEv+0x154>)
  366aba:	6845      	ldr	r5, [r0, #4]
  366abc:	6883      	ldr	r3, [r0, #8]
  366abe:	4688      	mov	r8, r1
  366ac0:	44f8      	add	r8, pc
  366ac2:	b087      	sub	sp, #28
  366ac4:	1c06      	adds	r6, r0, #0
  366ac6:	42ab      	cmp	r3, r5
  366ac8:	d033      	beq.n	366b32 <_ZNK19DataReloaderManager10checkFilesEv+0x86>
  366aca:	4b4e      	ldr	r3, [pc, #312]	(366c04 <_ZNK19DataReloaderManager10checkFilesEv+0x158>)
  366acc:	2200      	movs	r2, #0
  366ace:	4641      	mov	r1, r8
  366ad0:	4692      	mov	sl, r2
  366ad2:	9301      	str	r3, [sp, #4]
  366ad4:	58cf      	ldr	r7, [r1, r3]
  366ad6:	2234      	movs	r2, #52
  366ad8:	2301      	movs	r3, #1
  366ada:	4691      	mov	r9, r2
  366adc:	469b      	mov	fp, r3
  366ade:	9102      	str	r1, [sp, #8]
  366ae0:	6838      	ldr	r0, [r7, #0]
  366ae2:	682c      	ldr	r4, [r5, #0]
  366ae4:	6803      	ldr	r3, [r0, #0]
  366ae6:	1c22      	adds	r2, r4, #0
  366ae8:	3214      	adds	r2, #20
  366aea:	6a5b      	ldr	r3, [r3, #36]
  366aec:	1d21      	adds	r1, r4, #4
  366aee:	9303      	str	r3, [sp, #12]
  366af0:	69a3      	ldr	r3, [r4, #24]
  366af2:	469c      	mov	ip, r3
  366af4:	4594      	cmp	ip, r2
  366af6:	d000      	beq.n	366afa <_ZNK19DataReloaderManager10checkFilesEv+0x4e>
  366af8:	6861      	ldr	r1, [r4, #4]
  366afa:	232c      	movs	r3, #44
  366afc:	191b      	adds	r3, r3, r4
  366afe:	469c      	mov	ip, r3
  366b00:	6b23      	ldr	r3, [r4, #48]
  366b02:	1c22      	adds	r2, r4, #0
  366b04:	321c      	adds	r2, #28
  366b06:	4698      	mov	r8, r3
  366b08:	45e0      	cmp	r8, ip
  366b0a:	d000      	beq.n	366b0e <_ZNK19DataReloaderManager10checkFilesEv+0x62>
  366b0c:	69e2      	ldr	r2, [r4, #28]
  366b0e:	9b03      	ldr	r3, [sp, #12]
  366b10:	4798      	blx	r3
  366b12:	2800      	cmp	r0, #0
  366b14:	d004      	beq.n	366b20 <_ZNK19DataReloaderManager10checkFilesEv+0x74>
  366b16:	465a      	mov	r2, fp
  366b18:	4649      	mov	r1, r9
  366b1a:	2301      	movs	r3, #1
  366b1c:	5462      	strb	r2, [r4, r1]
  366b1e:	469a      	mov	sl, r3
  366b20:	68b3      	ldr	r3, [r6, #8]
  366b22:	3504      	adds	r5, #4
  366b24:	429d      	cmp	r5, r3
  366b26:	d1db      	bne.n	366ae0 <_ZNK19DataReloaderManager10checkFilesEv+0x34>
  366b28:	9902      	ldr	r1, [sp, #8]
  366b2a:	4652      	mov	r2, sl
  366b2c:	4688      	mov	r8, r1
  366b2e:	2a00      	cmp	r2, #0
  366b30:	d106      	bne.n	366b40 <_ZNK19DataReloaderManager10checkFilesEv+0x94>
  366b32:	b007      	add	sp, #28
  366b34:	bc3c      	pop	{r2, r3, r4, r5}
  366b36:	4690      	mov	r8, r2
  366b38:	4699      	mov	r9, r3
  366b3a:	46a2      	mov	sl, r4
  366b3c:	46ab      	mov	fp, r5
  366b3e:	bdf0      	pop	{r4, r5, r6, r7, pc}
  366b40:	4831      	ldr	r0, [pc, #196]	(366c08 <_ZNK19DataReloaderManager10checkFilesEv+0x15c>)
  366b42:	4440      	add	r0, r8
  366b44:	f7fc fa28 	bl	362f98 <_Z11ExecCommandPKc>
  366b48:	6875      	ldr	r5, [r6, #4]
  366b4a:	68b2      	ldr	r2, [r6, #8]
  366b4c:	4295      	cmp	r5, r2
  366b4e:	d0f0      	beq.n	366b32 <_ZNK19DataReloaderManager10checkFilesEv+0x86>
  366b50:	2334      	movs	r3, #52
  366b52:	4699      	mov	r9, r3
  366b54:	4b2d      	ldr	r3, [pc, #180]	(366c0c <_ZNK19DataReloaderManager10checkFilesEv+0x160>)
  366b56:	46c2      	mov	sl, r8
  366b58:	1c37      	adds	r7, r6, #0
  366b5a:	4443      	add	r3, r8
  366b5c:	9303      	str	r3, [sp, #12]
  366b5e:	ab05      	add	r3, sp, #20
  366b60:	469b      	mov	fp, r3
  366b62:	4b2b      	ldr	r3, [pc, #172]	(366c10 <_ZNK19DataReloaderManager10checkFilesEv+0x164>)
  366b64:	4443      	add	r3, r8
  366b66:	9302      	str	r3, [sp, #8]
  366b68:	e024      	b.n	366bb4 <_ZNK19DataReloaderManager10checkFilesEv+0x108>
  366b6a:	6820      	ldr	r0, [r4, #0]
  366b6c:	6b22      	ldr	r2, [r4, #48]
  366b6e:	6803      	ldr	r3, [r0, #0]
  366b70:	4694      	mov	ip, r2
  366b72:	1c32      	adds	r2, r6, #0
  366b74:	689b      	ldr	r3, [r3, #8]
  366b76:	45e0      	cmp	r8, ip
  366b78:	d000      	beq.n	366b7c <_ZNK19DataReloaderManager10checkFilesEv+0xd0>
  366b7a:	69e2      	ldr	r2, [r4, #28]
  366b7c:	4798      	blx	r3
  366b7e:	9a01      	ldr	r2, [sp, #4]
  366b80:	4651      	mov	r1, sl
  366b82:	588b      	ldr	r3, [r1, r2]
  366b84:	4659      	mov	r1, fp
  366b86:	6818      	ldr	r0, [r3, #0]
  366b88:	6803      	ldr	r3, [r0, #0]
  366b8a:	695b      	ldr	r3, [r3, #20]
  366b8c:	4798      	blx	r3
  366b8e:	464b      	mov	r3, r9
  366b90:	2100      	movs	r1, #0
  366b92:	54e1      	strb	r1, [r4, r3]
  366b94:	1c38      	adds	r0, r7, #0
  366b96:	9902      	ldr	r1, [sp, #8]
  366b98:	f7ff ff76 	bl	366a88 <_ZNK19DataReloaderManager6_traceEPKc>
  366b9c:	6b23      	ldr	r3, [r4, #48]
  366b9e:	4598      	cmp	r8, r3
  366ba0:	d000      	beq.n	366ba4 <_ZNK19DataReloaderManager10checkFilesEv+0xf8>
  366ba2:	69e6      	ldr	r6, [r4, #28]
  366ba4:	1c38      	adds	r0, r7, #0
  366ba6:	1c31      	adds	r1, r6, #0
  366ba8:	f7ff ff6e 	bl	366a88 <_ZNK19DataReloaderManager6_traceEPKc>
  366bac:	68ba      	ldr	r2, [r7, #8]
  366bae:	3504      	adds	r5, #4
  366bb0:	4295      	cmp	r5, r2
  366bb2:	d0be      	beq.n	366b32 <_ZNK19DataReloaderManager10checkFilesEv+0x86>
  366bb4:	682c      	ldr	r4, [r5, #0]
  366bb6:	4649      	mov	r1, r9
  366bb8:	5c63      	ldrb	r3, [r4, r1]
  366bba:	2b00      	cmp	r3, #0
  366bbc:	d0f7      	beq.n	366bae <_ZNK19DataReloaderManager10checkFilesEv+0x102>
  366bbe:	9901      	ldr	r1, [sp, #4]
  366bc0:	4652      	mov	r2, sl
  366bc2:	1c26      	adds	r6, r4, #0
  366bc4:	5853      	ldr	r3, [r2, r1]
  366bc6:	222c      	movs	r2, #44
  366bc8:	1912      	adds	r2, r2, r4
  366bca:	6818      	ldr	r0, [r3, #0]
  366bcc:	4690      	mov	r8, r2
  366bce:	6b22      	ldr	r2, [r4, #48]
  366bd0:	6803      	ldr	r3, [r0, #0]
  366bd2:	361c      	adds	r6, #28
  366bd4:	1c31      	adds	r1, r6, #0
  366bd6:	69db      	ldr	r3, [r3, #28]
  366bd8:	4542      	cmp	r2, r8
  366bda:	d000      	beq.n	366bde <_ZNK19DataReloaderManager10checkFilesEv+0x132>
  366bdc:	69e1      	ldr	r1, [r4, #28]
  366bde:	4798      	blx	r3
  366be0:	1c01      	adds	r1, r0, #0
  366be2:	9005      	str	r0, [sp, #20]
  366be4:	2800      	cmp	r0, #0
  366be6:	d1c0      	bne.n	366b6a <_ZNK19DataReloaderManager10checkFilesEv+0xbe>
  366be8:	9803      	ldr	r0, [sp, #12]
  366bea:	f727 f9cb 	bl	28df84 <_ZN4Logs5errorEPKc>
  366bee:	6b23      	ldr	r3, [r4, #48]
  366bf0:	4598      	cmp	r8, r3
  366bf2:	d000      	beq.n	366bf6 <_ZNK19DataReloaderManager10checkFilesEv+0x14a>
  366bf4:	69e6      	ldr	r6, [r4, #28]
  366bf6:	1c30      	adds	r0, r6, #0
  366bf8:	f727 f9c4 	bl	28df84 <_ZN4Logs5errorEPKc>
  366bfc:	68ba      	ldr	r2, [r7, #8]
  366bfe:	e7d6      	b.n	366bae <_ZNK19DataReloaderManager10checkFilesEv+0x102>
  366c00:	0030d0c4 	.word	0x0030d0c4
  366c04:	00000aac 	.word	0x00000aac
  366c08:	fff512a0 	.word	0xfff512a0
  366c0c:	fff51304 	.word	0xfff51304
  366c10:	fff512f4 	.word	0xfff512f4
