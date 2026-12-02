/* _ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii
 * FileManager::_GetResIdsFromDvdFolder(char const*, int*, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48385
 * Address: 0x00281a75  Size: 0x88
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48385
 * Status: analysis listing
 */

00281a74 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii>:
  281a74:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  281a76:	465f      	mov	r7, fp
  281a78:	4656      	mov	r6, sl
  281a7a:	464d      	mov	r5, r9
  281a7c:	4644      	mov	r4, r8
  281a7e:	b4f0      	push	{r4, r5, r6, r7}
  281a80:	4681      	mov	r9, r0
  281a82:	1c08      	adds	r0, r1, #0
  281a84:	4693      	mov	fp, r2
  281a86:	4688      	mov	r8, r1
  281a88:	f7fc ed02 	blx	27e490 <_stack+0x1fe490>
  281a8c:	464a      	mov	r2, r9
  281a8e:	6816      	ldr	r6, [r2, #0]
  281a90:	2200      	movs	r2, #0
  281a92:	1c07      	adds	r7, r0, #0
  281a94:	6833      	ldr	r3, [r6, #0]
  281a96:	4692      	mov	sl, r2
  281a98:	2b00      	cmp	r3, #0
  281a9a:	dd1c      	ble.n	281ad6 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x62>
  281a9c:	2400      	movs	r4, #0
  281a9e:	6873      	ldr	r3, [r6, #4]
  281aa0:	00e2      	lsls	r2, r4, #3
  281aa2:	58d5      	ldr	r5, [r2, r3]
  281aa4:	2d00      	cmp	r5, #0
  281aa6:	d012      	beq.n	281ace <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x5a>
  281aa8:	1c28      	adds	r0, r5, #0
  281aaa:	4641      	mov	r1, r8
  281aac:	1c3a      	adds	r2, r7, #0
  281aae:	f7fc ecba 	blx	27e424 <_stack+0x1fe424>
  281ab2:	2800      	cmp	r0, #0
  281ab4:	d10b      	bne.n	281ace <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x5a>
  281ab6:	19e8      	adds	r0, r5, r7
  281ab8:	2300      	movs	r3, #0
  281aba:	56c3      	ldrsb	r3, [r0, r3]
  281abc:	212f      	movs	r1, #47
  281abe:	3b2f      	subs	r3, #47
  281ac0:	425a      	negs	r2, r3
  281ac2:	4153      	adcs	r3, r2
  281ac4:	18c0      	adds	r0, r0, r3
  281ac6:	f7fd eab4 	blx	27f030 <_stack+0x1ff030>
  281aca:	2800      	cmp	r0, #0
  281acc:	d00a      	beq.n	281ae4 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x70>
  281ace:	6833      	ldr	r3, [r6, #0]
  281ad0:	3401      	adds	r4, #1
  281ad2:	42a3      	cmp	r3, r4
  281ad4:	dce3      	bgt.n	281a9e <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x2a>
  281ad6:	4650      	mov	r0, sl
  281ad8:	bc3c      	pop	{r2, r3, r4, r5}
  281ada:	4690      	mov	r8, r2
  281adc:	4699      	mov	r9, r3
  281ade:	46a2      	mov	sl, r4
  281ae0:	46ab      	mov	fp, r5
  281ae2:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  281ae4:	465b      	mov	r3, fp
  281ae6:	2b00      	cmp	r3, #0
  281ae8:	d005      	beq.n	281af6 <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x82>
  281aea:	4652      	mov	r2, sl
  281aec:	0093      	lsls	r3, r2, #2
  281aee:	465a      	mov	r2, fp
  281af0:	509c      	str	r4, [r3, r2]
  281af2:	464b      	mov	r3, r9
  281af4:	681e      	ldr	r6, [r3, #0]
  281af6:	2201      	movs	r2, #1
  281af8:	4492      	add	sl, r2
  281afa:	e7e8      	b.n	281ace <_ZN11FileManager23_GetResIdsFromDvdFolderEPKcPii+0x5a>
