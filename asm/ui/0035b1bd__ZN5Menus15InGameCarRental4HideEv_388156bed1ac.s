/* _ZN5Menus15InGameCarRental4HideEv
 * Menus::InGameCarRental::Hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54683
 * Address: 0x0035b1bd  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54683
 * Status: analysis listing
 */

0035b1bc <_ZN5Menus15InGameCarRental4HideEv>:
  35b1bc:	b510      	push	{r4, lr}
  35b1be:	f7ff ffb3 	bl	35b128 <_ZN9MenuState4HideEv>
  35b1c2:	f729 ff09 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35b1c6:	f733 f855 	bl	28e274 <_ZN12StateMachine8popStateEv>
  35b1ca:	bd10      	pop	{r4, pc}
