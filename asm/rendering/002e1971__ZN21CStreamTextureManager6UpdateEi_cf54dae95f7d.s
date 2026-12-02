/* _ZN21CStreamTextureManager6UpdateEi
 * CStreamTextureManager::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56943
 * Address: 0x002e1971  Size: 0x1e8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56943
 * Status: analysis listing
 */

002e1970 <_ZN21CStreamTextureManager6UpdateEi>:
  2e1970:	b5f0      	push	{r4, r5, r6, r7, lr}
  2e1972:	465f      	mov	r7, fp
  2e1974:	4656      	mov	r6, sl
  2e1976:	464d      	mov	r5, r9
  2e1978:	4644      	mov	r4, r8
  2e197a:	b4f0      	push	{r4, r5, r6, r7}
  2e197c:	4a74      	ldr	r2, [pc, #464]	(2e1b50 <_ZN21CStreamTextureManager6UpdateEi+0x1e0>)
  2e197e:	2324      	movs	r3, #36
  2e1980:	b08f      	sub	sp, #60
  2e1982:	181b      	adds	r3, r3, r0
  2e1984:	1c07      	adds	r7, r0, #0
  2e1986:	3718      	adds	r7, #24
  2e1988:	4699      	mov	r9, r3
  2e198a:	466b      	mov	r3, sp
  2e198c:	4693      	mov	fp, r2
  2e198e:	9705      	str	r7, [sp, #20]
  2e1990:	aa09      	add	r2, sp, #36
  2e1992:	332c      	adds	r3, #44
  2e1994:	af0c      	add	r7, sp, #48
  2e1996:	1c04      	adds	r4, r0, #0
  2e1998:	9107      	str	r1, [sp, #28]
  2e199a:	4690      	mov	r8, r2
  2e199c:	9306      	str	r3, [sp, #24]
  2e199e:	46ba      	mov	sl, r7
  2e19a0:	44fb      	add	fp, pc
  2e19a2:	9b07      	ldr	r3, [sp, #28]
  2e19a4:	2b00      	cmp	r3, #0
  2e19a6:	dd23      	ble.n	2e19f0 <_ZN21CStreamTextureManager6UpdateEi+0x80>
  2e19a8:	6a60      	ldr	r0, [r4, #36]
  2e19aa:	2800      	cmp	r0, #0
  2e19ac:	d027      	beq.n	2e19fe <_ZN21CStreamTextureManager6UpdateEi+0x8e>
  2e19ae:	f7fd ffcf 	bl	2df950 <_ZN14CStreamTexture10isStreamedEv>
  2e19b2:	2800      	cmp	r0, #0
  2e19b4:	d1f5      	bne.n	2e19a2 <_ZN21CStreamTextureManager6UpdateEi+0x32>
  2e19b6:	6a60      	ldr	r0, [r4, #36]
  2e19b8:	a907      	add	r1, sp, #28
  2e19ba:	f7fe fcf5 	bl	2e03a8 <_ZN14CStreamTexture6streamERi>
  2e19be:	2800      	cmp	r0, #0
  2e19c0:	d0ef      	beq.n	2e19a2 <_ZN21CStreamTextureManager6UpdateEi+0x32>
  2e19c2:	ab0a      	add	r3, sp, #40
  2e19c4:	69a0      	ldr	r0, [r4, #24]
  2e19c6:	69e1      	ldr	r1, [r4, #28]
  2e19c8:	464a      	mov	r2, r9
  2e19ca:	f7ff fd37 	bl	2e143c <_ZN9stlp_priv6__findIPP14CStreamTextureS2_EET_S4_S4_RKT0_RKSt26random_access_iterator_tag>
  2e19ce:	69e3      	ldr	r3, [r4, #28]
  2e19d0:	4298      	cmp	r0, r3
  2e19d2:	d008      	beq.n	2e19e6 <_ZN21CStreamTextureManager6UpdateEi+0x76>
  2e19d4:	1d01      	adds	r1, r0, #4
  2e19d6:	428b      	cmp	r3, r1
  2e19d8:	d003      	beq.n	2e19e2 <_ZN21CStreamTextureManager6UpdateEi+0x72>
  2e19da:	1a5a      	subs	r2, r3, r1
  2e19dc:	2a00      	cmp	r2, #0
  2e19de:	d000      	beq.n	2e19e2 <_ZN21CStreamTextureManager6UpdateEi+0x72>
  2e19e0:	e0b2      	b.n	2e1b48 <_ZN21CStreamTextureManager6UpdateEi+0x1d8>
  2e19e2:	3b04      	subs	r3, #4
  2e19e4:	61e3      	str	r3, [r4, #28]
  2e19e6:	2300      	movs	r3, #0
  2e19e8:	6263      	str	r3, [r4, #36]
  2e19ea:	9b07      	ldr	r3, [sp, #28]
  2e19ec:	2b00      	cmp	r3, #0
  2e19ee:	dcdb      	bgt.n	2e19a8 <_ZN21CStreamTextureManager6UpdateEi+0x38>
  2e19f0:	b00f      	add	sp, #60
  2e19f2:	bc3c      	pop	{r2, r3, r4, r5}
  2e19f4:	4690      	mov	r8, r2
  2e19f6:	4699      	mov	r9, r3
  2e19f8:	46a2      	mov	sl, r4
  2e19fa:	46ab      	mov	fp, r5
  2e19fc:	bdf0      	pop	{r4, r5, r6, r7, pc}
  2e19fe:	69a3      	ldr	r3, [r4, #24]
  2e1a00:	69e2      	ldr	r2, [r4, #28]
  2e1a02:	1ad2      	subs	r2, r2, r3
  2e1a04:	1092      	asrs	r2, r2, #2
  2e1a06:	2a00      	cmp	r2, #0
  2e1a08:	d056      	beq.n	2e1ab8 <_ZN21CStreamTextureManager6UpdateEi+0x148>
  2e1a0a:	ae0d      	add	r6, sp, #52
  2e1a0c:	4651      	mov	r1, sl
  2e1a0e:	2200      	movs	r2, #0
  2e1a10:	46b2      	mov	sl, r6
  2e1a12:	2500      	movs	r5, #0
  2e1a14:	2700      	movs	r7, #0
  2e1a16:	1c0e      	adds	r6, r1, #0
  2e1a18:	e023      	b.n	2e1a62 <_ZN21CStreamTextureManager6UpdateEi+0xf2>
  2e1a1a:	9809      	ldr	r0, [sp, #36]
  2e1a1c:	6260      	str	r0, [r4, #36]
  2e1a1e:	f7fd ffeb 	bl	2df9f8 <_ZN14CStreamTexture5StartEv>
  2e1a22:	2800      	cmp	r0, #0
  2e1a24:	d141      	bne.n	2e1aaa <_ZN21CStreamTextureManager6UpdateEi+0x13a>
  2e1a26:	464a      	mov	r2, r9
  2e1a28:	4653      	mov	r3, sl
  2e1a2a:	69a0      	ldr	r0, [r4, #24]
  2e1a2c:	69e1      	ldr	r1, [r4, #28]
  2e1a2e:	f7ff fd05 	bl	2e143c <_ZN9stlp_priv6__findIPP14CStreamTextureS2_EET_S4_S4_RKT0_RKSt26random_access_iterator_tag>
  2e1a32:	69e3      	ldr	r3, [r4, #28]
  2e1a34:	1c1a      	adds	r2, r3, #0
  2e1a36:	4298      	cmp	r0, r3
  2e1a38:	d00a      	beq.n	2e1a50 <_ZN21CStreamTextureManager6UpdateEi+0xe0>
  2e1a3a:	1d01      	adds	r1, r0, #4
  2e1a3c:	428b      	cmp	r3, r1
  2e1a3e:	d005      	beq.n	2e1a4c <_ZN21CStreamTextureManager6UpdateEi+0xdc>
  2e1a40:	1a5a      	subs	r2, r3, r1
  2e1a42:	2a00      	cmp	r2, #0
  2e1a44:	d002      	beq.n	2e1a4c <_ZN21CStreamTextureManager6UpdateEi+0xdc>
  2e1a46:	f79c ed78 	blx	27e538 <_stack+0x1fe538>
  2e1a4a:	69e3      	ldr	r3, [r4, #28]
  2e1a4c:	1f1a      	subs	r2, r3, #4
  2e1a4e:	61e2      	str	r2, [r4, #28]
  2e1a50:	6267      	str	r7, [r4, #36]
  2e1a52:	1c10      	adds	r0, r2, #0
  2e1a54:	69a3      	ldr	r3, [r4, #24]
  2e1a56:	3501      	adds	r5, #1
  2e1a58:	1c2a      	adds	r2, r5, #0
  2e1a5a:	1ac0      	subs	r0, r0, r3
  2e1a5c:	1080      	asrs	r0, r0, #2
  2e1a5e:	4285      	cmp	r5, r0
  2e1a60:	d223      	bcs.n	2e1aaa <_ZN21CStreamTextureManager6UpdateEi+0x13a>
  2e1a62:	0092      	lsls	r2, r2, #2
  2e1a64:	58d0      	ldr	r0, [r2, r3]
  2e1a66:	9009      	str	r0, [sp, #36]
  2e1a68:	f7fd ff72 	bl	2df950 <_ZN14CStreamTexture10isStreamedEv>
  2e1a6c:	2800      	cmp	r0, #0
  2e1a6e:	d0d4      	beq.n	2e1a1a <_ZN21CStreamTextureManager6UpdateEi+0xaa>
  2e1a70:	1c33      	adds	r3, r6, #0
  2e1a72:	69a0      	ldr	r0, [r4, #24]
  2e1a74:	69e1      	ldr	r1, [r4, #28]
  2e1a76:	4642      	mov	r2, r8
  2e1a78:	f7ff fce0 	bl	2e143c <_ZN9stlp_priv6__findIPP14CStreamTextureS2_EET_S4_S4_RKT0_RKSt26random_access_iterator_tag>
  2e1a7c:	69e3      	ldr	r3, [r4, #28]
  2e1a7e:	3d01      	subs	r5, #1
  2e1a80:	4298      	cmp	r0, r3
  2e1a82:	d0e7      	beq.n	2e1a54 <_ZN21CStreamTextureManager6UpdateEi+0xe4>
  2e1a84:	1d01      	adds	r1, r0, #4
  2e1a86:	428b      	cmp	r3, r1
  2e1a88:	d005      	beq.n	2e1a96 <_ZN21CStreamTextureManager6UpdateEi+0x126>
  2e1a8a:	1a5a      	subs	r2, r3, r1
  2e1a8c:	2a00      	cmp	r2, #0
  2e1a8e:	d002      	beq.n	2e1a96 <_ZN21CStreamTextureManager6UpdateEi+0x126>
  2e1a90:	f79c ed52 	blx	27e538 <_stack+0x1fe538>
  2e1a94:	69e3      	ldr	r3, [r4, #28]
  2e1a96:	1f18      	subs	r0, r3, #4
  2e1a98:	69a3      	ldr	r3, [r4, #24]
  2e1a9a:	61e0      	str	r0, [r4, #28]
  2e1a9c:	3d01      	subs	r5, #1
  2e1a9e:	1ac0      	subs	r0, r0, r3
  2e1aa0:	3501      	adds	r5, #1
  2e1aa2:	1080      	asrs	r0, r0, #2
  2e1aa4:	1c2a      	adds	r2, r5, #0
  2e1aa6:	4285      	cmp	r5, r0
  2e1aa8:	d3db      	bcc.n	2e1a62 <_ZN21CStreamTextureManager6UpdateEi+0xf2>
  2e1aaa:	6a63      	ldr	r3, [r4, #36]
  2e1aac:	46b2      	mov	sl, r6
  2e1aae:	1e18      	subs	r0, r3, #0
  2e1ab0:	d000      	beq.n	2e1ab4 <_ZN21CStreamTextureManager6UpdateEi+0x144>
  2e1ab2:	e77c      	b.n	2e19ae <_ZN21CStreamTextureManager6UpdateEi+0x3e>
  2e1ab4:	9307      	str	r3, [sp, #28]
  2e1ab6:	e774      	b.n	2e19a2 <_ZN21CStreamTextureManager6UpdateEi+0x32>
  2e1ab8:	4b26      	ldr	r3, [pc, #152]	(2e1b54 <_ZN21CStreamTextureManager6UpdateEi+0x1e4>)
  2e1aba:	6262      	str	r2, [r4, #36]
  2e1abc:	9207      	str	r2, [sp, #28]
  2e1abe:	465a      	mov	r2, fp
  2e1ac0:	58d3      	ldr	r3, [r2, r3]
  2e1ac2:	6861      	ldr	r1, [r4, #4]
  2e1ac4:	6822      	ldr	r2, [r4, #0]
  2e1ac6:	685f      	ldr	r7, [r3, #4]
  2e1ac8:	1a88      	subs	r0, r1, r2
  2e1aca:	3f03      	subs	r7, #3
  2e1acc:	1080      	asrs	r0, r0, #2
  2e1ace:	427b      	negs	r3, r7
  2e1ad0:	415f      	adcs	r7, r3
  2e1ad2:	2300      	movs	r3, #0
  2e1ad4:	2800      	cmp	r0, #0
  2e1ad6:	d02b      	beq.n	2e1b30 <_ZN21CStreamTextureManager6UpdateEi+0x1c0>
  2e1ad8:	2600      	movs	r6, #0
  2e1ada:	2500      	movs	r5, #0
  2e1adc:	9703      	str	r7, [sp, #12]
  2e1ade:	e005      	b.n	2e1aec <_ZN21CStreamTextureManager6UpdateEi+0x17c>
  2e1ae0:	1a8b      	subs	r3, r1, r2
  2e1ae2:	3501      	adds	r5, #1
  2e1ae4:	109b      	asrs	r3, r3, #2
  2e1ae6:	1c2e      	adds	r6, r5, #0
  2e1ae8:	429d      	cmp	r5, r3
  2e1aea:	d220      	bcs.n	2e1b2e <_ZN21CStreamTextureManager6UpdateEi+0x1be>
  2e1aec:	00b6      	lsls	r6, r6, #2
  2e1aee:	5993      	ldr	r3, [r2, r6]
  2e1af0:	9309      	str	r3, [sp, #36]
  2e1af2:	6bd8      	ldr	r0, [r3, #60]
  2e1af4:	2801      	cmp	r0, #1
  2e1af6:	d1f3      	bne.n	2e1ae0 <_ZN21CStreamTextureManager6UpdateEi+0x170>
  2e1af8:	2760      	movs	r7, #96
  2e1afa:	5ddf      	ldrb	r7, [r3, r7]
  2e1afc:	46bc      	mov	ip, r7
  2e1afe:	9f03      	ldr	r7, [sp, #12]
  2e1b00:	45bc      	cmp	ip, r7
  2e1b02:	d0ed      	beq.n	2e1ae0 <_ZN21CStreamTextureManager6UpdateEi+0x170>
  2e1b04:	69e1      	ldr	r1, [r4, #28]
  2e1b06:	6a22      	ldr	r2, [r4, #32]
  2e1b08:	4291      	cmp	r1, r2
  2e1b0a:	d015      	beq.n	2e1b38 <_ZN21CStreamTextureManager6UpdateEi+0x1c8>
  2e1b0c:	600b      	str	r3, [r1, #0]
  2e1b0e:	69e3      	ldr	r3, [r4, #28]
  2e1b10:	3304      	adds	r3, #4
  2e1b12:	61e3      	str	r3, [r4, #28]
  2e1b14:	6823      	ldr	r3, [r4, #0]
  2e1b16:	9903      	ldr	r1, [sp, #12]
  2e1b18:	3501      	adds	r5, #1
  2e1b1a:	5998      	ldr	r0, [r3, r6]
  2e1b1c:	f7fe f8ee 	bl	2dfcfc <_ZN14CStreamTexture14setNightActiveEb>
  2e1b20:	6822      	ldr	r2, [r4, #0]
  2e1b22:	6861      	ldr	r1, [r4, #4]
  2e1b24:	1c2e      	adds	r6, r5, #0
  2e1b26:	1a8b      	subs	r3, r1, r2
  2e1b28:	109b      	asrs	r3, r3, #2
  2e1b2a:	429d      	cmp	r5, r3
  2e1b2c:	d3de      	bcc.n	2e1aec <_ZN21CStreamTextureManager6UpdateEi+0x17c>
  2e1b2e:	6a63      	ldr	r3, [r4, #36]
  2e1b30:	1e18      	subs	r0, r3, #0
  2e1b32:	d100      	bne.n	2e1b36 <_ZN21CStreamTextureManager6UpdateEi+0x1c6>
  2e1b34:	e735      	b.n	2e19a2 <_ZN21CStreamTextureManager6UpdateEi+0x32>
  2e1b36:	e73a      	b.n	2e19ae <_ZN21CStreamTextureManager6UpdateEi+0x3e>
  2e1b38:	9000      	str	r0, [sp, #0]
  2e1b3a:	9001      	str	r0, [sp, #4]
  2e1b3c:	4642      	mov	r2, r8
  2e1b3e:	9805      	ldr	r0, [sp, #20]
  2e1b40:	9b06      	ldr	r3, [sp, #24]
  2e1b42:	f7ef f941 	bl	2d0dc8 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE18_M_insert_overflowEPS1_RKS1_RKSt11__true_typejb>
  2e1b46:	e7e5      	b.n	2e1b14 <_ZN21CStreamTextureManager6UpdateEi+0x1a4>
  2e1b48:	f79c ecf6 	blx	27e538 <_stack+0x1fe538>
  2e1b4c:	69e3      	ldr	r3, [r4, #28]
  2e1b4e:	e748      	b.n	2e19e2 <_ZN21CStreamTextureManager6UpdateEi+0x72>
  2e1b50:	003921e4 	.word	0x003921e4
  2e1b54:	000005c4 	.word	0x000005c4
