/* _ZN11FileManager7_UnloadEi
 * FileManager::_Unload(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64833
 * Address: 0x00281bf9  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64833
 * Status: analysis listing
 */

00281bf8 <_ZN11FileManager7_UnloadEi>:
  281bf8:	b570      	push	{r4, r5, r6, lr}
  281bfa:	6884      	ldr	r4, [r0, #8]
  281bfc:	0109      	lsls	r1, r1, #4
  281bfe:	1864      	adds	r4, r4, r1
  281c00:	6825      	ldr	r5, [r4, #0]
  281c02:	3d01      	subs	r5, #1
  281c04:	6025      	str	r5, [r4, #0]
  281c06:	2d00      	cmp	r5, #0
  281c08:	d103      	bne.n	281c12 <_ZN11FileManager7_UnloadEi+0x1a>
  281c0a:	6860      	ldr	r0, [r4, #4]
  281c0c:	f0e7 fef0 	bl	3699f0 <_ZN10FileStream6UnloadEPv>
  281c10:	6065      	str	r5, [r4, #4]
  281c12:	bd70      	pop	{r4, r5, r6, pc}
