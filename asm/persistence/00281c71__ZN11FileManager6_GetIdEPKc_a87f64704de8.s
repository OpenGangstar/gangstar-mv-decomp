/* _ZN11FileManager6_GetIdEPKc
 * FileManager::_GetId(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53523
 * Address: 0x00281c71  Size: 0x4a
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53523
 * Status: analysis listing
 */

00281c70 <_ZN11FileManager6_GetIdEPKc>:
  281c70:	b5f0      	push	{r4, r5, r6, r7, lr}
  281c72:	4647      	mov	r7, r8
  281c74:	b480      	push	{r7}
  281c76:	6803      	ldr	r3, [r0, #0]
  281c78:	1c0e      	adds	r6, r1, #0
  281c7a:	681f      	ldr	r7, [r3, #0]
  281c7c:	2f00      	cmp	r7, #0
  281c7e:	dd19      	ble.n	281cb4 <_ZN11FileManager6_GetIdEPKc+0x44>
  281c80:	685b      	ldr	r3, [r3, #4]
  281c82:	2400      	movs	r4, #0
  281c84:	4698      	mov	r8, r3
  281c86:	e008      	b.n	281c9a <_ZN11FileManager6_GetIdEPKc+0x2a>
  281c88:	1c28      	adds	r0, r5, #0
  281c8a:	1c31      	adds	r1, r6, #0
  281c8c:	f7fc efa2 	blx	27ebd4 <_stack+0x1febd4>
  281c90:	2800      	cmp	r0, #0
  281c92:	d00b      	beq.n	281cac <_ZN11FileManager6_GetIdEPKc+0x3c>
  281c94:	3401      	adds	r4, #1
  281c96:	42a7      	cmp	r7, r4
  281c98:	dd0c      	ble.n	281cb4 <_ZN11FileManager6_GetIdEPKc+0x44>
  281c9a:	00e3      	lsls	r3, r4, #3
  281c9c:	4443      	add	r3, r8
  281c9e:	685d      	ldr	r5, [r3, #4]
  281ca0:	1c31      	adds	r1, r6, #0
  281ca2:	1c28      	adds	r0, r5, #0
  281ca4:	f7fc edda 	blx	27e85c <_stack+0x1fe85c>
  281ca8:	2800      	cmp	r0, #0
  281caa:	d1ed      	bne.n	281c88 <_ZN11FileManager6_GetIdEPKc+0x18>
  281cac:	1c20      	adds	r0, r4, #0
  281cae:	bc04      	pop	{r2}
  281cb0:	4690      	mov	r8, r2
  281cb2:	bdf0      	pop	{r4, r5, r6, r7, pc}
  281cb4:	2401      	movs	r4, #1
  281cb6:	4264      	negs	r4, r4
  281cb8:	e7f8      	b.n	281cac <_ZN11FileManager6_GetIdEPKc+0x3c>
