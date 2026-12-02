/* _ZN4CashD1Ev
 * Cash::~Cash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50517
 * Address: 0x002b9b29  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50517
 * Status: analysis listing
 */

002b9b28 <_ZN4CashD1Ev>:
  2b9b28:	b510      	push	{r4, lr}
  2b9b2a:	4b08      	ldr	r3, [pc, #32]	(2b9b4c <_ZN4CashD1Ev+0x24>)
  2b9b2c:	4a08      	ldr	r2, [pc, #32]	(2b9b50 <_ZN4CashD1Ev+0x28>)
  2b9b2e:	1c04      	adds	r4, r0, #0
  2b9b30:	447b      	add	r3, pc
  2b9b32:	589a      	ldr	r2, [r3, r2]
  2b9b34:	1c13      	adds	r3, r2, #0
  2b9b36:	3308      	adds	r3, #8
  2b9b38:	3270      	adds	r2, #112
  2b9b3a:	6003      	str	r3, [r0, #0]
  2b9b3c:	334c      	adds	r3, #76
  2b9b3e:	6043      	str	r3, [r0, #4]
  2b9b40:	6082      	str	r2, [r0, #8]
  2b9b42:	f000 fe7f 	bl	2ba844 <_ZN10HudElementD2Ev>
  2b9b46:	1c20      	adds	r0, r4, #0
  2b9b48:	bd10      	pop	{r4, pc}
  2b9b4a:	46c0      	nop			(mov r8, r8)
  2b9b4c:	003ba054 	.word	0x003ba054
  2b9b50:	00001f3c 	.word	0x00001f3c
