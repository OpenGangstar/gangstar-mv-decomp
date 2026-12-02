/* _ZN11FileManager21_GetFirstIdFromPrefixEPKc
 * FileManager::_GetFirstIdFromPrefix(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51395
 * Address: 0x00281c15  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51395
 * Status: analysis listing
 */

00281c14 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc>:
  281c14:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  281c16:	4657      	mov	r7, sl
  281c18:	4646      	mov	r6, r8
  281c1a:	b4c0      	push	{r6, r7}
  281c1c:	6803      	ldr	r3, [r0, #0]
  281c1e:	1c0e      	adds	r6, r1, #0
  281c20:	681a      	ldr	r2, [r3, #0]
  281c22:	4690      	mov	r8, r2
  281c24:	2a00      	cmp	r2, #0
  281c26:	dd20      	ble.n	281c6a <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x56>
  281c28:	685b      	ldr	r3, [r3, #4]
  281c2a:	1c08      	adds	r0, r1, #0
  281c2c:	2400      	movs	r4, #0
  281c2e:	469a      	mov	sl, r3
  281c30:	f7fc ec2e 	blx	27e490 <_stack+0x1fe490>
  281c34:	1c07      	adds	r7, r0, #0
  281c36:	e009      	b.n	281c4c <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x38>
  281c38:	1c28      	adds	r0, r5, #0
  281c3a:	1c31      	adds	r1, r6, #0
  281c3c:	1c3a      	adds	r2, r7, #0
  281c3e:	f7fc ebf2 	blx	27e424 <_stack+0x1fe424>
  281c42:	2800      	cmp	r0, #0
  281c44:	d00c      	beq.n	281c60 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x4c>
  281c46:	3401      	adds	r4, #1
  281c48:	45a0      	cmp	r8, r4
  281c4a:	dd0e      	ble.n	281c6a <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x56>
  281c4c:	00e3      	lsls	r3, r4, #3
  281c4e:	4453      	add	r3, sl
  281c50:	685d      	ldr	r5, [r3, #4]
  281c52:	1c31      	adds	r1, r6, #0
  281c54:	1c3a      	adds	r2, r7, #0
  281c56:	1c28      	adds	r0, r5, #0
  281c58:	f7fd ea20 	blx	27f09c <_stack+0x1ff09c>
  281c5c:	2800      	cmp	r0, #0
  281c5e:	d1eb      	bne.n	281c38 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x24>
  281c60:	1c20      	adds	r0, r4, #0
  281c62:	bc0c      	pop	{r2, r3}
  281c64:	4690      	mov	r8, r2
  281c66:	469a      	mov	sl, r3
  281c68:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  281c6a:	2401      	movs	r4, #1
  281c6c:	4264      	negs	r4, r4
  281c6e:	e7f7      	b.n	281c60 <_ZN11FileManager21_GetFirstIdFromPrefixEPKc+0x4c>
