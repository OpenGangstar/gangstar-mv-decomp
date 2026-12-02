/* _ZN5Menus5Infos6UpdateEi
 * Menus::Infos::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55763
 * Address: 0x0035b855  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55763
 * Status: analysis listing
 */

0035b854 <_ZN5Menus5Infos6UpdateEi>:
  35b854:	b510      	push	{r4, lr}
  35b856:	f7ff fff7 	bl	35b848 <_ZN9MenuState6UpdateEi>
  35b85a:	f7fa fb3f 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35b85e:	bd10      	pop	{r4, pc}
