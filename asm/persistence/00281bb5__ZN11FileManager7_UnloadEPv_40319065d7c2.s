/* _ZN11FileManager7_UnloadEPv
 * FileManager::_Unload(void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59799
 * Address: 0x00281bb5  Size: 0x42
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59799
 * Status: analysis listing
 */

00281bb4 <_ZN11FileManager7_UnloadEPv>:
  281bb4:	b570      	push	{r4, r5, r6, lr}
  281bb6:	2900      	cmp	r1, #0
  281bb8:	d011      	beq.n	281bde <_ZN11FileManager7_UnloadEPv+0x2a>
  281bba:	6803      	ldr	r3, [r0, #0]
  281bbc:	681d      	ldr	r5, [r3, #0]
  281bbe:	2d00      	cmp	r5, #0
  281bc0:	dd0d      	ble.n	281bde <_ZN11FileManager7_UnloadEPv+0x2a>
  281bc2:	6884      	ldr	r4, [r0, #8]
  281bc4:	2300      	movs	r3, #0
  281bc6:	6860      	ldr	r0, [r4, #4]
  281bc8:	4288      	cmp	r0, r1
  281bca:	d105      	bne.n	281bd8 <_ZN11FileManager7_UnloadEPv+0x24>
  281bcc:	e00a      	b.n	281be4 <_ZN11FileManager7_UnloadEPv+0x30>
  281bce:	011a      	lsls	r2, r3, #4
  281bd0:	18a2      	adds	r2, r4, r2
  281bd2:	6850      	ldr	r0, [r2, #4]
  281bd4:	4288      	cmp	r0, r1
  281bd6:	d003      	beq.n	281be0 <_ZN11FileManager7_UnloadEPv+0x2c>
  281bd8:	3301      	adds	r3, #1
  281bda:	42ab      	cmp	r3, r5
  281bdc:	dbf7      	blt.n	281bce <_ZN11FileManager7_UnloadEPv+0x1a>
  281bde:	bd70      	pop	{r4, r5, r6, pc}
  281be0:	1c08      	adds	r0, r1, #0
  281be2:	1c14      	adds	r4, r2, #0
  281be4:	6825      	ldr	r5, [r4, #0]
  281be6:	3d01      	subs	r5, #1
  281be8:	6025      	str	r5, [r4, #0]
  281bea:	2d00      	cmp	r5, #0
  281bec:	d1f7      	bne.n	281bde <_ZN11FileManager7_UnloadEPv+0x2a>
  281bee:	f0e7 feff 	bl	3699f0 <_ZN10FileStream6UnloadEPv>
  281bf2:	6065      	str	r5, [r4, #4]
  281bf4:	e7f3      	b.n	281bde <_ZN11FileManager7_UnloadEPv+0x2a>
