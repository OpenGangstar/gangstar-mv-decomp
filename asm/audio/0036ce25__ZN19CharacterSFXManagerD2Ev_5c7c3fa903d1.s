/* _ZN19CharacterSFXManagerD2Ev
 * CharacterSFXManager::~CharacterSFXManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56957
 * Address: 0x0036ce25  Size: 0x31a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:CharacterSFXManager
 * Source file candidate: CharacterSFXManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56957
 * Status: analysis listing
 */

0036ce24 <_ZN19CharacterSFXManagerD2Ev>:
  36ce24:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  36ce26:	465f      	mov	r7, fp
  36ce28:	4656      	mov	r6, sl
  36ce2a:	464d      	mov	r5, r9
  36ce2c:	4644      	mov	r4, r8
  36ce2e:	b4f0      	push	{r4, r5, r6, r7}
  36ce30:	6803      	ldr	r3, [r0, #0]
  36ce32:	1c04      	adds	r4, r0, #0
  36ce34:	2b00      	cmp	r3, #0
  36ce36:	dc00      	bgt.n	36ce3a <_ZN19CharacterSFXManagerD2Ev+0x16>
  36ce38:	e0c8      	b.n	36cfcc <_ZN19CharacterSFXManagerD2Ev+0x1a8>
  36ce3a:	2300      	movs	r3, #0
  36ce3c:	4698      	mov	r8, r3
  36ce3e:	2398      	movs	r3, #152
  36ce40:	469a      	mov	sl, r3
  36ce42:	23a8      	movs	r3, #168
  36ce44:	4699      	mov	r9, r3
  36ce46:	2388      	movs	r3, #136
  36ce48:	2600      	movs	r6, #0
  36ce4a:	469b      	mov	fp, r3
  36ce4c:	4643      	mov	r3, r8
  36ce4e:	009d      	lsls	r5, r3, #2
  36ce50:	68a3      	ldr	r3, [r4, #8]
  36ce52:	595f      	ldr	r7, [r3, r5]
  36ce54:	4653      	mov	r3, sl
  36ce56:	58f8      	ldr	r0, [r7, r3]
  36ce58:	2800      	cmp	r0, #0
  36ce5a:	d001      	beq.n	36ce60 <_ZN19CharacterSFXManagerD2Ev+0x3c>
  36ce5c:	f714 fadc 	bl	281418 <_ZdaPv>
  36ce60:	4653      	mov	r3, sl
  36ce62:	50fe      	str	r6, [r7, r3]
  36ce64:	68a3      	ldr	r3, [r4, #8]
  36ce66:	595f      	ldr	r7, [r3, r5]
  36ce68:	464b      	mov	r3, r9
  36ce6a:	58f8      	ldr	r0, [r7, r3]
  36ce6c:	2800      	cmp	r0, #0
  36ce6e:	d001      	beq.n	36ce74 <_ZN19CharacterSFXManagerD2Ev+0x50>
  36ce70:	f714 fad2 	bl	281418 <_ZdaPv>
  36ce74:	464b      	mov	r3, r9
  36ce76:	50fe      	str	r6, [r7, r3]
  36ce78:	68a3      	ldr	r3, [r4, #8]
  36ce7a:	595f      	ldr	r7, [r3, r5]
  36ce7c:	465b      	mov	r3, fp
  36ce7e:	58f8      	ldr	r0, [r7, r3]
  36ce80:	2800      	cmp	r0, #0
  36ce82:	d001      	beq.n	36ce88 <_ZN19CharacterSFXManagerD2Ev+0x64>
  36ce84:	f714 fac8 	bl	281418 <_ZdaPv>
  36ce88:	465b      	mov	r3, fp
  36ce8a:	50fe      	str	r6, [r7, r3]
  36ce8c:	68a3      	ldr	r3, [r4, #8]
  36ce8e:	595f      	ldr	r7, [r3, r5]
  36ce90:	2390      	movs	r3, #144
  36ce92:	58f8      	ldr	r0, [r7, r3]
  36ce94:	2800      	cmp	r0, #0
  36ce96:	d001      	beq.n	36ce9c <_ZN19CharacterSFXManagerD2Ev+0x78>
  36ce98:	f714 fabe 	bl	281418 <_ZdaPv>
  36ce9c:	2390      	movs	r3, #144
  36ce9e:	50fe      	str	r6, [r7, r3]
  36cea0:	68a3      	ldr	r3, [r4, #8]
  36cea2:	595f      	ldr	r7, [r3, r5]
  36cea4:	23a0      	movs	r3, #160
  36cea6:	58f8      	ldr	r0, [r7, r3]
  36cea8:	2800      	cmp	r0, #0
  36ceaa:	d001      	beq.n	36ceb0 <_ZN19CharacterSFXManagerD2Ev+0x8c>
  36ceac:	f714 fab4 	bl	281418 <_ZdaPv>
  36ceb0:	23a0      	movs	r3, #160
  36ceb2:	50fe      	str	r6, [r7, r3]
  36ceb4:	68a3      	ldr	r3, [r4, #8]
  36ceb6:	595f      	ldr	r7, [r3, r5]
  36ceb8:	6878      	ldr	r0, [r7, #4]
  36ceba:	2800      	cmp	r0, #0
  36cebc:	d001      	beq.n	36cec2 <_ZN19CharacterSFXManagerD2Ev+0x9e>
  36cebe:	f714 faab 	bl	281418 <_ZdaPv>
  36cec2:	607e      	str	r6, [r7, #4]
  36cec4:	68a3      	ldr	r3, [r4, #8]
  36cec6:	595f      	ldr	r7, [r3, r5]
  36cec8:	6978      	ldr	r0, [r7, #20]
  36ceca:	2800      	cmp	r0, #0
  36cecc:	d001      	beq.n	36ced2 <_ZN19CharacterSFXManagerD2Ev+0xae>
  36cece:	f714 faa3 	bl	281418 <_ZdaPv>
  36ced2:	617e      	str	r6, [r7, #20]
  36ced4:	68a3      	ldr	r3, [r4, #8]
  36ced6:	595f      	ldr	r7, [r3, r5]
  36ced8:	68f8      	ldr	r0, [r7, #12]
  36ceda:	2800      	cmp	r0, #0
  36cedc:	d001      	beq.n	36cee2 <_ZN19CharacterSFXManagerD2Ev+0xbe>
  36cede:	f714 fa9b 	bl	281418 <_ZdaPv>
  36cee2:	60fe      	str	r6, [r7, #12]
  36cee4:	68a3      	ldr	r3, [r4, #8]
  36cee6:	595f      	ldr	r7, [r3, r5]
  36cee8:	6c78      	ldr	r0, [r7, #68]
  36ceea:	2800      	cmp	r0, #0
  36ceec:	d001      	beq.n	36cef2 <_ZN19CharacterSFXManagerD2Ev+0xce>
  36ceee:	f714 fa93 	bl	281418 <_ZdaPv>
  36cef2:	647e      	str	r6, [r7, #68]
  36cef4:	68a3      	ldr	r3, [r4, #8]
  36cef6:	595f      	ldr	r7, [r3, r5]
  36cef8:	6cf8      	ldr	r0, [r7, #76]
  36cefa:	2800      	cmp	r0, #0
  36cefc:	d001      	beq.n	36cf02 <_ZN19CharacterSFXManagerD2Ev+0xde>
  36cefe:	f714 fa8b 	bl	281418 <_ZdaPv>
  36cf02:	64fe      	str	r6, [r7, #76]
  36cf04:	68a3      	ldr	r3, [r4, #8]
  36cf06:	595f      	ldr	r7, [r3, r5]
  36cf08:	69f8      	ldr	r0, [r7, #28]
  36cf0a:	2800      	cmp	r0, #0
  36cf0c:	d001      	beq.n	36cf12 <_ZN19CharacterSFXManagerD2Ev+0xee>
  36cf0e:	f714 fa83 	bl	281418 <_ZdaPv>
  36cf12:	61fe      	str	r6, [r7, #28]
  36cf14:	68a3      	ldr	r3, [r4, #8]
  36cf16:	595f      	ldr	r7, [r3, r5]
  36cf18:	6b78      	ldr	r0, [r7, #52]
  36cf1a:	2800      	cmp	r0, #0
  36cf1c:	d001      	beq.n	36cf22 <_ZN19CharacterSFXManagerD2Ev+0xfe>
  36cf1e:	f714 fa7b 	bl	281418 <_ZdaPv>
  36cf22:	637e      	str	r6, [r7, #52]
  36cf24:	68a3      	ldr	r3, [r4, #8]
  36cf26:	595f      	ldr	r7, [r3, r5]
  36cf28:	2380      	movs	r3, #128
  36cf2a:	58f8      	ldr	r0, [r7, r3]
  36cf2c:	2800      	cmp	r0, #0
  36cf2e:	d001      	beq.n	36cf34 <_ZN19CharacterSFXManagerD2Ev+0x110>
  36cf30:	f714 fa72 	bl	281418 <_ZdaPv>
  36cf34:	2380      	movs	r3, #128
  36cf36:	50fe      	str	r6, [r7, r3]
  36cf38:	68a3      	ldr	r3, [r4, #8]
  36cf3a:	595f      	ldr	r7, [r3, r5]
  36cf3c:	6df8      	ldr	r0, [r7, #92]
  36cf3e:	2800      	cmp	r0, #0
  36cf40:	d001      	beq.n	36cf46 <_ZN19CharacterSFXManagerD2Ev+0x122>
  36cf42:	f714 fa69 	bl	281418 <_ZdaPv>
  36cf46:	65fe      	str	r6, [r7, #92]
  36cf48:	68a3      	ldr	r3, [r4, #8]
  36cf4a:	595f      	ldr	r7, [r3, r5]
  36cf4c:	6ef8      	ldr	r0, [r7, #108]
  36cf4e:	2800      	cmp	r0, #0
  36cf50:	d001      	beq.n	36cf56 <_ZN19CharacterSFXManagerD2Ev+0x132>
  36cf52:	f714 fa61 	bl	281418 <_ZdaPv>
  36cf56:	66fe      	str	r6, [r7, #108]
  36cf58:	68a3      	ldr	r3, [r4, #8]
  36cf5a:	595f      	ldr	r7, [r3, r5]
  36cf5c:	6fb8      	ldr	r0, [r7, #120]
  36cf5e:	2800      	cmp	r0, #0
  36cf60:	d001      	beq.n	36cf66 <_ZN19CharacterSFXManagerD2Ev+0x142>
  36cf62:	f714 fa59 	bl	281418 <_ZdaPv>
  36cf66:	67be      	str	r6, [r7, #120]
  36cf68:	68a3      	ldr	r3, [r4, #8]
  36cf6a:	595f      	ldr	r7, [r3, r5]
  36cf6c:	6d78      	ldr	r0, [r7, #84]
  36cf6e:	2800      	cmp	r0, #0
  36cf70:	d001      	beq.n	36cf76 <_ZN19CharacterSFXManagerD2Ev+0x152>
  36cf72:	f714 fa51 	bl	281418 <_ZdaPv>
  36cf76:	657e      	str	r6, [r7, #84]
  36cf78:	68a3      	ldr	r3, [r4, #8]
  36cf7a:	595f      	ldr	r7, [r3, r5]
  36cf7c:	6bf8      	ldr	r0, [r7, #60]
  36cf7e:	2800      	cmp	r0, #0
  36cf80:	d001      	beq.n	36cf86 <_ZN19CharacterSFXManagerD2Ev+0x162>
  36cf82:	f714 fa49 	bl	281418 <_ZdaPv>
  36cf86:	63fe      	str	r6, [r7, #60]
  36cf88:	68a3      	ldr	r3, [r4, #8]
  36cf8a:	595f      	ldr	r7, [r3, r5]
  36cf8c:	6af8      	ldr	r0, [r7, #44]
  36cf8e:	2800      	cmp	r0, #0
  36cf90:	d001      	beq.n	36cf96 <_ZN19CharacterSFXManagerD2Ev+0x172>
  36cf92:	f714 fa41 	bl	281418 <_ZdaPv>
  36cf96:	62fe      	str	r6, [r7, #44]
  36cf98:	68a3      	ldr	r3, [r4, #8]
  36cf9a:	595f      	ldr	r7, [r3, r5]
  36cf9c:	6a78      	ldr	r0, [r7, #36]
  36cf9e:	2800      	cmp	r0, #0
  36cfa0:	d001      	beq.n	36cfa6 <_ZN19CharacterSFXManagerD2Ev+0x182>
  36cfa2:	f714 fa39 	bl	281418 <_ZdaPv>
  36cfa6:	627e      	str	r6, [r7, #36]
  36cfa8:	68a3      	ldr	r3, [r4, #8]
  36cfaa:	595f      	ldr	r7, [r3, r5]
  36cfac:	6e78      	ldr	r0, [r7, #100]
  36cfae:	2800      	cmp	r0, #0
  36cfb0:	d001      	beq.n	36cfb6 <_ZN19CharacterSFXManagerD2Ev+0x192>
  36cfb2:	f714 fa31 	bl	281418 <_ZdaPv>
  36cfb6:	667e      	str	r6, [r7, #100]
  36cfb8:	68a3      	ldr	r3, [r4, #8]
  36cfba:	5958      	ldr	r0, [r3, r5]
  36cfbc:	f714 fa32 	bl	281424 <_ZdlPv>
  36cfc0:	2301      	movs	r3, #1
  36cfc2:	4498      	add	r8, r3
  36cfc4:	6823      	ldr	r3, [r4, #0]
  36cfc6:	4543      	cmp	r3, r8
  36cfc8:	dd00      	ble.n	36cfcc <_ZN19CharacterSFXManagerD2Ev+0x1a8>
  36cfca:	e73f      	b.n	36ce4c <_ZN19CharacterSFXManagerD2Ev+0x28>
  36cfcc:	68a0      	ldr	r0, [r4, #8]
  36cfce:	2800      	cmp	r0, #0
  36cfd0:	d001      	beq.n	36cfd6 <_ZN19CharacterSFXManagerD2Ev+0x1b2>
  36cfd2:	f714 fa21 	bl	281418 <_ZdaPv>
  36cfd6:	68e5      	ldr	r5, [r4, #12]
  36cfd8:	2300      	movs	r3, #0
  36cfda:	60a3      	str	r3, [r4, #8]
  36cfdc:	6ce8      	ldr	r0, [r5, #76]
  36cfde:	2800      	cmp	r0, #0
  36cfe0:	d001      	beq.n	36cfe6 <_ZN19CharacterSFXManagerD2Ev+0x1c2>
  36cfe2:	f714 fa19 	bl	281418 <_ZdaPv>
  36cfe6:	2300      	movs	r3, #0
  36cfe8:	64eb      	str	r3, [r5, #76]
  36cfea:	68e5      	ldr	r5, [r4, #12]
  36cfec:	6a68      	ldr	r0, [r5, #36]
  36cfee:	2800      	cmp	r0, #0
  36cff0:	d001      	beq.n	36cff6 <_ZN19CharacterSFXManagerD2Ev+0x1d2>
  36cff2:	f714 fa11 	bl	281418 <_ZdaPv>
  36cff6:	2300      	movs	r3, #0
  36cff8:	626b      	str	r3, [r5, #36]
  36cffa:	68e5      	ldr	r5, [r4, #12]
  36cffc:	6f68      	ldr	r0, [r5, #116]
  36cffe:	2800      	cmp	r0, #0
  36d000:	d001      	beq.n	36d006 <_ZN19CharacterSFXManagerD2Ev+0x1e2>
  36d002:	f714 fa09 	bl	281418 <_ZdaPv>
  36d006:	2300      	movs	r3, #0
  36d008:	676b      	str	r3, [r5, #116]
  36d00a:	68e5      	ldr	r5, [r4, #12]
  36d00c:	6e68      	ldr	r0, [r5, #100]
  36d00e:	2800      	cmp	r0, #0
  36d010:	d001      	beq.n	36d016 <_ZN19CharacterSFXManagerD2Ev+0x1f2>
  36d012:	f714 fa01 	bl	281418 <_ZdaPv>
  36d016:	2300      	movs	r3, #0
  36d018:	666b      	str	r3, [r5, #100]
  36d01a:	68e5      	ldr	r5, [r4, #12]
  36d01c:	69e8      	ldr	r0, [r5, #28]
  36d01e:	2800      	cmp	r0, #0
  36d020:	d001      	beq.n	36d026 <_ZN19CharacterSFXManagerD2Ev+0x202>
  36d022:	f714 f9f9 	bl	281418 <_ZdaPv>
  36d026:	2300      	movs	r3, #0
  36d028:	61eb      	str	r3, [r5, #28]
  36d02a:	68e5      	ldr	r5, [r4, #12]
  36d02c:	6c68      	ldr	r0, [r5, #68]
  36d02e:	2800      	cmp	r0, #0
  36d030:	d001      	beq.n	36d036 <_ZN19CharacterSFXManagerD2Ev+0x212>
  36d032:	f714 f9f1 	bl	281418 <_ZdaPv>
  36d036:	2300      	movs	r3, #0
  36d038:	646b      	str	r3, [r5, #68]
  36d03a:	68e5      	ldr	r5, [r4, #12]
  36d03c:	6be8      	ldr	r0, [r5, #60]
  36d03e:	2800      	cmp	r0, #0
  36d040:	d001      	beq.n	36d046 <_ZN19CharacterSFXManagerD2Ev+0x222>
  36d042:	f714 f9e9 	bl	281418 <_ZdaPv>
  36d046:	2300      	movs	r3, #0
  36d048:	63eb      	str	r3, [r5, #60]
  36d04a:	68e5      	ldr	r5, [r4, #12]
  36d04c:	6b68      	ldr	r0, [r5, #52]
  36d04e:	2800      	cmp	r0, #0
  36d050:	d001      	beq.n	36d056 <_ZN19CharacterSFXManagerD2Ev+0x232>
  36d052:	f714 f9e1 	bl	281418 <_ZdaPv>
  36d056:	2300      	movs	r3, #0
  36d058:	636b      	str	r3, [r5, #52]
  36d05a:	68e5      	ldr	r5, [r4, #12]
  36d05c:	6ae8      	ldr	r0, [r5, #44]
  36d05e:	2800      	cmp	r0, #0
  36d060:	d001      	beq.n	36d066 <_ZN19CharacterSFXManagerD2Ev+0x242>
  36d062:	f714 f9d9 	bl	281418 <_ZdaPv>
  36d066:	2300      	movs	r3, #0
  36d068:	62eb      	str	r3, [r5, #44]
  36d06a:	68e5      	ldr	r5, [r4, #12]
  36d06c:	6d68      	ldr	r0, [r5, #84]
  36d06e:	2800      	cmp	r0, #0
  36d070:	d001      	beq.n	36d076 <_ZN19CharacterSFXManagerD2Ev+0x252>
  36d072:	f714 f9d1 	bl	281418 <_ZdaPv>
  36d076:	2300      	movs	r3, #0
  36d078:	656b      	str	r3, [r5, #84]
  36d07a:	68e5      	ldr	r5, [r4, #12]
  36d07c:	6de8      	ldr	r0, [r5, #92]
  36d07e:	2800      	cmp	r0, #0
  36d080:	d001      	beq.n	36d086 <_ZN19CharacterSFXManagerD2Ev+0x262>
  36d082:	f714 f9c9 	bl	281418 <_ZdaPv>
  36d086:	2300      	movs	r3, #0
  36d088:	65eb      	str	r3, [r5, #92]
  36d08a:	68e5      	ldr	r5, [r4, #12]
  36d08c:	68e8      	ldr	r0, [r5, #12]
  36d08e:	2800      	cmp	r0, #0
  36d090:	d001      	beq.n	36d096 <_ZN19CharacterSFXManagerD2Ev+0x272>
  36d092:	f714 f9c1 	bl	281418 <_ZdaPv>
  36d096:	2300      	movs	r3, #0
  36d098:	60eb      	str	r3, [r5, #12]
  36d09a:	68e5      	ldr	r5, [r4, #12]
  36d09c:	6968      	ldr	r0, [r5, #20]
  36d09e:	2800      	cmp	r0, #0
  36d0a0:	d001      	beq.n	36d0a6 <_ZN19CharacterSFXManagerD2Ev+0x282>
  36d0a2:	f714 f9b9 	bl	281418 <_ZdaPv>
  36d0a6:	2300      	movs	r3, #0
  36d0a8:	616b      	str	r3, [r5, #20]
  36d0aa:	68e5      	ldr	r5, [r4, #12]
  36d0ac:	6868      	ldr	r0, [r5, #4]
  36d0ae:	2800      	cmp	r0, #0
  36d0b0:	d001      	beq.n	36d0b6 <_ZN19CharacterSFXManagerD2Ev+0x292>
  36d0b2:	f714 f9b1 	bl	281418 <_ZdaPv>
  36d0b6:	2300      	movs	r3, #0
  36d0b8:	606b      	str	r3, [r5, #4]
  36d0ba:	68e5      	ldr	r5, [r4, #12]
  36d0bc:	6fe8      	ldr	r0, [r5, #124]
  36d0be:	2800      	cmp	r0, #0
  36d0c0:	d001      	beq.n	36d0c6 <_ZN19CharacterSFXManagerD2Ev+0x2a2>
  36d0c2:	f714 f9a9 	bl	281418 <_ZdaPv>
  36d0c6:	2300      	movs	r3, #0
  36d0c8:	67eb      	str	r3, [r5, #124]
  36d0ca:	68e5      	ldr	r5, [r4, #12]
  36d0cc:	2384      	movs	r3, #132
  36d0ce:	58e8      	ldr	r0, [r5, r3]
  36d0d0:	2800      	cmp	r0, #0
  36d0d2:	d001      	beq.n	36d0d8 <_ZN19CharacterSFXManagerD2Ev+0x2b4>
  36d0d4:	f714 f9a0 	bl	281418 <_ZdaPv>
  36d0d8:	2200      	movs	r2, #0
  36d0da:	2384      	movs	r3, #132
  36d0dc:	50ea      	str	r2, [r5, r3]
  36d0de:	68e5      	ldr	r5, [r4, #12]
  36d0e0:	6ee8      	ldr	r0, [r5, #108]
  36d0e2:	2800      	cmp	r0, #0
  36d0e4:	d001      	beq.n	36d0ea <_ZN19CharacterSFXManagerD2Ev+0x2c6>
  36d0e6:	f714 f997 	bl	281418 <_ZdaPv>
  36d0ea:	2300      	movs	r3, #0
  36d0ec:	66eb      	str	r3, [r5, #108]
  36d0ee:	68e0      	ldr	r0, [r4, #12]
  36d0f0:	f714 f998 	bl	281424 <_ZdlPv>
  36d0f4:	6863      	ldr	r3, [r4, #4]
  36d0f6:	2b00      	cmp	r3, #0
  36d0f8:	dd13      	ble.n	36d122 <_ZN19CharacterSFXManagerD2Ev+0x2fe>
  36d0fa:	2500      	movs	r5, #0
  36d0fc:	46a8      	mov	r8, r5
  36d0fe:	6923      	ldr	r3, [r4, #16]
  36d100:	00af      	lsls	r7, r5, #2
  36d102:	59de      	ldr	r6, [r3, r7]
  36d104:	6870      	ldr	r0, [r6, #4]
  36d106:	2800      	cmp	r0, #0
  36d108:	d001      	beq.n	36d10e <_ZN19CharacterSFXManagerD2Ev+0x2ea>
  36d10a:	f714 f985 	bl	281418 <_ZdaPv>
  36d10e:	4643      	mov	r3, r8
  36d110:	6073      	str	r3, [r6, #4]
  36d112:	6923      	ldr	r3, [r4, #16]
  36d114:	3501      	adds	r5, #1
  36d116:	59d8      	ldr	r0, [r3, r7]
  36d118:	f714 f984 	bl	281424 <_ZdlPv>
  36d11c:	6863      	ldr	r3, [r4, #4]
  36d11e:	42ab      	cmp	r3, r5
  36d120:	dced      	bgt.n	36d0fe <_ZN19CharacterSFXManagerD2Ev+0x2da>
  36d122:	6920      	ldr	r0, [r4, #16]
  36d124:	2800      	cmp	r0, #0
  36d126:	d001      	beq.n	36d12c <_ZN19CharacterSFXManagerD2Ev+0x308>
  36d128:	f714 f976 	bl	281418 <_ZdaPv>
  36d12c:	2300      	movs	r3, #0
  36d12e:	1c20      	adds	r0, r4, #0
  36d130:	6123      	str	r3, [r4, #16]
  36d132:	bc3c      	pop	{r2, r3, r4, r5}
  36d134:	4690      	mov	r8, r2
  36d136:	4699      	mov	r9, r3
  36d138:	46a2      	mov	sl, r4
  36d13a:	46ab      	mov	fp, r5
  36d13c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
