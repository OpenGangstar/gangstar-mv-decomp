/* _ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti
 * Menus::ServiceCarRental::Notify(MenuWidget const*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46201
 * Address: 0x00359e75  Size: 0x210
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46201
 * Status: analysis listing
 */

00359e74 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti>:
  359e74:	b5f0      	push	{r4, r5, r6, r7, lr}
  359e76:	465f      	mov	r7, fp
  359e78:	4656      	mov	r6, sl
  359e7a:	464d      	mov	r5, r9
  359e7c:	4644      	mov	r4, r8
  359e7e:	b4f0      	push	{r4, r5, r6, r7}
  359e80:	4c73      	ldr	r4, [pc, #460]	(35a050 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1dc>)
  359e82:	4d74      	ldr	r5, [pc, #464]	(35a054 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1e0>)
  359e84:	b097      	sub	sp, #92
  359e86:	447c      	add	r4, pc
  359e88:	5963      	ldr	r3, [r4, r5]
  359e8a:	4680      	mov	r8, r0
  359e8c:	1c0e      	adds	r6, r1, #0
  359e8e:	681b      	ldr	r3, [r3, #0]
  359e90:	1c17      	adds	r7, r2, #0
  359e92:	9315      	str	r3, [sp, #84]
  359e94:	f7ff ff30 	bl	359cf8 <_ZN5Menus8Services6NotifyEPK10MenuWidgeti>
  359e98:	2301      	movs	r3, #1
  359e9a:	2800      	cmp	r0, #0
  359e9c:	d00d      	beq.n	359eba <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x46>
  359e9e:	1c18      	adds	r0, r3, #0
  359ea0:	5963      	ldr	r3, [r4, r5]
  359ea2:	9a15      	ldr	r2, [sp, #84]
  359ea4:	681b      	ldr	r3, [r3, #0]
  359ea6:	429a      	cmp	r2, r3
  359ea8:	d000      	beq.n	359eac <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x38>
  359eaa:	e0cc      	b.n	35a046 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1d2>
  359eac:	b017      	add	sp, #92
  359eae:	bc3c      	pop	{r2, r3, r4, r5}
  359eb0:	4690      	mov	r8, r2
  359eb2:	4699      	mov	r9, r3
  359eb4:	46a2      	mov	sl, r4
  359eb6:	46ab      	mov	fp, r5
  359eb8:	bdf0      	pop	{r4, r5, r6, r7, pc}
  359eba:	f7fc f80f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  359ebe:	23f6      	movs	r3, #246
  359ec0:	005b      	lsls	r3, r3, #1
  359ec2:	58c3      	ldr	r3, [r0, r3]
  359ec4:	4682      	mov	sl, r0
  359ec6:	2b12      	cmp	r3, #18
  359ec8:	dc0c      	bgt.n	359ee4 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x70>
  359eca:	2b03      	cmp	r3, #3
  359ecc:	dd00      	ble.n	359ed0 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x5c>
  359ece:	e0bc      	b.n	35a04a <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1d6>
  359ed0:	2100      	movs	r1, #0
  359ed2:	4689      	mov	r9, r1
  359ed4:	468b      	mov	fp, r1
  359ed6:	9103      	str	r1, [sp, #12]
  359ed8:	454e      	cmp	r6, r9
  359eda:	d037      	beq.n	359f4c <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0xd8>
  359edc:	455e      	cmp	r6, fp
  359ede:	d013      	beq.n	359f08 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x94>
  359ee0:	2300      	movs	r3, #0
  359ee2:	e7dc      	b.n	359e9e <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x2a>
  359ee4:	22f4      	movs	r2, #244
  359ee6:	0052      	lsls	r2, r2, #1
  359ee8:	5882      	ldr	r2, [r0, r2]
  359eea:	6c92      	ldr	r2, [r2, #72]
  359eec:	4691      	mov	r9, r2
  359eee:	22f4      	movs	r2, #244
  359ef0:	4651      	mov	r1, sl
  359ef2:	0052      	lsls	r2, r2, #1
  359ef4:	588a      	ldr	r2, [r1, r2]
  359ef6:	68d1      	ldr	r1, [r2, #12]
  359ef8:	468b      	mov	fp, r1
  359efa:	2100      	movs	r1, #0
  359efc:	9103      	str	r1, [sp, #12]
  359efe:	2b10      	cmp	r3, #16
  359f00:	ddea      	ble.n	359ed8 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x64>
  359f02:	6c12      	ldr	r2, [r2, #64]
  359f04:	9203      	str	r2, [sp, #12]
  359f06:	e7e7      	b.n	359ed8 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x64>
  359f08:	2f01      	cmp	r7, #1
  359f0a:	d1e9      	bne.n	359ee0 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x6c>
  359f0c:	4b52      	ldr	r3, [pc, #328]	(35a058 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1e4>)
  359f0e:	58e3      	ldr	r3, [r4, r3]
  359f10:	781b      	ldrb	r3, [r3, #0]
  359f12:	2b00      	cmp	r3, #0
  359f14:	d1e4      	bne.n	359ee0 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x6c>
  359f16:	1c30      	adds	r0, r6, #0
  359f18:	f004 f916 	bl	35e148 <_ZNK7Widgets4Shop15GetSelectedItemEv>
  359f1c:	1c06      	adds	r6, r0, #0
  359f1e:	4648      	mov	r0, r9
  359f20:	f004 f90c 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359f24:	0080      	lsls	r0, r0, #2
  359f26:	4643      	mov	r3, r8
  359f28:	1986      	adds	r6, r0, r6
  359f2a:	675e      	str	r6, [r3, #116]
  359f2c:	4e4b      	ldr	r6, [pc, #300]	(35a05c <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1e8>)
  359f2e:	4650      	mov	r0, sl
  359f30:	19a6      	adds	r6, r4, r6
  359f32:	1c31      	adds	r1, r6, #0
  359f34:	f7fb f9f6 	bl	355324 <_ZNK11MenuManager8getStateEPKc>
  359f38:	4949      	ldr	r1, [pc, #292]	(35a060 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1ec>)
  359f3a:	f7fe ffdf 	bl	358efc <_ZN5Menus6Dialog10SetMessageEi>
  359f3e:	4650      	mov	r0, sl
  359f40:	1c31      	adds	r1, r6, #0
  359f42:	2200      	movs	r2, #0
  359f44:	f7fb fa8e 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  359f48:	2301      	movs	r3, #1
  359f4a:	e7a8      	b.n	359e9e <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x2a>
  359f4c:	3f01      	subs	r7, #1
  359f4e:	2f01      	cmp	r7, #1
  359f50:	d8c6      	bhi.n	359ee0 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x6c>
  359f52:	4658      	mov	r0, fp
  359f54:	f004 f8fa 	bl	35e14c <_ZN7Widgets4Shop5ResetEv>
  359f58:	4b42      	ldr	r3, [pc, #264]	(35a064 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1f0>)
  359f5a:	4a43      	ldr	r2, [pc, #268]	(35a068 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1f4>)
  359f5c:	4641      	mov	r1, r8
  359f5e:	58e3      	ldr	r3, [r4, r3]
  359f60:	2600      	movs	r6, #0
  359f62:	9207      	str	r2, [sp, #28]
  359f64:	681b      	ldr	r3, [r3, #0]
  359f66:	9109      	str	r1, [sp, #36]
  359f68:	46aa      	mov	sl, r5
  359f6a:	9306      	str	r3, [sp, #24]
  359f6c:	4b3f      	ldr	r3, [pc, #252]	(35a06c <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1f8>)
  359f6e:	9304      	str	r3, [sp, #16]
  359f70:	4b3f      	ldr	r3, [pc, #252]	(35a070 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1fc>)
  359f72:	18e3      	adds	r3, r4, r3
  359f74:	930a      	str	r3, [sp, #40]
  359f76:	4b3f      	ldr	r3, [pc, #252]	(35a074 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x200>)
  359f78:	18e3      	adds	r3, r4, r3
  359f7a:	930b      	str	r3, [sp, #44]
  359f7c:	4b3e      	ldr	r3, [pc, #248]	(35a078 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x204>)
  359f7e:	18e3      	adds	r3, r4, r3
  359f80:	9308      	str	r3, [sp, #32]
  359f82:	4648      	mov	r0, r9
  359f84:	f004 f8da 	bl	35e13c <_ZNK7Widgets6Arrows14GetCurrentPageEv>
  359f88:	9907      	ldr	r1, [sp, #28]
  359f8a:	0083      	lsls	r3, r0, #2
  359f8c:	199b      	adds	r3, r3, r6
  359f8e:	5862      	ldr	r2, [r4, r1]
  359f90:	6812      	ldr	r2, [r2, #0]
  359f92:	4293      	cmp	r3, r2
  359f94:	da2d      	bge.n	359ff2 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x17e>
  359f96:	9a04      	ldr	r2, [sp, #16]
  359f98:	009b      	lsls	r3, r3, #2
  359f9a:	4698      	mov	r8, r3
  359f9c:	58a5      	ldr	r5, [r4, r2]
  359f9e:	4641      	mov	r1, r8
  359fa0:	682b      	ldr	r3, [r5, #0]
  359fa2:	585f      	ldr	r7, [r3, r1]
  359fa4:	68b8      	ldr	r0, [r7, #8]
  359fa6:	f724 eef4 	blx	27ed90 <_stack+0x1fed90>
  359faa:	9a09      	ldr	r2, [sp, #36]
  359fac:	6f11      	ldr	r1, [r2, #112]
  359fae:	f725 e8ee 	blx	27f18c <_stack+0x1ff18c>
  359fb2:	f724 ecf0 	blx	27e994 <_stack+0x1fe994>
  359fb6:	9906      	ldr	r1, [sp, #24]
  359fb8:	4a30      	ldr	r2, [pc, #192]	(35a07c <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x208>)
  359fba:	9005      	str	r0, [sp, #20]
  359fbc:	588b      	ldr	r3, [r1, r2]
  359fbe:	2b00      	cmp	r3, #0
  359fc0:	d029      	beq.n	35a016 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1a2>
  359fc2:	9b0a      	ldr	r3, [sp, #40]
  359fc4:	683a      	ldr	r2, [r7, #0]
  359fc6:	2706      	movs	r7, #6
  359fc8:	ad0d      	add	r5, sp, #52
  359fca:	9908      	ldr	r1, [sp, #32]
  359fcc:	1c28      	adds	r0, r5, #0
  359fce:	f724 ef88 	blx	27eee0 <_stack+0x1feee0>
  359fd2:	9a04      	ldr	r2, [sp, #16]
  359fd4:	4641      	mov	r1, r8
  359fd6:	4658      	mov	r0, fp
  359fd8:	58a3      	ldr	r3, [r4, r2]
  359fda:	681b      	ldr	r3, [r3, #0]
  359fdc:	585b      	ldr	r3, [r3, r1]
  359fde:	1c31      	adds	r1, r6, #0
  359fe0:	3601      	adds	r6, #1
  359fe2:	685a      	ldr	r2, [r3, #4]
  359fe4:	9b05      	ldr	r3, [sp, #20]
  359fe6:	9500      	str	r5, [sp, #0]
  359fe8:	9701      	str	r7, [sp, #4]
  359fea:	f006 f9dd 	bl	3603a8 <_ZN7Widgets4Shop7SetItemEiiiPKci>
  359fee:	2e04      	cmp	r6, #4
  359ff0:	d1c7      	bne.n	359f82 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x10e>
  359ff2:	465a      	mov	r2, fp
  359ff4:	6813      	ldr	r3, [r2, #0]
  359ff6:	4658      	mov	r0, fp
  359ff8:	4655      	mov	r5, sl
  359ffa:	699b      	ldr	r3, [r3, #24]
  359ffc:	4798      	blx	r3
  359ffe:	9903      	ldr	r1, [sp, #12]
  35a000:	680b      	ldr	r3, [r1, #0]
  35a002:	1c08      	adds	r0, r1, #0
  35a004:	699b      	ldr	r3, [r3, #24]
  35a006:	4798      	blx	r3
  35a008:	464a      	mov	r2, r9
  35a00a:	6813      	ldr	r3, [r2, #0]
  35a00c:	4648      	mov	r0, r9
  35a00e:	699b      	ldr	r3, [r3, #24]
  35a010:	4798      	blx	r3
  35a012:	2301      	movs	r3, #1
  35a014:	e743      	b.n	359e9e <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x2a>
  35a016:	1c08      	adds	r0, r1, #0
  35a018:	f7cd fb2e 	bl	327678 <_ZNK6Player15isRichAsCroesusEv>
  35a01c:	2800      	cmp	r0, #0
  35a01e:	d008      	beq.n	35a032 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1be>
  35a020:	9a04      	ldr	r2, [sp, #16]
  35a022:	4641      	mov	r1, r8
  35a024:	2707      	movs	r7, #7
  35a026:	58a3      	ldr	r3, [r4, r2]
  35a028:	681b      	ldr	r3, [r3, #0]
  35a02a:	585b      	ldr	r3, [r3, r1]
  35a02c:	681a      	ldr	r2, [r3, #0]
  35a02e:	9b0b      	ldr	r3, [sp, #44]
  35a030:	e7ca      	b.n	359fc8 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x154>
  35a032:	4b13      	ldr	r3, [pc, #76]	(35a080 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x20c>)
  35a034:	9906      	ldr	r1, [sp, #24]
  35a036:	9a05      	ldr	r2, [sp, #20]
  35a038:	58cb      	ldr	r3, [r1, r3]
  35a03a:	429a      	cmp	r2, r3
  35a03c:	ddf0      	ble.n	35a020 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x1ac>
  35a03e:	682b      	ldr	r3, [r5, #0]
  35a040:	4641      	mov	r1, r8
  35a042:	585f      	ldr	r7, [r3, r1]
  35a044:	e7bd      	b.n	359fc2 <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x14e>
  35a046:	f724 ec04 	blx	27e850 <_stack+0x1fe850>
  35a04a:	2200      	movs	r2, #0
  35a04c:	4691      	mov	r9, r2
  35a04e:	e74e      	b.n	359eee <_ZN5Menus16ServiceCarRental6NotifyEPK10MenuWidgeti+0x7a>
  35a050:	00319cfe 	.word	0x00319cfe
  35a054:	00002ec8 	.word	0x00002ec8
  35a058:	000020a0 	.word	0x000020a0
  35a05c:	fff453bc 	.word	0xfff453bc
  35a060:	00001029 	.word	0x00001029
  35a064:	00002844 	.word	0x00002844
  35a068:	00002474 	.word	0x00002474
  35a06c:	000032a0 	.word	0x000032a0
  35a070:	fff87614 	.word	0xfff87614
  35a074:	fff4fdbc 	.word	0xfff4fdbc
  35a078:	fff4f930 	.word	0xfff4f930
  35a07c:	00000754 	.word	0x00000754
  35a080:	0000074c 	.word	0x0000074c
