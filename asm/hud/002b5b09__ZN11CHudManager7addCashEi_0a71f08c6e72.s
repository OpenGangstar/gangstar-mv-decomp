/* _ZN11CHudManager7addCashEi
 * CHudManager::addCash(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57881
 * Address: 0x002b5b09  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57881
 * Status: analysis listing
 */

002b5b08 <_ZN11CHudManager7addCashEi>:
  2b5b08:	b5f0      	push	{r4, r5, r6, r7, lr}
  2b5b0a:	4647      	mov	r7, r8
  2b5b0c:	b480      	push	{r7}
  2b5b0e:	23b4      	movs	r3, #180
  2b5b10:	58c3      	ldr	r3, [r0, r3]
  2b5b12:	2600      	movs	r6, #0
  2b5b14:	27ff      	movs	r7, #255
  2b5b16:	641e      	str	r6, [r3, #64]
  2b5b18:	655f      	str	r7, [r3, #84]
  2b5b1a:	25b8      	movs	r5, #184
  2b5b1c:	1c04      	adds	r4, r0, #0
  2b5b1e:	4688      	mov	r8, r1
  2b5b20:	5940      	ldr	r0, [r0, r5]
  2b5b22:	2101      	movs	r1, #1
  2b5b24:	f003 fea6 	bl	2b9874 <_ZN4Cash8setColorEi>
  2b5b28:	5960      	ldr	r0, [r4, r5]
  2b5b2a:	4641      	mov	r1, r8
  2b5b2c:	f003 fe9a 	bl	2b9864 <_ZN4Cash7addCashEi>
  2b5b30:	5960      	ldr	r0, [r4, r5]
  2b5b32:	6803      	ldr	r3, [r0, #0]
  2b5b34:	691b      	ldr	r3, [r3, #16]
  2b5b36:	4798      	blx	r3
  2b5b38:	5963      	ldr	r3, [r4, r5]
  2b5b3a:	641e      	str	r6, [r3, #64]
  2b5b3c:	655f      	str	r7, [r3, #84]
  2b5b3e:	bc04      	pop	{r2}
  2b5b40:	4690      	mov	r8, r2
  2b5b42:	bdf0      	pop	{r4, r5, r6, r7, pc}
