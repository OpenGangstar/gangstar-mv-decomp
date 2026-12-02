/* _ZN6MenuFX8PushMenuEPKc
 * MenuFX::PushMenu(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56415
 * Address: 0x003b54f1  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuFX
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56415
 * Status: analysis listing
 */

003b54f0 <_ZN6MenuFX8PushMenuEPKc>:
  3b54f0:	b510      	push	{r4, lr}
  3b54f2:	2201      	movs	r2, #1
  3b54f4:	f7ff fe92 	bl	3b521c <_ZN6MenuFX7SetMenuEPKcb>
  3b54f8:	bd10      	pop	{r4, pc}
