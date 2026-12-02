/* _ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c
 * FileManager::_GetNamesFromPrefix(char const*, char (*) [256])
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47961
 * Address: 0x00281afd  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47961
 * Status: analysis listing
 */

00281afc <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c>:
  281afc:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  281afe:	465f      	mov	r7, fp
  281b00:	4656      	mov	r6, sl
  281b02:	464d      	mov	r5, r9
  281b04:	4644      	mov	r4, r8
  281b06:	b4f0      	push	{r4, r5, r6, r7}
  281b08:	4681      	mov	r9, r0
  281b0a:	1c08      	adds	r0, r1, #0
  281b0c:	4693      	mov	fp, r2
  281b0e:	1c0f      	adds	r7, r1, #0
  281b10:	f7fc ecbe 	blx	27e490 <_stack+0x1fe490>
  281b14:	464a      	mov	r2, r9
  281b16:	6815      	ldr	r5, [r2, #0]
  281b18:	2200      	movs	r2, #0
  281b1a:	4682      	mov	sl, r0
  281b1c:	682b      	ldr	r3, [r5, #0]
  281b1e:	4690      	mov	r8, r2
  281b20:	2b00      	cmp	r3, #0
  281b22:	dd1e      	ble.n	281b62 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x66>
  281b24:	2400      	movs	r4, #0
  281b26:	e003      	b.n	281b30 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x34>
  281b28:	682b      	ldr	r3, [r5, #0]
  281b2a:	3401      	adds	r4, #1
  281b2c:	42a3      	cmp	r3, r4
  281b2e:	dd18      	ble.n	281b62 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x66>
  281b30:	686a      	ldr	r2, [r5, #4]
  281b32:	00e3      	lsls	r3, r4, #3
  281b34:	1c39      	adds	r1, r7, #0
  281b36:	18d3      	adds	r3, r2, r3
  281b38:	685e      	ldr	r6, [r3, #4]
  281b3a:	4652      	mov	r2, sl
  281b3c:	1c30      	adds	r0, r6, #0
  281b3e:	f7fc ec72 	blx	27e424 <_stack+0x1fe424>
  281b42:	2800      	cmp	r0, #0
  281b44:	d1f0      	bne.n	281b28 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x2c>
  281b46:	4643      	mov	r3, r8
  281b48:	0218      	lsls	r0, r3, #8
  281b4a:	4458      	add	r0, fp
  281b4c:	1c31      	adds	r1, r6, #0
  281b4e:	f7fc ef58 	blx	27ea00 <_stack+0x1fea00>
  281b52:	464b      	mov	r3, r9
  281b54:	681d      	ldr	r5, [r3, #0]
  281b56:	2201      	movs	r2, #1
  281b58:	3401      	adds	r4, #1
  281b5a:	682b      	ldr	r3, [r5, #0]
  281b5c:	4490      	add	r8, r2
  281b5e:	42a3      	cmp	r3, r4
  281b60:	dce6      	bgt.n	281b30 <_ZN11FileManager19_GetNamesFromPrefixEPKcPA256_c+0x34>
  281b62:	4640      	mov	r0, r8
  281b64:	bc3c      	pop	{r2, r3, r4, r5}
  281b66:	4690      	mov	r8, r2
  281b68:	4699      	mov	r9, r3
  281b6a:	46a2      	mov	sl, r4
  281b6c:	46ab      	mov	fp, r5
  281b6e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
