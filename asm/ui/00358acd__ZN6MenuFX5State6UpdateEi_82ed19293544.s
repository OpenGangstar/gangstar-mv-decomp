/* _ZN6MenuFX5State6UpdateEi
 * MenuFX::State::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58537
 * Address: 0x00358acd  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58537
 * Status: analysis listing
 */

00358acc <_ZN6MenuFX5State6UpdateEi>:
  358acc:	b510      	push	{r4, lr}
  358ace:	6803      	ldr	r3, [r0, #0]
  358ad0:	69db      	ldr	r3, [r3, #28]
  358ad2:	4798      	blx	r3
  358ad4:	bd10      	pop	{r4, pc}
