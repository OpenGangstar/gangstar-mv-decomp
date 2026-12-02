/* _ZN11MenuManager12hideTutorialEv
 * MenuManager::hideTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46944
 * Address: 0x00355419  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46944
 * Status: analysis listing
 */

00355418 <_ZN11MenuManager12hideTutorialEv>:
  355418:	b510      	push	{r4, lr}
  35541a:	4b04      	ldr	r3, [pc, #16]	(35542c <_ZN11MenuManager12hideTutorialEv+0x14>)
  35541c:	4904      	ldr	r1, [pc, #16]	(355430 <_ZN11MenuManager12hideTutorialEv+0x18>)
  35541e:	2201      	movs	r2, #1
  355420:	447b      	add	r3, pc
  355422:	1859      	adds	r1, r3, r1
  355424:	2301      	movs	r3, #1
  355426:	f7ff ffcd 	bl	3553c4 <_ZN11MenuManager5popToEPKcbb>
  35542a:	bd10      	pop	{r4, pc}
  35542c:	0031e764 	.word	0x0031e764
  355430:	fff44bd4 	.word	0xfff44bd4
