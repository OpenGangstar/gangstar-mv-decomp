/* _ZNK13StringManager9getStringEi
 * StringManager::getString(int) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60136
 * Address: 0x00366971  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:StringManager
 * Source file candidate: StringManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60136
 * Status: analysis listing
 */

00366970 <_ZNK13StringManager9getStringEi>:
  366970:	b570      	push	{r4, r5, r6, lr}
  366972:	4e13      	ldr	r6, [pc, #76]	(3669c0 <_ZNK13StringManager9getStringEi+0x50>)
  366974:	040d      	lsls	r5, r1, #16
  366976:	0f2d      	lsrs	r5, r5, #28
  366978:	400e      	ands	r6, r1
  36697a:	1c2a      	adds	r2, r5, #0
  36697c:	6841      	ldr	r1, [r0, #4]
  36697e:	1c04      	adds	r4, r0, #0
  366980:	f7ff fa5e 	bl	365e40 <_ZNK13StringManager17isPackSheetLoadedEjj>
  366984:	2800      	cmp	r0, #0
  366986:	d00d      	beq.n	3669a4 <_ZNK13StringManager9getStringEi+0x34>
  366988:	6863      	ldr	r3, [r4, #4]
  36698a:	2b01      	cmp	r3, #1
  36698c:	d010      	beq.n	3669b0 <_ZNK13StringManager9getStringEi+0x40>
  36698e:	005a      	lsls	r2, r3, #1
  366990:	18d2      	adds	r2, r2, r3
  366992:	0092      	lsls	r2, r2, #2
  366994:	18d3      	adds	r3, r2, r3
  366996:	195d      	adds	r5, r3, r5
  366998:	3502      	adds	r5, #2
  36699a:	00ad      	lsls	r5, r5, #2
  36699c:	592b      	ldr	r3, [r5, r4]
  36699e:	00b6      	lsls	r6, r6, #2
  3669a0:	58f0      	ldr	r0, [r6, r3]
  3669a2:	bd70      	pop	{r4, r5, r6, pc}
  3669a4:	6861      	ldr	r1, [r4, #4]
  3669a6:	1c20      	adds	r0, r4, #0
  3669a8:	1c2a      	adds	r2, r5, #0
  3669aa:	f7ff fdf3 	bl	366594 <_ZN13StringManager13loadPackSheetEjj>
  3669ae:	e7eb      	b.n	366988 <_ZNK13StringManager9getStringEi+0x18>
  3669b0:	350f      	adds	r5, #15
  3669b2:	00ad      	lsls	r5, r5, #2
  3669b4:	592b      	ldr	r3, [r5, r4]
  3669b6:	00b6      	lsls	r6, r6, #2
  3669b8:	58f0      	ldr	r0, [r6, r3]
  3669ba:	f7ff fbef 	bl	36619c <_Z12removeAccentPc>
  3669be:	e7f0      	b.n	3669a2 <_ZNK13StringManager9getStringEi+0x32>
  3669c0:	00000fff 	.word	0x00000fff
