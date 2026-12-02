/* _ZN9MenuState6UpdateEi
 * MenuState::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70054
 * Address: 0x0035b849  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70054
 * Status: analysis listing
 */

0035b848 <_ZN9MenuState6UpdateEi>:
  35b848:	b510      	push	{r4, lr}
  35b84a:	6803      	ldr	r3, [r0, #0]
  35b84c:	69db      	ldr	r3, [r3, #28]
  35b84e:	4798      	blx	r3
  35b850:	bd10      	pop	{r4, pc}
