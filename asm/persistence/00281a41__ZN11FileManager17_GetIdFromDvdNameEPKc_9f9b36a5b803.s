/* _ZN11FileManager17_GetIdFromDvdNameEPKc
 * FileManager::_GetIdFromDvdName(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71307
 * Address: 0x00281a41  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71307
 * Status: analysis listing
 */

00281a40 <_ZN11FileManager17_GetIdFromDvdNameEPKc>:
  281a40:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  281a42:	6803      	ldr	r3, [r0, #0]
  281a44:	1c0f      	adds	r7, r1, #0
  281a46:	681d      	ldr	r5, [r3, #0]
  281a48:	2d00      	cmp	r5, #0
  281a4a:	dd10      	ble.n	281a6e <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x2e>
  281a4c:	685e      	ldr	r6, [r3, #4]
  281a4e:	2400      	movs	r4, #0
  281a50:	e002      	b.n	281a58 <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x18>
  281a52:	3401      	adds	r4, #1
  281a54:	42ac      	cmp	r4, r5
  281a56:	da0a      	bge.n	281a6e <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x2e>
  281a58:	00e3      	lsls	r3, r4, #3
  281a5a:	5998      	ldr	r0, [r3, r6]
  281a5c:	2800      	cmp	r0, #0
  281a5e:	d0f8      	beq.n	281a52 <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x12>
  281a60:	1c39      	adds	r1, r7, #0
  281a62:	f7fd e8b8 	blx	27ebd4 <_stack+0x1febd4>
  281a66:	2800      	cmp	r0, #0
  281a68:	d1f3      	bne.n	281a52 <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x12>
  281a6a:	1c20      	adds	r0, r4, #0
  281a6c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  281a6e:	2401      	movs	r4, #1
  281a70:	4264      	negs	r4, r4
  281a72:	e7fa      	b.n	281a6a <_ZN11FileManager17_GetIdFromDvdNameEPKc+0x2a>
