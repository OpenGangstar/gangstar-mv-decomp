/* _ZN11FileManager7DestroyEv
 * FileManager::Destroy()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66713
 * Address: 0x0028208d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: persistence
 * Component: unassigned
 * Attribution evidence: symbol scope:FileManager
 * Source file candidate: FileManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66713
 * Status: analysis listing
 */

0028208c <_ZN11FileManager7DestroyEv>:
  28208c:	b570      	push	{r4, r5, r6, lr}
  28208e:	4c08      	ldr	r4, [pc, #32]	(2820b0 <_ZN11FileManager7DestroyEv+0x24>)
  282090:	4e08      	ldr	r6, [pc, #32]	(2820b4 <_ZN11FileManager7DestroyEv+0x28>)
  282092:	447c      	add	r4, pc
  282094:	59a3      	ldr	r3, [r4, r6]
  282096:	681d      	ldr	r5, [r3, #0]
  282098:	2d00      	cmp	r5, #0
  28209a:	d005      	beq.n	2820a8 <_ZN11FileManager7DestroyEv+0x1c>
  28209c:	1c28      	adds	r0, r5, #0
  28209e:	f7ff ffbd 	bl	28201c <_ZN11FileManagerD1Ev>
  2820a2:	1c28      	adds	r0, r5, #0
  2820a4:	f7ff f9be 	bl	281424 <_ZdlPv>
  2820a8:	59a3      	ldr	r3, [r4, r6]
  2820aa:	2200      	movs	r2, #0
  2820ac:	601a      	str	r2, [r3, #0]
  2820ae:	bd70      	pop	{r4, r5, r6, pc}
  2820b0:	003f1af2 	.word	0x003f1af2
  2820b4:	00002900 	.word	0x00002900
