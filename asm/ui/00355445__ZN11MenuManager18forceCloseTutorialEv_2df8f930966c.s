/* _ZN11MenuManager18forceCloseTutorialEv
 * MenuManager::forceCloseTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62764
 * Address: 0x00355445  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62764
 * Status: analysis listing
 */

00355444 <_ZN11MenuManager18forceCloseTutorialEv>:
  355444:	b510      	push	{r4, lr}
  355446:	4b05      	ldr	r3, [pc, #20]	(35545c <_ZN11MenuManager18forceCloseTutorialEv+0x18>)
  355448:	4a05      	ldr	r2, [pc, #20]	(355460 <_ZN11MenuManager18forceCloseTutorialEv+0x1c>)
  35544a:	447b      	add	r3, pc
  35544c:	589c      	ldr	r4, [r3, r2]
  35544e:	2300      	movs	r3, #0
  355450:	7023      	strb	r3, [r4, #0]
  355452:	f7ff ffe1 	bl	355418 <_ZN11MenuManager12hideTutorialEv>
  355456:	2301      	movs	r3, #1
  355458:	7023      	strb	r3, [r4, #0]
  35545a:	bd10      	pop	{r4, pc}
  35545c:	0031e73a 	.word	0x0031e73a
  355460:	00001338 	.word	0x00001338
