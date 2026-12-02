/* _ZN11FileManagerC1Eb
 * FileManager::FileManager(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59580
 * Address: 0x00281cbd  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59580
 * Status: analysis listing
 */

00281cbc <_ZN11FileManagerC1Eb>:
  281cbc:	b5f0      	push	{r4, r5, r6, r7, lr}
  281cbe:	465f      	mov	r7, fp
  281cc0:	4656      	mov	r6, sl
  281cc2:	464d      	mov	r5, r9
  281cc4:	4644      	mov	r4, r8
  281cc6:	b4f0      	push	{r4, r5, r6, r7}
  281cc8:	4946      	ldr	r1, [pc, #280]	(281de4 <_ZN11FileManagerC1Eb+0x128>)
  281cca:	4a47      	ldr	r2, [pc, #284]	(281de8 <_ZN11FileManagerC1Eb+0x12c>)
  281ccc:	4c47      	ldr	r4, [pc, #284]	(281dec <_ZN11FileManagerC1Eb+0x130>)
  281cce:	4688      	mov	r8, r1
  281cd0:	44f8      	add	r8, pc
  281cd2:	4641      	mov	r1, r8
  281cd4:	588b      	ldr	r3, [r1, r2]
  281cd6:	44a5      	add	sp, r4
  281cd8:	9201      	str	r2, [sp, #4]
  281cda:	4a45      	ldr	r2, [pc, #276]	(281df0 <_ZN11FileManagerC1Eb+0x134>)
  281cdc:	681b      	ldr	r3, [r3, #0]
  281cde:	1c06      	adds	r6, r0, #0
  281ce0:	446a      	add	r2, sp
  281ce2:	6013      	str	r3, [r2, #0]
  281ce4:	2300      	movs	r3, #0
  281ce6:	6003      	str	r3, [r0, #0]
  281ce8:	4842      	ldr	r0, [pc, #264]	(281df4 <_ZN11FileManagerC1Eb+0x138>)
  281cea:	a906      	add	r1, sp, #24
  281cec:	af02      	add	r7, sp, #8
  281cee:	4440      	add	r0, r8
  281cf0:	f0e7 ffee 	bl	369cd0 <_ZN10FileStream4LoadEPKcPi>
  281cf4:	ab07      	add	r3, sp, #28
  281cf6:	4681      	mov	r9, r0
  281cf8:	469a      	mov	sl, r3
  281cfa:	1c18      	adds	r0, r3, #0
  281cfc:	2101      	movs	r1, #1
  281cfe:	464b      	mov	r3, r9
  281d00:	9a06      	ldr	r2, [sp, #24]
  281d02:	f0e7 fb59 	bl	3693b8 <_ZN12BufferStreamC1EiiPv>
  281d06:	4651      	mov	r1, sl
  281d08:	2201      	movs	r2, #1
  281d0a:	1c38      	adds	r0, r7, #0
  281d0c:	f0e7 fe1e 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  281d10:	4939      	ldr	r1, [pc, #228]	(281df8 <_ZN11FileManagerC1Eb+0x13c>)
  281d12:	4645      	mov	r5, r8
  281d14:	2259      	movs	r2, #89
  281d16:	468b      	mov	fp, r1
  281d18:	445d      	add	r5, fp
  281d1a:	1c29      	adds	r1, r5, #0
  281d1c:	2301      	movs	r3, #1
  281d1e:	2008      	movs	r0, #8
  281d20:	f7ff fbfe 	bl	281520 <_Z11CustomAllocjPKcii>
  281d24:	1c04      	adds	r4, r0, #0
  281d26:	6030      	str	r0, [r6, #0]
  281d28:	1c38      	adds	r0, r7, #0
  281d2a:	f0e7 fc9b 	bl	369664 <_ZN10DataStream7ReadIntEv>
  281d2e:	6020      	str	r0, [r4, #0]
  281d30:	6834      	ldr	r4, [r6, #0]
  281d32:	225b      	movs	r2, #91
  281d34:	2302      	movs	r3, #2
  281d36:	6820      	ldr	r0, [r4, #0]
  281d38:	1c29      	adds	r1, r5, #0
  281d3a:	00c0      	lsls	r0, r0, #3
  281d3c:	f7ff fbf0 	bl	281520 <_Z11CustomAllocjPKcii>
  281d40:	6060      	str	r0, [r4, #4]
  281d42:	6833      	ldr	r3, [r6, #0]
  281d44:	681a      	ldr	r2, [r3, #0]
  281d46:	2a00      	cmp	r2, #0
  281d48:	dd10      	ble.n	281d6c <_ZN11FileManagerC1Eb+0xb0>
  281d4a:	2400      	movs	r4, #0
  281d4c:	685d      	ldr	r5, [r3, #4]
  281d4e:	00e2      	lsls	r2, r4, #3
  281d50:	1c38      	adds	r0, r7, #0
  281d52:	18ad      	adds	r5, r5, r2
  281d54:	f0e7 fdbe 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  281d58:	6028      	str	r0, [r5, #0]
  281d5a:	1c38      	adds	r0, r7, #0
  281d5c:	f0e7 fdba 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  281d60:	6068      	str	r0, [r5, #4]
  281d62:	6833      	ldr	r3, [r6, #0]
  281d64:	3401      	adds	r4, #1
  281d66:	681a      	ldr	r2, [r3, #0]
  281d68:	42a2      	cmp	r2, r4
  281d6a:	dcef      	bgt.n	281d4c <_ZN11FileManagerC1Eb+0x90>
  281d6c:	1c38      	adds	r0, r7, #0
  281d6e:	f0e8 f977 	bl	36a060 <_ZN6Stream5CloseEv>
  281d72:	4650      	mov	r0, sl
  281d74:	f0e7 f9a8 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  281d78:	4648      	mov	r0, r9
  281d7a:	f0e7 fe39 	bl	3699f0 <_ZN10FileStream6UnloadEPv>
  281d7e:	6833      	ldr	r3, [r6, #0]
  281d80:	4641      	mov	r1, r8
  281d82:	4459      	add	r1, fp
  281d84:	681c      	ldr	r4, [r3, #0]
  281d86:	2263      	movs	r2, #99
  281d88:	2302      	movs	r3, #2
  281d8a:	0120      	lsls	r0, r4, #4
  281d8c:	f7ff fbc8 	bl	281520 <_Z11CustomAllocjPKcii>
  281d90:	2c00      	cmp	r4, #0
  281d92:	d00a      	beq.n	281daa <_ZN11FileManagerC1Eb+0xee>
  281d94:	1c03      	adds	r3, r0, #0
  281d96:	2100      	movs	r1, #0
  281d98:	2200      	movs	r2, #0
  281d9a:	3101      	adds	r1, #1
  281d9c:	601a      	str	r2, [r3, #0]
  281d9e:	605a      	str	r2, [r3, #4]
  281da0:	609a      	str	r2, [r3, #8]
  281da2:	731a      	strb	r2, [r3, #12]
  281da4:	3310      	adds	r3, #16
  281da6:	42a1      	cmp	r1, r4
  281da8:	d1f7      	bne.n	281d9a <_ZN11FileManagerC1Eb+0xde>
  281daa:	4b14      	ldr	r3, [pc, #80]	(281dfc <_ZN11FileManagerC1Eb+0x140>)
  281dac:	4641      	mov	r1, r8
  281dae:	60b0      	str	r0, [r6, #8]
  281db0:	58cb      	ldr	r3, [r1, r3]
  281db2:	4650      	mov	r0, sl
  281db4:	3308      	adds	r3, #8
  281db6:	9302      	str	r3, [sp, #8]
  281db8:	f0e7 f9aa 	bl	369110 <_ZN12BufferStreamD1Ev>
  281dbc:	9901      	ldr	r1, [sp, #4]
  281dbe:	4642      	mov	r2, r8
  281dc0:	1c30      	adds	r0, r6, #0
  281dc2:	5853      	ldr	r3, [r2, r1]
  281dc4:	490a      	ldr	r1, [pc, #40]	(281df0 <_ZN11FileManagerC1Eb+0x134>)
  281dc6:	4469      	add	r1, sp
  281dc8:	680a      	ldr	r2, [r1, #0]
  281dca:	681b      	ldr	r3, [r3, #0]
  281dcc:	429a      	cmp	r2, r3
  281dce:	d107      	bne.n	281de0 <_ZN11FileManagerC1Eb+0x124>
  281dd0:	4b0b      	ldr	r3, [pc, #44]	(281e00 <_ZN11FileManagerC1Eb+0x144>)
  281dd2:	449d      	add	sp, r3
  281dd4:	bc3c      	pop	{r2, r3, r4, r5}
  281dd6:	4690      	mov	r8, r2
  281dd8:	4699      	mov	r9, r3
  281dda:	46a2      	mov	sl, r4
  281ddc:	46ab      	mov	fp, r5
  281dde:	bdf0      	pop	{r4, r5, r6, r7, pc}
  281de0:	f7fc ed36 	blx	27e850 <_stack+0x1fe850>
  281de4:	003f1eb4 	.word	0x003f1eb4
  281de8:	00002ec8 	.word	0x00002ec8
  281dec:	fffffbbc 	.word	0xfffffbbc
  281df0:	0000043c 	.word	0x0000043c
  281df4:	fff43784 	.word	0xfff43784
  281df8:	fff43790 	.word	0xfff43790
  281dfc:	00002348 	.word	0x00002348
  281e00:	00000444 	.word	0x00000444
