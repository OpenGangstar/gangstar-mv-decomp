/* _ZN4CashD2Ev
 * Cash::~Cash()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57849
 * Address: 0x002b9b7d  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Cash
 * Source file candidate: Cash.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57849
 * Status: analysis listing
 */

002b9b7c <_ZN4CashD2Ev>:
  2b9b7c:	b510      	push	{r4, lr}
  2b9b7e:	4b08      	ldr	r3, [pc, #32]	(2b9ba0 <_ZN4CashD2Ev+0x24>)
  2b9b80:	4a08      	ldr	r2, [pc, #32]	(2b9ba4 <_ZN4CashD2Ev+0x28>)
  2b9b82:	1c04      	adds	r4, r0, #0
  2b9b84:	447b      	add	r3, pc
  2b9b86:	589a      	ldr	r2, [r3, r2]
  2b9b88:	1c13      	adds	r3, r2, #0
  2b9b8a:	3308      	adds	r3, #8
  2b9b8c:	3270      	adds	r2, #112
  2b9b8e:	6003      	str	r3, [r0, #0]
  2b9b90:	334c      	adds	r3, #76
  2b9b92:	6043      	str	r3, [r0, #4]
  2b9b94:	6082      	str	r2, [r0, #8]
  2b9b96:	f000 fe55 	bl	2ba844 <_ZN10HudElementD2Ev>
  2b9b9a:	1c20      	adds	r0, r4, #0
  2b9b9c:	bd10      	pop	{r4, pc}
  2b9b9e:	46c0      	nop			(mov r8, r8)
  2b9ba0:	003ba000 	.word	0x003ba000
  2b9ba4:	00001f3c 	.word	0x00001f3c
