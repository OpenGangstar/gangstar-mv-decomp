/* _ZNK11MenuManager8getStateEPKc
 * MenuManager::getState(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71444
 * Address: 0x00355325  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71444
 * Status: analysis listing
 */

00355324 <_ZNK11MenuManager8getStateEPKc>:
  355324:	b510      	push	{r4, lr}
  355326:	23b4      	movs	r3, #180
  355328:	58c0      	ldr	r0, [r0, r3]
  35532a:	f05b fd49 	bl	3b0dc0 <_ZN6MenuFX8GetStateEPKc>
  35532e:	bd10      	pop	{r4, pc}
