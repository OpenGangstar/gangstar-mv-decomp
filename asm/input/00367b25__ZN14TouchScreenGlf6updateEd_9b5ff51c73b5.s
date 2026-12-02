/* _ZN14TouchScreenGlf6updateEd
 * TouchScreenGlf::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62921
 * Address: 0x00367b25  Size: 0xf8
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:TouchScreenGlf
 * Source file candidate: TouchScreenBase.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62921
 * Status: analysis listing
 */

00367b24 <_ZN14TouchScreenGlf6updateEd>:
  367b24:	b5f0      	push	{r4, r5, r6, r7, lr}
  367b26:	465f      	mov	r7, fp
  367b28:	4656      	mov	r6, sl
  367b2a:	464d      	mov	r5, r9
  367b2c:	4644      	mov	r4, r8
  367b2e:	b4f0      	push	{r4, r5, r6, r7}
  367b30:	b089      	sub	sp, #36
  367b32:	9202      	str	r2, [sp, #8]
  367b34:	9303      	str	r3, [sp, #12]
  367b36:	23ec      	movs	r3, #236
  367b38:	005b      	lsls	r3, r3, #1
  367b3a:	1c06      	adds	r6, r0, #0
  367b3c:	2100      	movs	r1, #0
  367b3e:	58c0      	ldr	r0, [r0, r3]
  367b40:	f1aa fc3a 	bl	5123b8 <_ZN3glf12InputManager10GetGamepadEj>
  367b44:	4f33      	ldr	r7, [pc, #204]	(367c14 <_ZN14TouchScreenGlf6updateEd+0xf0>)
  367b46:	69c3      	ldr	r3, [r0, #28]
  367b48:	4683      	mov	fp, r0
  367b4a:	447f      	add	r7, pc
  367b4c:	2b00      	cmp	r3, #0
  367b4e:	d04e      	beq.n	367bee <_ZN14TouchScreenGlf6updateEd+0xca>
  367b50:	4a31      	ldr	r2, [pc, #196]	(367c18 <_ZN14TouchScreenGlf6updateEd+0xf4>)
  367b52:	21fa      	movs	r1, #250
  367b54:	2000      	movs	r0, #0
  367b56:	0049      	lsls	r1, r1, #1
  367b58:	9000      	str	r0, [sp, #0]
  367b5a:	ad06      	add	r5, sp, #24
  367b5c:	9101      	str	r1, [sp, #4]
  367b5e:	ac04      	add	r4, sp, #16
  367b60:	4690      	mov	r8, r2
  367b62:	9800      	ldr	r0, [sp, #0]
  367b64:	4283      	cmp	r3, r0
  367b66:	d900      	bls.n	367b6a <_ZN14TouchScreenGlf6updateEd+0x46>
  367b68:	1c03      	adds	r3, r0, #0
  367b6a:	9901      	ldr	r1, [sp, #4]
  367b6c:	4658      	mov	r0, fp
  367b6e:	6a02      	ldr	r2, [r0, #32]
  367b70:	434b      	muls	r3, r1
  367b72:	18d2      	adds	r2, r2, r3
  367b74:	1c10      	adds	r0, r2, #0
  367b76:	4692      	mov	sl, r2
  367b78:	f1aa fa44 	bl	512004 <_ZNK3glf8TouchPad3UidEv>
  367b7c:	1c01      	adds	r1, r0, #0
  367b7e:	1c30      	adds	r0, r6, #0
  367b80:	f7ff fe62 	bl	367848 <_ZN15TouchScreenBase5getIDEl>
  367b84:	4681      	mov	r9, r0
  367b86:	e009      	b.n	367b9c <_ZN14TouchScreenGlf6updateEd+0x78>
  367b88:	2b01      	cmp	r3, #1
  367b8a:	d022      	beq.n	367bd2 <_ZN14TouchScreenGlf6updateEd+0xae>
  367b8c:	2b02      	cmp	r3, #2
  367b8e:	d020      	beq.n	367bd2 <_ZN14TouchScreenGlf6updateEd+0xae>
  367b90:	2b03      	cmp	r3, #3
  367b92:	d038      	beq.n	367c06 <_ZN14TouchScreenGlf6updateEd+0xe2>
  367b94:	4641      	mov	r1, r8
  367b96:	587b      	ldr	r3, [r7, r1]
  367b98:	3308      	adds	r3, #8
  367b9a:	6023      	str	r3, [r4, #0]
  367b9c:	4650      	mov	r0, sl
  367b9e:	1c29      	adds	r1, r5, #0
  367ba0:	f1aa fa86 	bl	5120b0 <_ZN3glf8TouchPad12ConsumeEventERNS0_7TpEventE>
  367ba4:	2800      	cmp	r0, #0
  367ba6:	d01b      	beq.n	367be0 <_ZN14TouchScreenGlf6updateEd+0xbc>
  367ba8:	4640      	mov	r0, r8
  367baa:	5839      	ldr	r1, [r7, r0]
  367bac:	88eb      	ldrh	r3, [r5, #6]
  367bae:	88aa      	ldrh	r2, [r5, #4]
  367bb0:	3108      	adds	r1, #8
  367bb2:	1c20      	adds	r0, r4, #0
  367bb4:	80e3      	strh	r3, [r4, #6]
  367bb6:	6021      	str	r1, [r4, #0]
  367bb8:	80a2      	strh	r2, [r4, #4]
  367bba:	f7ff ff5d 	bl	367a78 <_ZN15TouchScreenBase12ConvertCoordER7Point2DIsE>
  367bbe:	682b      	ldr	r3, [r5, #0]
  367bc0:	2b00      	cmp	r3, #0
  367bc2:	d1e1      	bne.n	367b88 <_ZN14TouchScreenGlf6updateEd+0x64>
  367bc4:	6833      	ldr	r3, [r6, #0]
  367bc6:	1c30      	adds	r0, r6, #0
  367bc8:	1c21      	adds	r1, r4, #0
  367bca:	6a5b      	ldr	r3, [r3, #36]
  367bcc:	464a      	mov	r2, r9
  367bce:	4798      	blx	r3
  367bd0:	e7e0      	b.n	367b94 <_ZN14TouchScreenGlf6updateEd+0x70>
  367bd2:	6833      	ldr	r3, [r6, #0]
  367bd4:	1c30      	adds	r0, r6, #0
  367bd6:	1c21      	adds	r1, r4, #0
  367bd8:	6a9b      	ldr	r3, [r3, #40]
  367bda:	464a      	mov	r2, r9
  367bdc:	4798      	blx	r3
  367bde:	e7d9      	b.n	367b94 <_ZN14TouchScreenGlf6updateEd+0x70>
  367be0:	9a00      	ldr	r2, [sp, #0]
  367be2:	4658      	mov	r0, fp
  367be4:	3201      	adds	r2, #1
  367be6:	9200      	str	r2, [sp, #0]
  367be8:	69c3      	ldr	r3, [r0, #28]
  367bea:	429a      	cmp	r2, r3
  367bec:	d3b9      	bcc.n	367b62 <_ZN14TouchScreenGlf6updateEd+0x3e>
  367bee:	1c30      	adds	r0, r6, #0
  367bf0:	9a02      	ldr	r2, [sp, #8]
  367bf2:	9b03      	ldr	r3, [sp, #12]
  367bf4:	f7ff fdd4 	bl	3677a0 <_ZN15TouchScreenBase6updateEd>
  367bf8:	b009      	add	sp, #36
  367bfa:	bc3c      	pop	{r2, r3, r4, r5}
  367bfc:	4690      	mov	r8, r2
  367bfe:	4699      	mov	r9, r3
  367c00:	46a2      	mov	sl, r4
  367c02:	46ab      	mov	fp, r5
  367c04:	bdf0      	pop	{r4, r5, r6, r7, pc}
  367c06:	6833      	ldr	r3, [r6, #0]
  367c08:	1c30      	adds	r0, r6, #0
  367c0a:	1c21      	adds	r1, r4, #0
  367c0c:	6adb      	ldr	r3, [r3, #44]
  367c0e:	464a      	mov	r2, r9
  367c10:	4798      	blx	r3
  367c12:	e7bf      	b.n	367b94 <_ZN14TouchScreenGlf6updateEd+0x70>
  367c14:	0030c03a 	.word	0x0030c03a
  367c18:	00001940 	.word	0x00001940
