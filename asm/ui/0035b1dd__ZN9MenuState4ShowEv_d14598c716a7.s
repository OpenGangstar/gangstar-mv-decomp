/* _ZN9MenuState4ShowEv
 * MenuState::Show()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63076
 * Address: 0x0035b1dd  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuState
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63076
 * Status: analysis listing
 */

0035b1dc <_ZN9MenuState4ShowEv>:
  35b1dc:	b510      	push	{r4, lr}
  35b1de:	1c04      	adds	r4, r0, #0
  35b1e0:	f7fa fe7c 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b1e4:	f7f9 fbc8 	bl	354978 <_ZNK11MenuManager8getDepthEv>
  35b1e8:	66e0      	str	r0, [r4, #108]
  35b1ea:	bd10      	pop	{r4, pc}
