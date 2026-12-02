/* _ZN11MenuManager12showTutorialEv
 * MenuManager::showTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66507
 * Address: 0x003554dd  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66507
 * Status: analysis listing
 */

003554dc <_ZN11MenuManager12showTutorialEv>:
  3554dc:	b510      	push	{r4, lr}
  3554de:	22ee      	movs	r2, #238
  3554e0:	0052      	lsls	r2, r2, #1
  3554e2:	2101      	movs	r1, #1
  3554e4:	4b04      	ldr	r3, [pc, #16]	(3554f8 <_ZN11MenuManager12showTutorialEv+0x1c>)
  3554e6:	5481      	strb	r1, [r0, r2]
  3554e8:	4904      	ldr	r1, [pc, #16]	(3554fc <_ZN11MenuManager12showTutorialEv+0x20>)
  3554ea:	447b      	add	r3, pc
  3554ec:	2201      	movs	r2, #1
  3554ee:	1859      	adds	r1, r3, r1
  3554f0:	f7ff ffb8 	bl	355464 <_ZN11MenuManager4pushEPKcb>
  3554f4:	bd10      	pop	{r4, pc}
  3554f6:	46c0      	nop			(mov r8, r8)
  3554f8:	0031e69a 	.word	0x0031e69a
  3554fc:	fff44bd4 	.word	0xfff44bd4
