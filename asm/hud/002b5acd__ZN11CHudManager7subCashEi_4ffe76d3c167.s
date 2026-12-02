/* _ZN11CHudManager7subCashEi
 * CHudManager::subCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50254
 * Address: 0x002b5acd  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50254
 * Status: analysis listing
 */

002b5acc <_ZN11CHudManager7subCashEi>:
  2b5acc:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b5ace:	4647      	mov	r7, r8
  2b5ad0:	b480      	push	{r7}
  2b5ad2:	23b4      	movs	r3, #180
  2b5ad4:	58c3      	ldr	r3, [r0, r3]
  2b5ad6:	2600      	movs	r6, #0
  2b5ad8:	27ff      	movs	r7, #255
  2b5ada:	641e      	str	r6, [r3, #64]
  2b5adc:	655f      	str	r7, [r3, #84]
  2b5ade:	25b8      	movs	r5, #184
  2b5ae0:	1c04      	adds	r4, r0, #0
  2b5ae2:	4688      	mov	r8, r1
  2b5ae4:	5940      	ldr	r0, [r0, r5]
  2b5ae6:	2102      	movs	r1, #2
  2b5ae8:	f003 fec4 	bl	2b9874 <_ZN4Cash8setColorEi>
  2b5aec:	5960      	ldr	r0, [r4, r5]
  2b5aee:	4641      	mov	r1, r8
  2b5af0:	f003 feb8 	bl	2b9864 <_ZN4Cash7addCashEi>
  2b5af4:	5960      	ldr	r0, [r4, r5]
  2b5af6:	6803      	ldr	r3, [r0, #0]
  2b5af8:	691b      	ldr	r3, [r3, #16]
  2b5afa:	4798      	blx	r3
  2b5afc:	5963      	ldr	r3, [r4, r5]
  2b5afe:	641e      	str	r6, [r3, #64]
  2b5b00:	655f      	str	r7, [r3, #84]
  2b5b02:	bc04      	pop	{r2}
  2b5b04:	4690      	mov	r8, r2
  2b5b06:	bdf0      	pop	{r4, r5, r6, r7, pc}
