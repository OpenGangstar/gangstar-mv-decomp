/* _ZNK11MenuManager14isCurrentStateEPKc
 * MenuManager::isCurrentState(char const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47871
 * Address: 0x00355309  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47871
 * Status: analysis listing
 */

00355308 <_ZNK11MenuManager14isCurrentStateEPKc>:
  355308:	b570      	push	{r4, r5, r6, lr}
  35530a:	24b4      	movs	r4, #180
  35530c:	1c05      	adds	r5, r0, #0
  35530e:	5900      	ldr	r0, [r0, r4]
  355310:	f05b fd56 	bl	3b0dc0 <_ZN6MenuFX8GetStateEPKc>
  355314:	1c06      	adds	r6, r0, #0
  355316:	5928      	ldr	r0, [r5, r4]
  355318:	f05b fc1a 	bl	3b0b50 <_ZN6MenuFX15GetCurrentStateEv>
  35531c:	1a30      	subs	r0, r6, r0
  35531e:	4246      	negs	r6, r0
  355320:	4170      	adcs	r0, r6
  355322:	bd70      	pop	{r4, r5, r6, pc}
