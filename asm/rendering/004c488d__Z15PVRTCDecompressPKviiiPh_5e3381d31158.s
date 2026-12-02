/* _Z15PVRTCDecompressPKviiiPh
 * PVRTCDecompress(void const*, int, int, int, unsigned char*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50784
 * Address: 0x004c488d  Size: 0x4c8
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:PVRTCDecompress
 * Source file candidate: PVRTDecompress.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50784
 * Status: analysis listing
 */

004c488c <_Z15PVRTCDecompressPKviiiPh>:
  4c488c:	b5f0      	push	{r4, r5, r6, r7, lr}
  4c488e:	465f      	mov	r7, fp
  4c4890:	4656      	mov	r6, sl
  4c4892:	464d      	mov	r5, r9
  4c4894:	4644      	mov	r4, r8
  4c4896:	b4f0      	push	{r4, r5, r6, r7}
  4c4898:	4cea      	ldr	r4, [pc, #936]	(4c4c44 <_Z15PVRTCDecompressPKviiiPh+0x3b8>)
  4c489a:	44a5      	add	sp, r4
  4c489c:	9013      	str	r0, [sp, #76]
  4c489e:	2008      	movs	r0, #8
  4c48a0:	9115      	str	r1, [sp, #84]
  4c48a2:	921f      	str	r2, [sp, #124]
  4c48a4:	932e      	str	r3, [sp, #184]
  4c48a6:	9018      	str	r0, [sp, #96]
  4c48a8:	2900      	cmp	r1, #0
  4c48aa:	d101      	bne.n	4c48b0 <_Z15PVRTCDecompressPKviiiPh+0x24>
  4c48ac:	2104      	movs	r1, #4
  4c48ae:	9118      	str	r1, [sp, #96]
  4c48b0:	981f      	ldr	r0, [sp, #124]
  4c48b2:	9918      	ldr	r1, [sp, #96]
  4c48b4:	f5b9 efa2 	blx	27e7fc <_stack+0x1fe7fc>
  4c48b8:	9011      	str	r0, [sp, #68]
  4c48ba:	2802      	cmp	r0, #2
  4c48bc:	da01      	bge.n	4c48c2 <_Z15PVRTCDecompressPKviiiPh+0x36>
  4c48be:	2202      	movs	r2, #2
  4c48c0:	9211      	str	r2, [sp, #68]
  4c48c2:	9b2e      	ldr	r3, [sp, #184]
  4c48c4:	9d2e      	ldr	r5, [sp, #184]
  4c48c6:	109b      	asrs	r3, r3, #2
  4c48c8:	9312      	str	r3, [sp, #72]
  4c48ca:	2d07      	cmp	r5, #7
  4c48cc:	dc04      	bgt.n	4c48d8 <_Z15PVRTCDecompressPKviiiPh+0x4c>
  4c48ce:	1e2e      	subs	r6, r5, #0
  4c48d0:	dc00      	bgt.n	4c48d4 <_Z15PVRTCDecompressPKviiiPh+0x48>
  4c48d2:	e1c8      	b.n	4c4c66 <_Z15PVRTCDecompressPKviiiPh+0x3da>
  4c48d4:	2702      	movs	r7, #2
  4c48d6:	9712      	str	r7, [sp, #72]
  4c48d8:	9a18      	ldr	r2, [sp, #96]
  4c48da:	20ae      	movs	r0, #174
  4c48dc:	00c0      	lsls	r0, r0, #3
  4c48de:	4468      	add	r0, sp
  4c48e0:	2300      	movs	r3, #0
  4c48e2:	6003      	str	r3, [r0, #0]
  4c48e4:	6043      	str	r3, [r0, #4]
  4c48e6:	6083      	str	r3, [r0, #8]
  4c48e8:	60c3      	str	r3, [r0, #12]
  4c48ea:	0853      	lsrs	r3, r2, #1
  4c48ec:	425b      	negs	r3, r3
  4c48ee:	932c      	str	r3, [sp, #176]
  4c48f0:	2300      	movs	r3, #0
  4c48f2:	9320      	str	r3, [sp, #128]
  4c48f4:	9314      	str	r3, [sp, #80]
  4c48f6:	9b15      	ldr	r3, [sp, #84]
  4c48f8:	901e      	str	r0, [sp, #120]
  4c48fa:	2403      	movs	r4, #3
  4c48fc:	1e5a      	subs	r2, r3, #1
  4c48fe:	4193      	sbcs	r3, r2
  4c4900:	061b      	lsls	r3, r3, #24
  4c4902:	932f      	str	r3, [sp, #188]
  4c4904:	981f      	ldr	r0, [sp, #124]
  4c4906:	2800      	cmp	r0, #0
  4c4908:	dc00      	bgt.n	4c490c <_Z15PVRTCDecompressPKviiiPh+0x80>
  4c490a:	e1a1      	b.n	4c4c50 <_Z15PVRTCDecompressPKviiiPh+0x3c4>
  4c490c:	9a14      	ldr	r2, [sp, #80]
  4c490e:	9b2e      	ldr	r3, [sp, #184]
  4c4910:	9911      	ldr	r1, [sp, #68]
  4c4912:	3a02      	subs	r2, #2
  4c4914:	3b01      	subs	r3, #1
  4c4916:	4013      	ands	r3, r2
  4c4918:	17da      	asrs	r2, r3, #31
  4c491a:	0f92      	lsrs	r2, r2, #30
  4c491c:	18d3      	adds	r3, r2, r3
  4c491e:	109b      	asrs	r3, r3, #2
  4c4920:	1c1a      	adds	r2, r3, #0
  4c4922:	9319      	str	r3, [sp, #100]
  4c4924:	9b12      	ldr	r3, [sp, #72]
  4c4926:	3201      	adds	r2, #1
  4c4928:	26a4      	movs	r6, #164
  4c492a:	3b01      	subs	r3, #1
  4c492c:	401a      	ands	r2, r3
  4c492e:	921b      	str	r2, [sp, #108]
  4c4930:	2298      	movs	r2, #152
  4c4932:	00d2      	lsls	r2, r2, #3
  4c4934:	446a      	add	r2, sp
  4c4936:	25a0      	movs	r5, #160
  4c4938:	00f6      	lsls	r6, r6, #3
  4c493a:	3801      	subs	r0, #1
  4c493c:	3901      	subs	r1, #1
  4c493e:	446e      	add	r6, sp
  4c4940:	9216      	str	r2, [sp, #88]
  4c4942:	239c      	movs	r3, #156
  4c4944:	00ed      	lsls	r5, r5, #3
  4c4946:	22a6      	movs	r2, #166
  4c4948:	446d      	add	r5, sp
  4c494a:	9021      	str	r0, [sp, #132]
  4c494c:	9126      	str	r1, [sp, #152]
  4c494e:	00db      	lsls	r3, r3, #3
  4c4950:	9624      	str	r6, [sp, #144]
  4c4952:	279a      	movs	r7, #154
  4c4954:	209e      	movs	r0, #158
  4c4956:	21a2      	movs	r1, #162
  4c4958:	00d2      	lsls	r2, r2, #3
  4c495a:	466e      	mov	r6, sp
  4c495c:	446b      	add	r3, sp
  4c495e:	446a      	add	r2, sp
  4c4960:	36c0      	adds	r6, #192
  4c4962:	9523      	str	r5, [sp, #140]
  4c4964:	00ff      	lsls	r7, r7, #3
  4c4966:	00c0      	lsls	r0, r0, #3
  4c4968:	00c9      	lsls	r1, r1, #3
  4c496a:	25b0      	movs	r5, #176
  4c496c:	446f      	add	r7, sp
  4c496e:	4468      	add	r0, sp
  4c4970:	4469      	add	r1, sp
  4c4972:	9322      	str	r3, [sp, #136]
  4c4974:	9229      	str	r2, [sp, #164]
  4c4976:	2300      	movs	r3, #0
  4c4978:	00ed      	lsls	r5, r5, #3
  4c497a:	9608      	str	r6, [sp, #32]
  4c497c:	4ab2      	ldr	r2, [pc, #712]	(4c4c48 <_Z15PVRTCDecompressPKviiiPh+0x3bc>)
  4c497e:	9e2f      	ldr	r6, [sp, #188]
  4c4980:	446d      	add	r5, sp
  4c4982:	9725      	str	r7, [sp, #148]
  4c4984:	9027      	str	r0, [sp, #156]
  4c4986:	9128      	str	r1, [sp, #160]
  4c4988:	930b      	str	r3, [sp, #44]
  4c498a:	27b0      	movs	r7, #176
  4c498c:	20ac      	movs	r0, #172
  4c498e:	21aa      	movs	r1, #170
  4c4990:	23b3      	movs	r3, #179
  4c4992:	950d      	str	r5, [sp, #52]
  4c4994:	00bf      	lsls	r7, r7, #2
  4c4996:	00c0      	lsls	r0, r0, #3
  4c4998:	00c9      	lsls	r1, r1, #3
  4c499a:	00db      	lsls	r3, r3, #3
  4c499c:	25a8      	movs	r5, #168
  4c499e:	446f      	add	r7, sp
  4c49a0:	4468      	add	r0, sp
  4c49a2:	4469      	add	r1, sp
  4c49a4:	446a      	add	r2, sp
  4c49a6:	446b      	add	r3, sp
  4c49a8:	00ed      	lsls	r5, r5, #3
  4c49aa:	0e36      	lsrs	r6, r6, #24
  4c49ac:	9709      	str	r7, [sp, #36]
  4c49ae:	901d      	str	r0, [sp, #116]
  4c49b0:	911c      	str	r1, [sp, #112]
  4c49b2:	922b      	str	r2, [sp, #172]
  4c49b4:	932a      	str	r3, [sp, #168]
  4c49b6:	446d      	add	r5, sp
  4c49b8:	961a      	str	r6, [sp, #104]
  4c49ba:	9e0b      	ldr	r6, [sp, #44]
  4c49bc:	9f2c      	ldr	r7, [sp, #176]
  4c49be:	9921      	ldr	r1, [sp, #132]
  4c49c0:	19f0      	adds	r0, r6, r7
  4c49c2:	4008      	ands	r0, r1
  4c49c4:	9918      	ldr	r1, [sp, #96]
  4c49c6:	f5b9 ef1a 	blx	27e7fc <_stack+0x1fe7fc>
  4c49ca:	1c06      	adds	r6, r0, #0
  4c49cc:	1c33      	adds	r3, r6, #0
  4c49ce:	9911      	ldr	r1, [sp, #68]
  4c49d0:	9a19      	ldr	r2, [sp, #100]
  4c49d2:	9812      	ldr	r0, [sp, #72]
  4c49d4:	f7ff ff36 	bl	4c4844 <_ZL9TwiddleUVmmmm>
  4c49d8:	9a13      	ldr	r2, [sp, #76]
  4c49da:	9f0d      	ldr	r7, [sp, #52]
  4c49dc:	00c3      	lsls	r3, r0, #3
  4c49de:	9826      	ldr	r0, [sp, #152]
  4c49e0:	18d3      	adds	r3, r2, r3
  4c49e2:	603b      	str	r3, [r7, #0]
  4c49e4:	1c77      	adds	r7, r6, #1
  4c49e6:	4007      	ands	r7, r0
  4c49e8:	9911      	ldr	r1, [sp, #68]
  4c49ea:	9a19      	ldr	r2, [sp, #100]
  4c49ec:	1c3b      	adds	r3, r7, #0
  4c49ee:	9812      	ldr	r0, [sp, #72]
  4c49f0:	f7ff ff28 	bl	4c4844 <_ZL9TwiddleUVmmmm>
  4c49f4:	9913      	ldr	r1, [sp, #76]
  4c49f6:	9a0d      	ldr	r2, [sp, #52]
  4c49f8:	00c3      	lsls	r3, r0, #3
  4c49fa:	18cb      	adds	r3, r1, r3
  4c49fc:	6053      	str	r3, [r2, #4]
  4c49fe:	9911      	ldr	r1, [sp, #68]
  4c4a00:	1c33      	adds	r3, r6, #0
  4c4a02:	9a1b      	ldr	r2, [sp, #108]
  4c4a04:	9812      	ldr	r0, [sp, #72]
  4c4a06:	f7ff ff1d 	bl	4c4844 <_ZL9TwiddleUVmmmm>
  4c4a0a:	9e13      	ldr	r6, [sp, #76]
  4c4a0c:	00c3      	lsls	r3, r0, #3
  4c4a0e:	980d      	ldr	r0, [sp, #52]
  4c4a10:	18f3      	adds	r3, r6, r3
  4c4a12:	9911      	ldr	r1, [sp, #68]
  4c4a14:	6083      	str	r3, [r0, #8]
  4c4a16:	9a1b      	ldr	r2, [sp, #108]
  4c4a18:	1c3b      	adds	r3, r7, #0
  4c4a1a:	9812      	ldr	r0, [sp, #72]
  4c4a1c:	f7ff ff12 	bl	4c4844 <_ZL9TwiddleUVmmmm>
  4c4a20:	990d      	ldr	r1, [sp, #52]
  4c4a22:	00c3      	lsls	r3, r0, #3
  4c4a24:	18f3      	adds	r3, r6, r3
  4c4a26:	60cb      	str	r3, [r1, #12]
  4c4a28:	981e      	ldr	r0, [sp, #120]
  4c4a2a:	2210      	movs	r2, #16
  4c4a2c:	f5ba e854 	blx	27ead8 <_stack+0x1fead8>
  4c4a30:	2800      	cmp	r0, #0
  4c4a32:	d100      	bne.n	4c4a36 <_Z15PVRTCDecompressPKviiiPh+0x1aa>
  4c4a34:	e0af      	b.n	4c4b96 <_Z15PVRTCDecompressPKviiiPh+0x30a>
  4c4a36:	23b2      	movs	r3, #178
  4c4a38:	00db      	lsls	r3, r3, #3
  4c4a3a:	2200      	movs	r2, #0
  4c4a3c:	446b      	add	r3, sp
  4c4a3e:	9210      	str	r2, [sp, #64]
  4c4a40:	920e      	str	r2, [sp, #56]
  4c4a42:	469b      	mov	fp, r3
  4c4a44:	2201      	movs	r2, #1
  4c4a46:	952d      	str	r5, [sp, #180]
  4c4a48:	9f0e      	ldr	r7, [sp, #56]
  4c4a4a:	980d      	ldr	r0, [sp, #52]
  4c4a4c:	2580      	movs	r5, #128
  4c4a4e:	2100      	movs	r1, #0
  4c4a50:	00fe      	lsls	r6, r7, #3
  4c4a52:	007b      	lsls	r3, r7, #1
  4c4a54:	022d      	lsls	r5, r5, #8
  4c4a56:	1986      	adds	r6, r0, r6
  4c4a58:	910f      	str	r1, [sp, #60]
  4c4a5a:	910a      	str	r1, [sp, #40]
  4c4a5c:	9317      	str	r3, [sp, #92]
  4c4a5e:	950c      	str	r5, [sp, #48]
  4c4a60:	9817      	ldr	r0, [sp, #92]
  4c4a62:	990a      	ldr	r1, [sp, #40]
  4c4a64:	9b16      	ldr	r3, [sp, #88]
  4c4a66:	465f      	mov	r7, fp
  4c4a68:	1845      	adds	r5, r0, r1
  4c4a6a:	016d      	lsls	r5, r5, #5
  4c4a6c:	195d      	adds	r5, r3, r5
  4c4a6e:	6833      	ldr	r3, [r6, #0]
  4c4a70:	4976      	ldr	r1, [pc, #472]	(4c4c4c <_Z15PVRTCDecompressPKviiiPh+0x3c0>)
  4c4a72:	46a8      	mov	r8, r5
  4c4a74:	685b      	ldr	r3, [r3, #4]
  4c4a76:	2000      	movs	r0, #0
  4c4a78:	46b1      	mov	r9, r6
  4c4a7a:	4019      	ands	r1, r3
  4c4a7c:	0c1b      	lsrs	r3, r3, #16
  4c4a7e:	607b      	str	r3, [r7, #4]
  4c4a80:	1c2b      	adds	r3, r5, #0
  4c4a82:	9d0c      	ldr	r5, [sp, #48]
  4c4a84:	6039      	str	r1, [r7, #0]
  4c4a86:	271e      	movs	r7, #30
  4c4a88:	46bc      	mov	ip, r7
  4c4a8a:	271f      	movs	r7, #31
  4c4a8c:	4229      	tst	r1, r5
  4c4a8e:	d019      	beq.n	4c4ac4 <_Z15PVRTCDecompressPKviiiPh+0x238>
  4c4a90:	0a8d      	lsrs	r5, r1, #10
  4c4a92:	403d      	ands	r5, r7
  4c4a94:	601d      	str	r5, [r3, #0]
  4c4a96:	094d      	lsrs	r5, r1, #5
  4c4a98:	403d      	ands	r5, r7
  4c4a9a:	4039      	ands	r1, r7
  4c4a9c:	605d      	str	r5, [r3, #4]
  4c4a9e:	6099      	str	r1, [r3, #8]
  4c4aa0:	2800      	cmp	r0, #0
  4c4aa2:	d104      	bne.n	4c4aae <_Z15PVRTCDecompressPKviiiPh+0x222>
  4c4aa4:	4646      	mov	r6, r8
  4c4aa6:	68b1      	ldr	r1, [r6, #8]
  4c4aa8:	110d      	asrs	r5, r1, #4
  4c4aaa:	4329      	orrs	r1, r5
  4c4aac:	60b1      	str	r1, [r6, #8]
  4c4aae:	210f      	movs	r1, #15
  4c4ab0:	60d9      	str	r1, [r3, #12]
  4c4ab2:	3310      	adds	r3, #16
  4c4ab4:	2801      	cmp	r0, #1
  4c4ab6:	d02c      	beq.n	4c4b12 <_Z15PVRTCDecompressPKviiiPh+0x286>
  4c4ab8:	465e      	mov	r6, fp
  4c4aba:	6871      	ldr	r1, [r6, #4]
  4c4abc:	9d0c      	ldr	r5, [sp, #48]
  4c4abe:	2001      	movs	r0, #1
  4c4ac0:	4229      	tst	r1, r5
  4c4ac2:	d1e5      	bne.n	4c4a90 <_Z15PVRTCDecompressPKviiiPh+0x204>
  4c4ac4:	09ce      	lsrs	r6, r1, #7
  4c4ac6:	4665      	mov	r5, ip
  4c4ac8:	4035      	ands	r5, r6
  4c4aca:	9505      	str	r5, [sp, #20]
  4c4acc:	08ce      	lsrs	r6, r1, #3
  4c4ace:	4665      	mov	r5, ip
  4c4ad0:	402e      	ands	r6, r5
  4c4ad2:	9607      	str	r6, [sp, #28]
  4c4ad4:	9e05      	ldr	r6, [sp, #20]
  4c4ad6:	1136      	asrs	r6, r6, #4
  4c4ad8:	46b2      	mov	sl, r6
  4c4ada:	9e05      	ldr	r6, [sp, #20]
  4c4adc:	4655      	mov	r5, sl
  4c4ade:	432e      	orrs	r6, r5
  4c4ae0:	601e      	str	r6, [r3, #0]
  4c4ae2:	9d07      	ldr	r5, [sp, #28]
  4c4ae4:	112e      	asrs	r6, r5, #4
  4c4ae6:	4335      	orrs	r5, r6
  4c4ae8:	605d      	str	r5, [r3, #4]
  4c4aea:	250f      	movs	r5, #15
  4c4aec:	400d      	ands	r5, r1
  4c4aee:	006d      	lsls	r5, r5, #1
  4c4af0:	609d      	str	r5, [r3, #8]
  4c4af2:	2800      	cmp	r0, #0
  4c4af4:	d000      	beq.n	4c4af8 <_Z15PVRTCDecompressPKviiiPh+0x26c>
  4c4af6:	e0be      	b.n	4c4c76 <_Z15PVRTCDecompressPKviiiPh+0x3ea>
  4c4af8:	4646      	mov	r6, r8
  4c4afa:	68b5      	ldr	r5, [r6, #8]
  4c4afc:	10ee      	asrs	r6, r5, #3
  4c4afe:	4335      	orrs	r5, r6
  4c4b00:	4646      	mov	r6, r8
  4c4b02:	60b5      	str	r5, [r6, #8]
  4c4b04:	0ac9      	lsrs	r1, r1, #11
  4c4b06:	250e      	movs	r5, #14
  4c4b08:	4029      	ands	r1, r5
  4c4b0a:	60d9      	str	r1, [r3, #12]
  4c4b0c:	3310      	adds	r3, #16
  4c4b0e:	2801      	cmp	r0, #1
  4c4b10:	d1d2      	bne.n	4c4ab8 <_Z15PVRTCDecompressPKviiiPh+0x22c>
  4c4b12:	464e      	mov	r6, r9
  4c4b14:	6833      	ldr	r3, [r6, #0]
  4c4b16:	9f1a      	ldr	r7, [sp, #104]
  4c4b18:	6859      	ldr	r1, [r3, #4]
  4c4b1a:	681b      	ldr	r3, [r3, #0]
  4c4b1c:	4008      	ands	r0, r1
  4c4b1e:	2f00      	cmp	r7, #0
  4c4b20:	d000      	beq.n	4c4b24 <_Z15PVRTCDecompressPKviiiPh+0x298>
  4c4b22:	e0af      	b.n	4c4c84 <_Z15PVRTCDecompressPKviiiPh+0x3f8>
  4c4b24:	9f0f      	ldr	r7, [sp, #60]
  4c4b26:	9910      	ldr	r1, [sp, #64]
  4c4b28:	2500      	movs	r5, #0
  4c4b2a:	00bf      	lsls	r7, r7, #2
  4c4b2c:	46b4      	mov	ip, r6
  4c4b2e:	468a      	mov	sl, r1
  4c4b30:	46a9      	mov	r9, r5
  4c4b32:	46b8      	mov	r8, r7
  4c4b34:	1c06      	adds	r6, r0, #0
  4c4b36:	9908      	ldr	r1, [sp, #32]
  4c4b38:	9809      	ldr	r0, [sp, #36]
  4c4b3a:	1c0f      	adds	r7, r1, #0
  4c4b3c:	1c05      	adds	r5, r0, #0
  4c4b3e:	4457      	add	r7, sl
  4c4b40:	4455      	add	r5, sl
  4c4b42:	4447      	add	r7, r8
  4c4b44:	4445      	add	r5, r8
  4c4b46:	2100      	movs	r1, #0
  4c4b48:	1c18      	adds	r0, r3, #0
  4c4b4a:	4020      	ands	r0, r4
  4c4b4c:	3101      	adds	r1, #1
  4c4b4e:	c740      	stmia	r7!, {r6}
  4c4b50:	089b      	lsrs	r3, r3, #2
  4c4b52:	c501      	stmia	r5!, {r0}
  4c4b54:	2904      	cmp	r1, #4
  4c4b56:	d1f7      	bne.n	4c4b48 <_Z15PVRTCDecompressPKviiiPh+0x2bc>
  4c4b58:	2501      	movs	r5, #1
  4c4b5a:	44a9      	add	r9, r5
  4c4b5c:	2740      	movs	r7, #64
  4c4b5e:	4648      	mov	r0, r9
  4c4b60:	44ba      	add	sl, r7
  4c4b62:	2804      	cmp	r0, #4
  4c4b64:	d1e7      	bne.n	4c4b36 <_Z15PVRTCDecompressPKviiiPh+0x2aa>
  4c4b66:	990a      	ldr	r1, [sp, #40]
  4c4b68:	4666      	mov	r6, ip
  4c4b6a:	3604      	adds	r6, #4
  4c4b6c:	3101      	adds	r1, #1
  4c4b6e:	910a      	str	r1, [sp, #40]
  4c4b70:	2902      	cmp	r1, #2
  4c4b72:	d000      	beq.n	4c4b76 <_Z15PVRTCDecompressPKviiiPh+0x2ea>
  4c4b74:	e0be      	b.n	4c4cf4 <_Z15PVRTCDecompressPKviiiPh+0x468>
  4c4b76:	9d10      	ldr	r5, [sp, #64]
  4c4b78:	9b0e      	ldr	r3, [sp, #56]
  4c4b7a:	3501      	adds	r5, #1
  4c4b7c:	3301      	adds	r3, #1
  4c4b7e:	35ff      	adds	r5, #255
  4c4b80:	930e      	str	r3, [sp, #56]
  4c4b82:	9510      	str	r5, [sp, #64]
  4c4b84:	2b02      	cmp	r3, #2
  4c4b86:	d000      	beq.n	4c4b8a <_Z15PVRTCDecompressPKviiiPh+0x2fe>
  4c4b88:	e75e      	b.n	4c4a48 <_Z15PVRTCDecompressPKviiiPh+0x1bc>
  4c4b8a:	981e      	ldr	r0, [sp, #120]
  4c4b8c:	990d      	ldr	r1, [sp, #52]
  4c4b8e:	2210      	movs	r2, #16
  4c4b90:	9d2d      	ldr	r5, [sp, #180]
  4c4b92:	f5ba e88c 	blx	27ecac <_stack+0x1fecac>
  4c4b96:	9814      	ldr	r0, [sp, #80]
  4c4b98:	991d      	ldr	r1, [sp, #116]
  4c4b9a:	9e15      	ldr	r6, [sp, #84]
  4c4b9c:	9f0b      	ldr	r7, [sp, #44]
  4c4b9e:	9002      	str	r0, [sp, #8]
  4c4ba0:	9103      	str	r1, [sp, #12]
  4c4ba2:	9816      	ldr	r0, [sp, #88]
  4c4ba4:	9922      	ldr	r1, [sp, #136]
  4c4ba6:	9a23      	ldr	r2, [sp, #140]
  4c4ba8:	9b24      	ldr	r3, [sp, #144]
  4c4baa:	9600      	str	r6, [sp, #0]
  4c4bac:	9701      	str	r7, [sp, #4]
  4c4bae:	f7ff fd21 	bl	4c45f4 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi>
  4c4bb2:	9a14      	ldr	r2, [sp, #80]
  4c4bb4:	9b1c      	ldr	r3, [sp, #112]
  4c4bb6:	9825      	ldr	r0, [sp, #148]
  4c4bb8:	9202      	str	r2, [sp, #8]
  4c4bba:	9303      	str	r3, [sp, #12]
  4c4bbc:	9927      	ldr	r1, [sp, #156]
  4c4bbe:	9a28      	ldr	r2, [sp, #160]
  4c4bc0:	9b29      	ldr	r3, [sp, #164]
  4c4bc2:	9600      	str	r6, [sp, #0]
  4c4bc4:	9701      	str	r7, [sp, #4]
  4c4bc6:	f7ff fd15 	bl	4c45f4 <_ZL18InterpolateColoursPKiS0_S0_S0_iiiPi>
  4c4bca:	982a      	ldr	r0, [sp, #168]
  4c4bcc:	9e08      	ldr	r6, [sp, #32]
  4c4bce:	9f2b      	ldr	r7, [sp, #172]
  4c4bd0:	9002      	str	r0, [sp, #8]
  4c4bd2:	9914      	ldr	r1, [sp, #80]
  4c4bd4:	980b      	ldr	r0, [sp, #44]
  4c4bd6:	9b09      	ldr	r3, [sp, #36]
  4c4bd8:	9a15      	ldr	r2, [sp, #84]
  4c4bda:	9600      	str	r6, [sp, #0]
  4c4bdc:	9701      	str	r7, [sp, #4]
  4c4bde:	f7ff fda3 	bl	4c4728 <_ZL18GetModulationValueiiiPA16_KiS1_PiS2_>
  4c4be2:	4919      	ldr	r1, [pc, #100]	(4c4c48 <_Z15PVRTCDecompressPKviiiPh+0x3bc>)
  4c4be4:	9e1c      	ldr	r6, [sp, #112]
  4c4be6:	9f1d      	ldr	r7, [sp, #116]
  4c4be8:	4469      	add	r1, sp
  4c4bea:	6808      	ldr	r0, [r1, #0]
  4c4bec:	2300      	movs	r3, #0
  4c4bee:	58fa      	ldr	r2, [r7, r3]
  4c4bf0:	58f1      	ldr	r1, [r6, r3]
  4c4bf2:	1a89      	subs	r1, r1, r2
  4c4bf4:	4341      	muls	r1, r0
  4c4bf6:	00d2      	lsls	r2, r2, #3
  4c4bf8:	188a      	adds	r2, r1, r2
  4c4bfa:	10d2      	asrs	r2, r2, #3
  4c4bfc:	50ea      	str	r2, [r5, r3]
  4c4bfe:	3304      	adds	r3, #4
  4c4c00:	2b10      	cmp	r3, #16
  4c4c02:	d1f4      	bne.n	4c4bee <_Z15PVRTCDecompressPKviiiPh+0x362>
  4c4c04:	22b3      	movs	r2, #179
  4c4c06:	00d2      	lsls	r2, r2, #3
  4c4c08:	446a      	add	r2, sp
  4c4c0a:	6813      	ldr	r3, [r2, #0]
  4c4c0c:	2b00      	cmp	r3, #0
  4c4c0e:	d000      	beq.n	4c4c12 <_Z15PVRTCDecompressPKviiiPh+0x386>
  4c4c10:	e09a      	b.n	4c4d48 <_Z15PVRTCDecompressPKviiiPh+0x4bc>
  4c4c12:	7b2a      	ldrb	r2, [r5, #12]
  4c4c14:	20b9      	movs	r0, #185
  4c4c16:	9f0b      	ldr	r7, [sp, #44]
  4c4c18:	9e20      	ldr	r6, [sp, #128]
  4c4c1a:	00c0      	lsls	r0, r0, #3
  4c4c1c:	4468      	add	r0, sp
  4c4c1e:	6800      	ldr	r0, [r0, #0]
  4c4c20:	6829      	ldr	r1, [r5, #0]
  4c4c22:	19f3      	adds	r3, r6, r7
  4c4c24:	009b      	lsls	r3, r3, #2
  4c4c26:	54c1      	strb	r1, [r0, r3]
  4c4c28:	6869      	ldr	r1, [r5, #4]
  4c4c2a:	18c3      	adds	r3, r0, r3
  4c4c2c:	3701      	adds	r7, #1
  4c4c2e:	7059      	strb	r1, [r3, #1]
  4c4c30:	68a9      	ldr	r1, [r5, #8]
  4c4c32:	70da      	strb	r2, [r3, #3]
  4c4c34:	7099      	strb	r1, [r3, #2]
  4c4c36:	9a1f      	ldr	r2, [sp, #124]
  4c4c38:	970b      	str	r7, [sp, #44]
  4c4c3a:	42ba      	cmp	r2, r7
  4c4c3c:	dd00      	ble.n	4c4c40 <_Z15PVRTCDecompressPKviiiPh+0x3b4>
  4c4c3e:	e6bc      	b.n	4c49ba <_Z15PVRTCDecompressPKviiiPh+0x12e>
  4c4c40:	e006      	b.n	4c4c50 <_Z15PVRTCDecompressPKviiiPh+0x3c4>
  4c4c42:	46c0      	nop			(mov r8, r8)
  4c4c44:	fffffa5c 	.word	0xfffffa5c
  4c4c48:	0000059c 	.word	0x0000059c
  4c4c4c:	0000fffe 	.word	0x0000fffe
  4c4c50:	9b14      	ldr	r3, [sp, #80]
  4c4c52:	9d20      	ldr	r5, [sp, #128]
  4c4c54:	9e1f      	ldr	r6, [sp, #124]
  4c4c56:	9f2e      	ldr	r7, [sp, #184]
  4c4c58:	3301      	adds	r3, #1
  4c4c5a:	19ad      	adds	r5, r5, r6
  4c4c5c:	9314      	str	r3, [sp, #80]
  4c4c5e:	9520      	str	r5, [sp, #128]
  4c4c60:	429f      	cmp	r7, r3
  4c4c62:	dd00      	ble.n	4c4c66 <_Z15PVRTCDecompressPKviiiPh+0x3da>
  4c4c64:	e64e      	b.n	4c4904 <_Z15PVRTCDecompressPKviiiPh+0x78>
  4c4c66:	4b3a      	ldr	r3, [pc, #232]	(4c4d50 <_Z15PVRTCDecompressPKviiiPh+0x4c4>)
  4c4c68:	449d      	add	sp, r3
  4c4c6a:	bc3c      	pop	{r2, r3, r4, r5}
  4c4c6c:	4690      	mov	r8, r2
  4c4c6e:	4699      	mov	r9, r3
  4c4c70:	46a2      	mov	sl, r4
  4c4c72:	46ab      	mov	fp, r5
  4c4c74:	bdf0      	pop	{r4, r5, r6, r7, pc}
  4c4c76:	4646      	mov	r6, r8
  4c4c78:	68b5      	ldr	r5, [r6, #8]
  4c4c7a:	112e      	asrs	r6, r5, #4
  4c4c7c:	4335      	orrs	r5, r6
  4c4c7e:	4646      	mov	r6, r8
  4c4c80:	60b5      	str	r5, [r6, #8]
  4c4c82:	e73f      	b.n	4c4b04 <_Z15PVRTCDecompressPKviiiPh+0x278>
  4c4c84:	2800      	cmp	r0, #0
  4c4c86:	d13a      	bne.n	4c4cfe <_Z15PVRTCDecompressPKviiiPh+0x472>
  4c4c88:	9910      	ldr	r1, [sp, #64]
  4c4c8a:	9f0f      	ldr	r7, [sp, #60]
  4c4c8c:	2500      	movs	r5, #0
  4c4c8e:	468a      	mov	sl, r1
  4c4c90:	00bf      	lsls	r7, r7, #2
  4c4c92:	1c31      	adds	r1, r6, #0
  4c4c94:	46a9      	mov	r9, r5
  4c4c96:	4656      	mov	r6, sl
  4c4c98:	46b8      	mov	r8, r7
  4c4c9a:	468a      	mov	sl, r1
  4c4c9c:	9d08      	ldr	r5, [sp, #32]
  4c4c9e:	9909      	ldr	r1, [sp, #36]
  4c4ca0:	9607      	str	r6, [sp, #28]
  4c4ca2:	19af      	adds	r7, r5, r6
  4c4ca4:	198d      	adds	r5, r1, r6
  4c4ca6:	4447      	add	r7, r8
  4c4ca8:	4445      	add	r5, r8
  4c4caa:	2100      	movs	r1, #0
  4c4cac:	e006      	b.n	4c4cbc <_Z15PVRTCDecompressPKviiiPh+0x430>
  4c4cae:	3101      	adds	r1, #1
  4c4cb0:	602c      	str	r4, [r5, #0]
  4c4cb2:	085b      	lsrs	r3, r3, #1
  4c4cb4:	3704      	adds	r7, #4
  4c4cb6:	3504      	adds	r5, #4
  4c4cb8:	2908      	cmp	r1, #8
  4c4cba:	d00c      	beq.n	4c4cd6 <_Z15PVRTCDecompressPKviiiPh+0x44a>
  4c4cbc:	1c1e      	adds	r6, r3, #0
  4c4cbe:	6038      	str	r0, [r7, #0]
  4c4cc0:	4016      	ands	r6, r2
  4c4cc2:	46b4      	mov	ip, r6
  4c4cc4:	d1f3      	bne.n	4c4cae <_Z15PVRTCDecompressPKviiiPh+0x422>
  4c4cc6:	4666      	mov	r6, ip
  4c4cc8:	3101      	adds	r1, #1
  4c4cca:	602e      	str	r6, [r5, #0]
  4c4ccc:	085b      	lsrs	r3, r3, #1
  4c4cce:	3704      	adds	r7, #4
  4c4cd0:	3504      	adds	r5, #4
  4c4cd2:	2908      	cmp	r1, #8
  4c4cd4:	d1f2      	bne.n	4c4cbc <_Z15PVRTCDecompressPKviiiPh+0x430>
  4c4cd6:	9e07      	ldr	r6, [sp, #28]
  4c4cd8:	2701      	movs	r7, #1
  4c4cda:	44b9      	add	r9, r7
  4c4cdc:	4649      	mov	r1, r9
  4c4cde:	3640      	adds	r6, #64
  4c4ce0:	2904      	cmp	r1, #4
  4c4ce2:	d1db      	bne.n	4c4c9c <_Z15PVRTCDecompressPKviiiPh+0x410>
  4c4ce4:	990a      	ldr	r1, [sp, #40]
  4c4ce6:	4656      	mov	r6, sl
  4c4ce8:	3604      	adds	r6, #4
  4c4cea:	3101      	adds	r1, #1
  4c4cec:	910a      	str	r1, [sp, #40]
  4c4cee:	2902      	cmp	r1, #2
  4c4cf0:	d100      	bne.n	4c4cf4 <_Z15PVRTCDecompressPKviiiPh+0x468>
  4c4cf2:	e740      	b.n	4c4b76 <_Z15PVRTCDecompressPKviiiPh+0x2ea>
  4c4cf4:	9d0f      	ldr	r5, [sp, #60]
  4c4cf6:	9f18      	ldr	r7, [sp, #96]
  4c4cf8:	19ed      	adds	r5, r5, r7
  4c4cfa:	950f      	str	r5, [sp, #60]
  4c4cfc:	e6b0      	b.n	4c4a60 <_Z15PVRTCDecompressPKviiiPh+0x1d4>
  4c4cfe:	9d0f      	ldr	r5, [sp, #60]
  4c4d00:	9810      	ldr	r0, [sp, #64]
  4c4d02:	2100      	movs	r1, #0
  4c4d04:	00ad      	lsls	r5, r5, #2
  4c4d06:	4682      	mov	sl, r0
  4c4d08:	46a8      	mov	r8, r5
  4c4d0a:	46cc      	mov	ip, r9
  4c4d0c:	1c0e      	adds	r6, r1, #0
  4c4d0e:	9908      	ldr	r1, [sp, #32]
  4c4d10:	9f09      	ldr	r7, [sp, #36]
  4c4d12:	1c08      	adds	r0, r1, #0
  4c4d14:	1c3d      	adds	r5, r7, #0
  4c4d16:	4450      	add	r0, sl
  4c4d18:	4455      	add	r5, sl
  4c4d1a:	4440      	add	r0, r8
  4c4d1c:	4445      	add	r5, r8
  4c4d1e:	2100      	movs	r1, #0
  4c4d20:	1c0f      	adds	r7, r1, #0
  4c4d22:	4077      	eors	r7, r6
  4c4d24:	6002      	str	r2, [r0, #0]
  4c4d26:	4217      	tst	r7, r2
  4c4d28:	d103      	bne.n	4c4d32 <_Z15PVRTCDecompressPKviiiPh+0x4a6>
  4c4d2a:	1c1f      	adds	r7, r3, #0
  4c4d2c:	4027      	ands	r7, r4
  4c4d2e:	602f      	str	r7, [r5, #0]
  4c4d30:	089b      	lsrs	r3, r3, #2
  4c4d32:	3101      	adds	r1, #1
  4c4d34:	3004      	adds	r0, #4
  4c4d36:	3504      	adds	r5, #4
  4c4d38:	2908      	cmp	r1, #8
  4c4d3a:	d1f1      	bne.n	4c4d20 <_Z15PVRTCDecompressPKviiiPh+0x494>
  4c4d3c:	2740      	movs	r7, #64
  4c4d3e:	3601      	adds	r6, #1
  4c4d40:	44ba      	add	sl, r7
  4c4d42:	2e04      	cmp	r6, #4
  4c4d44:	d1e3      	bne.n	4c4d0e <_Z15PVRTCDecompressPKviiiPh+0x482>
  4c4d46:	e70e      	b.n	4c4b66 <_Z15PVRTCDecompressPKviiiPh+0x2da>
  4c4d48:	2300      	movs	r3, #0
  4c4d4a:	60eb      	str	r3, [r5, #12]
  4c4d4c:	2200      	movs	r2, #0
  4c4d4e:	e761      	b.n	4c4c14 <_Z15PVRTCDecompressPKviiiPh+0x388>
  4c4d50:	000005a4 	.word	0x000005a4
