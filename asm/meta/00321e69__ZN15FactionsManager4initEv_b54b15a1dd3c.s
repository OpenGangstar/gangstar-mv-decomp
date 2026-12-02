/* _ZN15FactionsManager4initEv
 * FactionsManager::init()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50373
 * Address: 0x00321e69  Size: 0x120
 * Instruction mode: Thumb
 * Gameplay area: meta
 * Component: unassigned
 * Attribution evidence: symbol scope:FactionsManager
 * Source file candidate: FactionsManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50373
 * Status: analysis listing
 */

00321e68 <_ZN15FactionsManager4initEv>:
  321e68:	b5f0      	push	{r4, r5, r6, r7, lr}
  321e6a:	465f      	mov	r7, fp
  321e6c:	4656      	mov	r6, sl
  321e6e:	464d      	mov	r5, r9
  321e70:	4644      	mov	r4, r8
  321e72:	b4f0      	push	{r4, r5, r6, r7}
  321e74:	493b      	ldr	r1, [pc, #236]	(321f64 <_ZN15FactionsManager4initEv+0xfc>)
  321e76:	4a3c      	ldr	r2, [pc, #240]	(321f68 <_ZN15FactionsManager4initEv+0x100>)
  321e78:	4c3c      	ldr	r4, [pc, #240]	(321f6c <_ZN15FactionsManager4initEv+0x104>)
  321e7a:	4479      	add	r1, pc
  321e7c:	588b      	ldr	r3, [r1, r2]
  321e7e:	44a5      	add	sp, r4
  321e80:	9101      	str	r1, [sp, #4]
  321e82:	493b      	ldr	r1, [pc, #236]	(321f70 <_ZN15FactionsManager4initEv+0x108>)
  321e84:	681b      	ldr	r3, [r3, #0]
  321e86:	9203      	str	r2, [sp, #12]
  321e88:	4469      	add	r1, sp
  321e8a:	600b      	str	r3, [r1, #0]
  321e8c:	9b01      	ldr	r3, [sp, #4]
  321e8e:	4939      	ldr	r1, [pc, #228]	(321f74 <_ZN15FactionsManager4initEv+0x10c>)
  321e90:	466a      	mov	r2, sp
  321e92:	3224      	adds	r2, #36
  321e94:	1859      	adds	r1, r3, r1
  321e96:	9202      	str	r2, [sp, #8]
  321e98:	1c10      	adds	r0, r2, #0
  321e9a:	2201      	movs	r2, #1
  321e9c:	f048 f82a 	bl	369ef4 <_ZN9ResStreamC1EPKci>
  321ea0:	a905      	add	r1, sp, #20
  321ea2:	2200      	movs	r2, #0
  321ea4:	4688      	mov	r8, r1
  321ea6:	1c08      	adds	r0, r1, #0
  321ea8:	9902      	ldr	r1, [sp, #8]
  321eaa:	f047 fd4f 	bl	36994c <_ZN10DataStreamC1ER6StreamNS_6endianE>
  321eae:	4640      	mov	r0, r8
  321eb0:	f047 fbd8 	bl	369664 <_ZN10DataStream7ReadIntEv>
  321eb4:	4b30      	ldr	r3, [pc, #192]	(321f78 <_ZN15FactionsManager4initEv+0x110>)
  321eb6:	9a01      	ldr	r2, [sp, #4]
  321eb8:	2700      	movs	r7, #0
  321eba:	58d3      	ldr	r3, [r2, r3]
  321ebc:	4699      	mov	r9, r3
  321ebe:	469b      	mov	fp, r3
  321ec0:	2364      	movs	r3, #100
  321ec2:	469a      	mov	sl, r3
  321ec4:	222c      	movs	r2, #44
  321ec6:	1c16      	adds	r6, r2, #0
  321ec8:	437e      	muls	r6, r7
  321eca:	00bd      	lsls	r5, r7, #2
  321ecc:	445e      	add	r6, fp
  321ece:	445d      	add	r5, fp
  321ed0:	2400      	movs	r4, #0
  321ed2:	e009      	b.n	321ee8 <_ZN15FactionsManager4initEv+0x80>
  321ed4:	1c03      	adds	r3, r0, #0
  321ed6:	4650      	mov	r0, sl
  321ed8:	4358      	muls	r0, r3
  321eda:	3401      	adds	r4, #1
  321edc:	6030      	str	r0, [r6, #0]
  321ede:	6028      	str	r0, [r5, #0]
  321ee0:	3604      	adds	r6, #4
  321ee2:	352c      	adds	r5, #44
  321ee4:	2c0b      	cmp	r4, #11
  321ee6:	d00c      	beq.n	321f02 <_ZN15FactionsManager4initEv+0x9a>
  321ee8:	4640      	mov	r0, r8
  321eea:	f047 fbbb 	bl	369664 <_ZN10DataStream7ReadIntEv>
  321eee:	42a7      	cmp	r7, r4
  321ef0:	d1f0      	bne.n	321ed4 <_ZN15FactionsManager4initEv+0x6c>
  321ef2:	4651      	mov	r1, sl
  321ef4:	464a      	mov	r2, r9
  321ef6:	3401      	adds	r4, #1
  321ef8:	6011      	str	r1, [r2, #0]
  321efa:	3604      	adds	r6, #4
  321efc:	352c      	adds	r5, #44
  321efe:	2c0b      	cmp	r4, #11
  321f00:	d1f2      	bne.n	321ee8 <_ZN15FactionsManager4initEv+0x80>
  321f02:	2130      	movs	r1, #48
  321f04:	3701      	adds	r7, #1
  321f06:	4489      	add	r9, r1
  321f08:	2f0b      	cmp	r7, #11
  321f0a:	d1db      	bne.n	321ec4 <_ZN15FactionsManager4initEv+0x5c>
  321f0c:	4640      	mov	r0, r8
  321f0e:	f048 f8a7 	bl	36a060 <_ZN6Stream5CloseEv>
  321f12:	9802      	ldr	r0, [sp, #8]
  321f14:	f047 f8d8 	bl	3690c8 <_ZN12BufferStream5CloseEv>
  321f18:	9901      	ldr	r1, [sp, #4]
  321f1a:	4b18      	ldr	r3, [pc, #96]	(321f7c <_ZN15FactionsManager4initEv+0x114>)
  321f1c:	2201      	movs	r2, #1
  321f1e:	58cb      	ldr	r3, [r1, r3]
  321f20:	1c19      	adds	r1, r3, #0
  321f22:	310b      	adds	r1, #11
  321f24:	701a      	strb	r2, [r3, #0]
  321f26:	3301      	adds	r3, #1
  321f28:	428b      	cmp	r3, r1
  321f2a:	d1fb      	bne.n	321f24 <_ZN15FactionsManager4initEv+0xbc>
  321f2c:	9a01      	ldr	r2, [sp, #4]
  321f2e:	4b14      	ldr	r3, [pc, #80]	(321f80 <_ZN15FactionsManager4initEv+0x118>)
  321f30:	9802      	ldr	r0, [sp, #8]
  321f32:	58d3      	ldr	r3, [r2, r3]
  321f34:	3308      	adds	r3, #8
  321f36:	9305      	str	r3, [sp, #20]
  321f38:	f048 f842 	bl	369fc0 <_ZN9ResStreamD1Ev>
  321f3c:	9901      	ldr	r1, [sp, #4]
  321f3e:	9a03      	ldr	r2, [sp, #12]
  321f40:	588b      	ldr	r3, [r1, r2]
  321f42:	490b      	ldr	r1, [pc, #44]	(321f70 <_ZN15FactionsManager4initEv+0x108>)
  321f44:	4469      	add	r1, sp
  321f46:	680a      	ldr	r2, [r1, #0]
  321f48:	681b      	ldr	r3, [r3, #0]
  321f4a:	429a      	cmp	r2, r3
  321f4c:	d107      	bne.n	321f5e <_ZN15FactionsManager4initEv+0xf6>
  321f4e:	4b0d      	ldr	r3, [pc, #52]	(321f84 <_ZN15FactionsManager4initEv+0x11c>)
  321f50:	449d      	add	sp, r3
  321f52:	bc3c      	pop	{r2, r3, r4, r5}
  321f54:	4690      	mov	r8, r2
  321f56:	4699      	mov	r9, r3
  321f58:	46a2      	mov	sl, r4
  321f5a:	46ab      	mov	fp, r5
  321f5c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  321f5e:	f75c ec78 	blx	27e850 <_stack+0x1fe850>
  321f62:	46c0      	nop			(mov r8, r8)
  321f64:	00351d0a 	.word	0x00351d0a
  321f68:	00002ec8 	.word	0x00002ec8
  321f6c:	fffffbb4 	.word	0xfffffbb4
  321f70:	00000444 	.word	0x00000444
  321f74:	fff49e14 	.word	0xfff49e14
  321f78:	00000f38 	.word	0x00000f38
  321f7c:	000027a0 	.word	0x000027a0
  321f80:	00002348 	.word	0x00002348
  321f84:	0000044c 	.word	0x0000044c
