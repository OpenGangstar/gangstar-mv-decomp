/* _ZN21CStreamTextureManager6UninitEv
 * CStreamTextureManager::Uninit()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62317
 * Address: 0x002e1b89  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:CStreamTextureManager
 * Source file candidate: CStreamTextureManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62317
 * Status: analysis listing
 */

002e1b88 <_ZN21CStreamTextureManager6UninitEv>:
  2e1b88:	b570      	push	{r4, r5, r6, lr}
  2e1b8a:	6803      	ldr	r3, [r0, #0]
  2e1b8c:	6841      	ldr	r1, [r0, #4]
  2e1b8e:	b082      	sub	sp, #8
  2e1b90:	1c06      	adds	r6, r0, #0
  2e1b92:	1aca      	subs	r2, r1, r3
  2e1b94:	1092      	asrs	r2, r2, #2
  2e1b96:	2a00      	cmp	r2, #0
  2e1b98:	d013      	beq.n	2e1bc2 <_ZN21CStreamTextureManager6UninitEv+0x3a>
  2e1b9a:	2200      	movs	r2, #0
  2e1b9c:	2400      	movs	r4, #0
  2e1b9e:	0092      	lsls	r2, r2, #2
  2e1ba0:	589d      	ldr	r5, [r3, r2]
  2e1ba2:	2d00      	cmp	r5, #0
  2e1ba4:	d007      	beq.n	2e1bb6 <_ZN21CStreamTextureManager6UninitEv+0x2e>
  2e1ba6:	1c28      	adds	r0, r5, #0
  2e1ba8:	f7fe f8b2 	bl	2dfd10 <_ZN14CStreamTextureD1Ev>
  2e1bac:	1c28      	adds	r0, r5, #0
  2e1bae:	f79f fc39 	bl	281424 <_ZdlPv>
  2e1bb2:	6833      	ldr	r3, [r6, #0]
  2e1bb4:	6871      	ldr	r1, [r6, #4]
  2e1bb6:	1ac8      	subs	r0, r1, r3
  2e1bb8:	3401      	adds	r4, #1
  2e1bba:	1080      	asrs	r0, r0, #2
  2e1bbc:	1c22      	adds	r2, r4, #0
  2e1bbe:	42a0      	cmp	r0, r4
  2e1bc0:	d8ed      	bhi.n	2e1b9e <_ZN21CStreamTextureManager6UninitEv+0x16>
  2e1bc2:	2200      	movs	r2, #0
  2e1bc4:	9201      	str	r2, [sp, #4]
  2e1bc6:	1aca      	subs	r2, r1, r3
  2e1bc8:	1092      	asrs	r2, r2, #2
  2e1bca:	2a00      	cmp	r2, #0
  2e1bcc:	d004      	beq.n	2e1bd8 <_ZN21CStreamTextureManager6UninitEv+0x50>
  2e1bce:	4299      	cmp	r1, r3
  2e1bd0:	d000      	beq.n	2e1bd4 <_ZN21CStreamTextureManager6UninitEv+0x4c>
  2e1bd2:	6073      	str	r3, [r6, #4]
  2e1bd4:	b002      	add	sp, #8
  2e1bd6:	bd70      	pop	{r4, r5, r6, pc}
  2e1bd8:	1c30      	adds	r0, r6, #0
  2e1bda:	2200      	movs	r2, #0
  2e1bdc:	ab01      	add	r3, sp, #4
  2e1bde:	f7ff ffbb 	bl	2e1b58 <_ZNSt6vectorIP14CStreamTexture13GameAllocatorIS1_EE14_M_fill_insertEPS1_jRKS1_>
  2e1be2:	e7f7      	b.n	2e1bd4 <_ZN21CStreamTextureManager6UninitEv+0x4c>
