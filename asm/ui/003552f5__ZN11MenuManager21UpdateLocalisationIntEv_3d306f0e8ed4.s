/* _ZN11MenuManager21UpdateLocalisationIntEv
 * MenuManager::UpdateLocalisationInt()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60900
 * Address: 0x003552f5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60900
 * Status: analysis listing
 */

003552f4 <_ZN11MenuManager21UpdateLocalisationIntEv>:
  3552f4:	b510      	push	{r4, lr}
  3552f6:	23b4      	movs	r3, #180
  3552f8:	58c0      	ldr	r0, [r0, r3]
  3552fa:	f05b fc29 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  3552fe:	6803      	ldr	r3, [r0, #0]
  355300:	6b9b      	ldr	r3, [r3, #56]
  355302:	4798      	blx	r3
  355304:	bd10      	pop	{r4, pc}
