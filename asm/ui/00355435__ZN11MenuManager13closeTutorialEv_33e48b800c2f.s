/* _ZN11MenuManager13closeTutorialEv
 * MenuManager::closeTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60834
 * Address: 0x00355435  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60834
 * Status: analysis listing
 */

00355434 <_ZN11MenuManager13closeTutorialEv>:
  355434:	b510      	push	{r4, lr}
  355436:	23ee      	movs	r3, #238
  355438:	005b      	lsls	r3, r3, #1
  35543a:	2200      	movs	r2, #0
  35543c:	54c2      	strb	r2, [r0, r3]
  35543e:	f7ff ffeb 	bl	355418 <_ZN11MenuManager12hideTutorialEv>
  355442:	bd10      	pop	{r4, pc}
