/* _ZN8MyMenuFX10ClearFocusEv
 * MyMenuFX::ClearFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49577
 * Address: 0x00356139  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MyMenuFX
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49577
 * Status: analysis listing
 */

00356138 <_ZN8MyMenuFX10ClearFocusEv>:
  356138:	b510      	push	{r4, lr}
  35613a:	2100      	movs	r1, #0
  35613c:	2200      	movs	r2, #0
  35613e:	f05d fced 	bl	3b3b1c <_ZN8RenderFX8SetFocusEPN7gameswf9characterEi>
  356142:	bd10      	pop	{r4, pc}
