/* _ZN11MenuManager13drawLowMemoryEv
 * MenuManager::drawLowMemory()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56839
 * Address: 0x00356a1d  Size: 0x1bc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56839
 * Status: analysis listing
 */

00356a1c <_ZN11MenuManager13drawLowMemoryEv>:
  356a1c:	b5f0      	push	{r4, r5, r6, r7, lr}
  356a1e:	465f      	mov	r7, fp
  356a20:	4656      	mov	r6, sl
  356a22:	464d      	mov	r5, r9
  356a24:	4644      	mov	r4, r8
  356a26:	b4f0      	push	{r4, r5, r6, r7}
  356a28:	b0a7      	sub	sp, #156
  356a2a:	f72b fced 	bl	282408 <_ZN11Application11GetInstanceEv>
  356a2e:	4d64      	ldr	r5, [pc, #400]	(356bc0 <_ZN11MenuManager13drawLowMemoryEv+0x1a4>)
  356a30:	4c64      	ldr	r4, [pc, #400]	(356bc4 <_ZN11MenuManager13drawLowMemoryEv+0x1a8>)
  356a32:	5943      	ldr	r3, [r0, r5]
  356a34:	447c      	add	r4, pc
  356a36:	691b      	ldr	r3, [r3, #16]
  356a38:	469a      	mov	sl, r3
  356a3a:	f72b fce5 	bl	282408 <_ZN11Application11GetInstanceEv>
  356a3e:	5943      	ldr	r3, [r0, r5]
  356a40:	4d61      	ldr	r5, [pc, #388]	(356bc8 <_ZN11MenuManager13drawLowMemoryEv+0x1ac>)
  356a42:	695b      	ldr	r3, [r3, #20]
  356a44:	1966      	adds	r6, r4, r5
  356a46:	6eb7      	ldr	r7, [r6, #104]
  356a48:	9302      	str	r3, [sp, #8]
  356a4a:	2301      	movs	r3, #1
  356a4c:	401f      	ands	r7, r3
  356a4e:	d015      	beq.n	356a7c <_ZN11MenuManager13drawLowMemoryEv+0x60>
  356a50:	1963      	adds	r3, r4, r5
  356a52:	6edb      	ldr	r3, [r3, #108]
  356a54:	2b00      	cmp	r3, #0
  356a56:	d100      	bne.n	356a5a <_ZN11MenuManager13drawLowMemoryEv+0x3e>
  356a58:	e096      	b.n	356b88 <_ZN11MenuManager13drawLowMemoryEv+0x16c>
  356a5a:	1967      	adds	r7, r4, r5
  356a5c:	6f3b      	ldr	r3, [r7, #112]
  356a5e:	2610      	movs	r6, #16
  356a60:	1c19      	adds	r1, r3, #0
  356a62:	4031      	ands	r1, r6
  356a64:	4688      	mov	r8, r1
  356a66:	d01d      	beq.n	356aa4 <_ZN11MenuManager13drawLowMemoryEv+0x88>
  356a68:	1964      	adds	r4, r4, r5
  356a6a:	3301      	adds	r3, #1
  356a6c:	6723      	str	r3, [r4, #112]
  356a6e:	b027      	add	sp, #156
  356a70:	bc3c      	pop	{r2, r3, r4, r5}
  356a72:	4690      	mov	r8, r2
  356a74:	4699      	mov	r9, r3
  356a76:	46a2      	mov	sl, r4
  356a78:	46ab      	mov	fp, r5
  356a7a:	bdf0      	pop	{r4, r5, r6, r7, pc}
  356a7c:	2068      	movs	r0, #104
  356a7e:	1980      	adds	r0, r0, r6
  356a80:	4680      	mov	r8, r0
  356a82:	f728 e8c6 	blx	27ec10 <_stack+0x1fec10>
  356a86:	2800      	cmp	r0, #0
  356a88:	d0e2      	beq.n	356a50 <_ZN11MenuManager13drawLowMemoryEv+0x34>
  356a8a:	4640      	mov	r0, r8
  356a8c:	66f7      	str	r7, [r6, #108]
  356a8e:	f728 e9e0 	blx	27ee50 <_stack+0x1fee50>
  356a92:	4b4e      	ldr	r3, [pc, #312]	(356bcc <_ZN11MenuManager13drawLowMemoryEv+0x1b0>)
  356a94:	1c30      	adds	r0, r6, #0
  356a96:	306c      	adds	r0, #108
  356a98:	58e1      	ldr	r1, [r4, r3]
  356a9a:	4b4d      	ldr	r3, [pc, #308]	(356bd0 <_ZN11MenuManager13drawLowMemoryEv+0x1b4>)
  356a9c:	58e2      	ldr	r2, [r4, r3]
  356a9e:	f727 eed2 	blx	27e844 <_stack+0x1fe844>
  356aa2:	e7d5      	b.n	356a50 <_ZN11MenuManager13drawLowMemoryEv+0x34>
  356aa4:	466a      	mov	r2, sp
  356aa6:	3290      	adds	r2, #144
  356aa8:	9203      	str	r2, [sp, #12]
  356aaa:	4a4a      	ldr	r2, [pc, #296]	(356bd4 <_ZN11MenuManager13drawLowMemoryEv+0x1b8>)
  356aac:	23e0      	movs	r3, #224
  356aae:	4650      	mov	r0, sl
  356ab0:	58c1      	ldr	r1, [r0, r3]
  356ab2:	18a2      	adds	r2, r4, r2
  356ab4:	9803      	ldr	r0, [sp, #12]
  356ab6:	2300      	movs	r3, #0
  356ab8:	f0f2 f890 	bl	448bdc <_ZN6glitch5video15CTextureManager10getTextureEPKcS3_>
  356abc:	9824      	ldr	r0, [sp, #144]
  356abe:	2800      	cmp	r0, #0
  356ac0:	d0d5      	beq.n	356a6e <_ZN11MenuManager13drawLowMemoryEv+0x52>
  356ac2:	6efb      	ldr	r3, [r7, #108]
  356ac4:	2b00      	cmp	r3, #0
  356ac6:	d05c      	beq.n	356b82 <_ZN11MenuManager13drawLowMemoryEv+0x166>
  356ac8:	4651      	mov	r1, sl
  356aca:	680b      	ldr	r3, [r1, #0]
  356acc:	aa05      	add	r2, sp, #20
  356ace:	4691      	mov	r9, r2
  356ad0:	6cdb      	ldr	r3, [r3, #76]
  356ad2:	1c10      	adds	r0, r2, #0
  356ad4:	2100      	movs	r1, #0
  356ad6:	2240      	movs	r2, #64
  356ad8:	469b      	mov	fp, r3
  356ada:	f727 ef3e 	blx	27e958 <_stack+0x1fe958>
  356ade:	23fe      	movs	r3, #254
  356ae0:	4648      	mov	r0, r9
  356ae2:	059b      	lsls	r3, r3, #22
  356ae4:	6143      	str	r3, [r0, #20]
  356ae6:	6283      	str	r3, [r0, #40]
  356ae8:	63c3      	str	r3, [r0, #60]
  356aea:	9305      	str	r3, [sp, #20]
  356aec:	2201      	movs	r2, #1
  356aee:	2340      	movs	r3, #64
  356af0:	54c2      	strb	r2, [r0, r3]
  356af2:	2101      	movs	r1, #1
  356af4:	464a      	mov	r2, r9
  356af6:	4650      	mov	r0, sl
  356af8:	47d8      	blx	fp
  356afa:	9903      	ldr	r1, [sp, #12]
  356afc:	a81e      	add	r0, sp, #120
  356afe:	4683      	mov	fp, r0
  356b00:	680b      	ldr	r3, [r1, #0]
  356b02:	4641      	mov	r1, r8
  356b04:	6a5a      	ldr	r2, [r3, #36]
  356b06:	6a9b      	ldr	r3, [r3, #40]
  356b08:	961a      	str	r6, [sp, #104]
  356b0a:	6082      	str	r2, [r0, #8]
  356b0c:	60c3      	str	r3, [r0, #12]
  356b0e:	aa1a      	add	r2, sp, #104
  356b10:	2320      	movs	r3, #32
  356b12:	6056      	str	r6, [r2, #4]
  356b14:	6093      	str	r3, [r2, #8]
  356b16:	60d3      	str	r3, [r2, #12]
  356b18:	ae16      	add	r6, sp, #88
  356b1a:	2301      	movs	r3, #1
  356b1c:	6041      	str	r1, [r0, #4]
  356b1e:	911e      	str	r1, [sp, #120]
  356b20:	425b      	negs	r3, r3
  356b22:	7031      	strb	r1, [r6, #0]
  356b24:	7071      	strb	r1, [r6, #1]
  356b26:	70b1      	strb	r1, [r6, #2]
  356b28:	7131      	strb	r1, [r6, #4]
  356b2a:	7171      	strb	r1, [r6, #5]
  356b2c:	71b1      	strb	r1, [r6, #6]
  356b2e:	7231      	strb	r1, [r6, #8]
  356b30:	7271      	strb	r1, [r6, #9]
  356b32:	72b1      	strb	r1, [r6, #10]
  356b34:	1c39      	adds	r1, r7, #0
  356b36:	70f3      	strb	r3, [r6, #3]
  356b38:	71f3      	strb	r3, [r6, #7]
  356b3a:	72f3      	strb	r3, [r6, #11]
  356b3c:	7333      	strb	r3, [r6, #12]
  356b3e:	7373      	strb	r3, [r6, #13]
  356b40:	73b3      	strb	r3, [r6, #14]
  356b42:	73f3      	strb	r3, [r6, #15]
  356b44:	316c      	adds	r1, #108
  356b46:	4650      	mov	r0, sl
  356b48:	4691      	mov	r9, r2
  356b4a:	f7ff fc3d 	bl	3563c8 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEPKNS3_INS0_19CVertexAttributeMapEEE.clone.1>
  356b4e:	4641      	mov	r1, r8
  356b50:	1c33      	adds	r3, r6, #0
  356b52:	9100      	str	r1, [sp, #0]
  356b54:	9802      	ldr	r0, [sp, #8]
  356b56:	4649      	mov	r1, r9
  356b58:	465a      	mov	r2, fp
  356b5a:	ae23      	add	r6, sp, #140
  356b5c:	f111 f950 	bl	467e00 <_ZN6glitch5video9C2DDriver15draw2DRectangleERKNS_4core4rectIiEES6_PKNS0_6SColorEPS5_>
  356b60:	4642      	mov	r2, r8
  356b62:	4650      	mov	r0, sl
  356b64:	1c31      	adds	r1, r6, #0
  356b66:	9223      	str	r2, [sp, #140]
  356b68:	f7ff fc2e 	bl	3563c8 <_ZN6glitch5video12IVideoDriver11setMaterialERKN5boost13intrusive_ptrINS0_9CMaterialEEEPKNS3_INS0_19CVertexAttributeMapEEE.clone.1>
  356b6c:	1c30      	adds	r0, r6, #0
  356b6e:	f72d f829 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  356b72:	9b03      	ldr	r3, [sp, #12]
  356b74:	6818      	ldr	r0, [r3, #0]
  356b76:	2800      	cmp	r0, #0
  356b78:	d001      	beq.n	356b7e <_ZN11MenuManager13drawLowMemoryEv+0x162>
  356b7a:	f72b fab7 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  356b7e:	6f3b      	ldr	r3, [r7, #112]
  356b80:	e772      	b.n	356a68 <_ZN11MenuManager13drawLowMemoryEv+0x4c>
  356b82:	f72b fab3 	bl	2820ec <_ZNK6glitch17IReferenceCounted4dropEv>
  356b86:	e772      	b.n	356a6e <_ZN11MenuManager13drawLowMemoryEv+0x52>
  356b88:	4912      	ldr	r1, [pc, #72]	(356bd4 <_ZN11MenuManager13drawLowMemoryEv+0x1b8>)
  356b8a:	ae25      	add	r6, sp, #148
  356b8c:	220b      	movs	r2, #11
  356b8e:	1861      	adds	r1, r4, r1
  356b90:	1c30      	adds	r0, r6, #0
  356b92:	f73a f8db 	bl	290d4c <_ZN9GS3DStuff14CreateMaterialEPKcN6glitch5video15E_MATERIAL_TYPEE>
  356b96:	9b25      	ldr	r3, [sp, #148]
  356b98:	2200      	movs	r2, #0
  356b9a:	9322      	str	r3, [sp, #136]
  356b9c:	2b00      	cmp	r3, #0
  356b9e:	d003      	beq.n	356ba8 <_ZN11MenuManager13drawLowMemoryEv+0x18c>
  356ba0:	681a      	ldr	r2, [r3, #0]
  356ba2:	3201      	adds	r2, #1
  356ba4:	601a      	str	r2, [r3, #0]
  356ba6:	9a22      	ldr	r2, [sp, #136]
  356ba8:	1963      	adds	r3, r4, r5
  356baa:	6ed9      	ldr	r1, [r3, #108]
  356bac:	a822      	add	r0, sp, #136
  356bae:	66da      	str	r2, [r3, #108]
  356bb0:	9122      	str	r1, [sp, #136]
  356bb2:	f72d f807 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  356bb6:	1c30      	adds	r0, r6, #0
  356bb8:	f72d f804 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  356bbc:	e74d      	b.n	356a5a <_ZN11MenuManager13drawLowMemoryEv+0x3e>
  356bbe:	46c0      	nop			(mov r8, r8)
  356bc0:	000179bc 	.word	0x000179bc
  356bc4:	0031d150 	.word	0x0031d150
  356bc8:	00434db4 	.word	0x00434db4
  356bcc:	0000083c 	.word	0x0000083c
  356bd0:	00001220 	.word	0x00001220
  356bd4:	fff4f7e4 	.word	0xfff4f7e4
