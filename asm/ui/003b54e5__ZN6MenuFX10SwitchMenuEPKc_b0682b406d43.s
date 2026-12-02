/* _ZN6MenuFX10SwitchMenuEPKc
 * MenuFX::SwitchMenu(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48742
 * Address: 0x003b54e5  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48742
 * Status: analysis listing
 */

003b54e4 <_ZN6MenuFX10SwitchMenuEPKc>:
  3b54e4:	b510      	push	{r4, lr}
  3b54e6:	2200      	movs	r2, #0
  3b54e8:	f7ff fe98 	bl	3b521c <_ZN6MenuFX7SetMenuEPKcb>
  3b54ec:	bd10      	pop	{r4, pc}
