/* _ZN14AnimatedButton7setAnimEi
 * AnimatedButton::setAnim(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63684
 * Address: 0x002b8fad  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63684
 * Status: analysis listing
 */

002b8fac <_ZN14AnimatedButton7setAnimEi>:
  2b8fac:	b510      	push	{r4, lr}
  2b8fae:	6dc0      	ldr	r0, [r0, #92]
  2b8fb0:	f0aa f89c 	bl	3630ec <_ZN10AnimObject7SetAnimEi>
  2b8fb4:	bd10      	pop	{r4, pc}
