/* _ZN5Menus16InGameWeaponShop4HideEv
 * Menus::InGameWeaponShop::Hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62201
 * Address: 0x0035b1cd  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62201
 * Status: analysis listing
 */

0035b1cc <_ZN5Menus16InGameWeaponShop4HideEv>:
  35b1cc:	b510      	push	{r4, lr}
  35b1ce:	f7ff ffab 	bl	35b128 <_ZN9MenuState4HideEv>
  35b1d2:	f729 ff01 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  35b1d6:	f733 f84d 	bl	28e274 <_ZN12StateMachine8popStateEv>
  35b1da:	bd10      	pop	{r4, pc}
