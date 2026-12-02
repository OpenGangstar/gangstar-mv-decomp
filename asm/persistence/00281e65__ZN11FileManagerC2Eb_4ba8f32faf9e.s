/* _ZN11FileManagerC2Eb
 * FileManager::FileManager(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51615
 * Address: 0x00281e65  Size: 0x148
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51615
 * Status: analysis listing
 */

00281e64 <_ZN11FileManagerC2Eb>:
  281e64:	b5f0      	push	{r4, r5, r6, r7, lr}
  281e66:	465f      	mov	r7, fp
  281e68:	4656      	mov	r6, sl
  281e6a:	464d      	mov	r5, r9
  281e6c:	4644      	mov	r4, r8
  281e6e:	b4f0      	push	{r4, r5, r6, r7}
  281e70:	4946      	ldr	r1, [pc, #280]	(281f8c <_ZN11FileManagerC2Eb+0x128>)
  281e72:	4a47      	ldr	r2, [pc, #284]	(281f90 <_ZN11FileManagerC2Eb+0x12c>)
  281e74:	4c47      	ldr	r4, [pc, #284]	(281f94 <_ZN11FileManagerC2Eb+0x130>)
  281e76:	4688      	mov	r8, r1
  281e78:	44f8      	add	r8, pc
  281e7a:	4641      	mov	r1, r8
  281e7c:	588b      	ldr	r3, [r1, r2]
  281e7e:	44a5      	add	sp, r4
  281e80:	9201      	str	r2, [sp, #4]
  281e82:	4a45      	ldr	r2, [pc, #276]	(281f98 <_ZN11FileManagerC2Eb+0x134>)
  281e84:	681b      	ldr	r3, [r3, #0]
  281e86:	1c06      	adds	r6, r0, #0
  281e88:	446a      	add	r2, sp
  281e8a:	6013      	str	r3, [r2, #0]
  281e8c:	2300      	movs	r3, #0
  281e8e:	6003      	str	r3, [r0, #0]
  281e90:	4842      	ldr	r0, [pc, #264]	(281f9c <_ZN11FileManagerC2Eb+0x138>)
  281e92:	a906      	add	r1, sp, #24
  281e94:	af02      	add	r7, sp, #8
  281e96:	4440      	add	r0, r8
  281e98:	f0e7 ff1a 	bl	369cd0 <_ZN10FileStream4LoadEPKcPi>
  281e9c:	ab07      	add	r3, sp, #28
  281e9e:	4681      	mov	r9, r0
  281ea0:	469a      	mov	sl, r3
  281ea2:	1c18      	adds	r0, r3, #0
  281ea4:	2101      	movs	r1, #1
  281ea6:	464b      	mov	r3, r9
  281ea8:	9a06      	ldr	r2, [sp, #24]
  281eaa:	f0e7 fa85 	bl	3693b8 <_ZN12BufferStreamC1EiiPv>
  281eae:	4651      	mov	r1, sl
  281eb0:	2201      	movs	r2, #1
  281eb2:	1c38      	adds	r0, r7, #0
  281eb4:	f0e7 fd4a 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  281eb8:	4939      	ldr	r1, [pc, #228]	(281fa0 <_ZN11FileManagerC2Eb+0x13c>)
  281eba:	4645      	mov	r5, r8
  281ebc:	2259      	movs	r2, #89
  281ebe:	468b      	mov	fp, r1
  281ec0:	445d      	add	r5, fp
  281ec2:	1c29      	adds	r1, r5, #0
  281ec4:	2301      	movs	r3, #1
  281ec6:	2008      	movs	r0, #8
  281ec8:	f7ff fb2a 	bl	281520 <_Z11CustomAllocjPKcii>
  281ecc:	1c04      	adds	r4, r0, #0
  281ece:	6030      	str	r0, [r6, #0]
  281ed0:	1c38      	adds	r0, r7, #0
  281ed2:	f0e7 fbc7 	bl	369664 <_ZN10DataStream7ReadIntEv>
  281ed6:	6020      	str	r0, [r4, #0]
  281ed8:	6834      	ldr	r4, [r6, #0]
  281eda:	225b      	movs	r2, #91
  281edc:	2302      	movs	r3, #2
  281ede:	6820      	ldr	r0, [r4, #0]
  281ee0:	1c29      	adds	r1, r5, #0
  281ee2:	00c0      	lsls	r0, r0, #3
  281ee4:	f7ff fb1c 	bl	281520 <_Z11CustomAllocjPKcii>
  281ee8:	6060      	str	r0, [r4, #4]
  281eea:	6833      	ldr	r3, [r6, #0]
  281eec:	681a      	ldr	r2, [r3, #0]
  281eee:	2a00      	cmp	r2, #0
  281ef0:	dd10      	ble.n	281f14 <_ZN11FileManagerC2Eb+0xb0>
  281ef2:	2400      	movs	r4, #0
  281ef4:	685d      	ldr	r5, [r3, #4]
  281ef6:	00e2      	lsls	r2, r4, #3
  281ef8:	1c38      	adds	r0, r7, #0
  281efa:	18ad      	adds	r5, r5, r2
  281efc:	f0e7 fcea 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  281f00:	6028      	str	r0, [r5, #0]
  281f02:	1c38      	adds	r0, r7, #0
  281f04:	f0e7 fce6 	bl	3698d4 <_ZN10DataStream21ReadAndAllocateStringEv>
  281f08:	6068      	str	r0, [r5, #4]
  281f0a:	6833      	ldr	r3, [r6, #0]
  281f0c:	3401      	adds	r4, #1
  281f0e:	681a      	ldr	r2, [r3, #0]
  281f10:	42a2      	cmp	r2, r4
  281f12:	dcef      	bgt.n	281ef4 <_ZN11FileManagerC2Eb+0x90>
  281f14:	1c38      	adds	r0, r7, #0
  281f16:	f0e8 f8a3 	bl	36a060 <_ZN6Stream5CloseEv>
  281f1a:	4650      	mov	r0, sl
  281f1c:	f0e7 f8d4 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  281f20:	4648      	mov	r0, r9
  281f22:	f0e7 fd65 	bl	3699f0 <_ZN10FileStream6UnloadEPv>
  281f26:	6833      	ldr	r3, [r6, #0]
  281f28:	4641      	mov	r1, r8
  281f2a:	4459      	add	r1, fp
  281f2c:	681c      	ldr	r4, [r3, #0]
  281f2e:	2263      	movs	r2, #99
  281f30:	2302      	movs	r3, #2
  281f32:	0120      	lsls	r0, r4, #4
  281f34:	f7ff faf4 	bl	281520 <_Z11CustomAllocjPKcii>
  281f38:	2c00      	cmp	r4, #0
  281f3a:	d00a      	beq.n	281f52 <_ZN11FileManagerC2Eb+0xee>
  281f3c:	1c03      	adds	r3, r0, #0
  281f3e:	2100      	movs	r1, #0
  281f40:	2200      	movs	r2, #0
  281f42:	3101      	adds	r1, #1
  281f44:	601a      	str	r2, [r3, #0]
  281f46:	605a      	str	r2, [r3, #4]
  281f48:	609a      	str	r2, [r3, #8]
  281f4a:	731a      	strb	r2, [r3, #12]
  281f4c:	3310      	adds	r3, #16
  281f4e:	42a1      	cmp	r1, r4
  281f50:	d1f7      	bne.n	281f42 <_ZN11FileManagerC2Eb+0xde>
  281f52:	4b14      	ldr	r3, [pc, #80]	(281fa4 <_ZN11FileManagerC2Eb+0x140>)
  281f54:	4641      	mov	r1, r8
  281f56:	60b0      	str	r0, [r6, #8]
  281f58:	58cb      	ldr	r3, [r1, r3]
  281f5a:	4650      	mov	r0, sl
  281f5c:	3308      	adds	r3, #8
  281f5e:	9302      	str	r3, [sp, #8]
  281f60:	f0e7 f8d6 	bl	369110 <_ZN12BufferStreamD1Ev>
  281f64:	9901      	ldr	r1, [sp, #4]
  281f66:	4642      	mov	r2, r8
  281f68:	1c30      	adds	r0, r6, #0
  281f6a:	5853      	ldr	r3, [r2, r1]
  281f6c:	490a      	ldr	r1, [pc, #40]	(281f98 <_ZN11FileManagerC2Eb+0x134>)
  281f6e:	4469      	add	r1, sp
  281f70:	680a      	ldr	r2, [r1, #0]
  281f72:	681b      	ldr	r3, [r3, #0]
  281f74:	429a      	cmp	r2, r3
  281f76:	d107      	bne.n	281f88 <_ZN11FileManagerC2Eb+0x124>
  281f78:	4b0b      	ldr	r3, [pc, #44]	(281fa8 <_ZN11FileManagerC2Eb+0x144>)
  281f7a:	449d      	add	sp, r3
  281f7c:	bc3c      	pop	{r2, r3, r4, r5}
  281f7e:	4690      	mov	r8, r2
  281f80:	4699      	mov	r9, r3
  281f82:	46a2      	mov	sl, r4
  281f84:	46ab      	mov	fp, r5
  281f86:	bdf0      	pop	{r4, r5, r6, r7, pc}
  281f88:	f7fc ec62 	blx	27e850 <_stack+0x1fe850>
  281f8c:	003f1d0c 	.word	0x003f1d0c
  281f90:	00002ec8 	.word	0x00002ec8
  281f94:	fffffbbc 	.word	0xfffffbbc
  281f98:	0000043c 	.word	0x0000043c
  281f9c:	fff43784 	.word	0xfff43784
  281fa0:	fff43790 	.word	0xfff43790
  281fa4:	00002348 	.word	0x00002348
  281fa8:	00000444 	.word	0x00000444
