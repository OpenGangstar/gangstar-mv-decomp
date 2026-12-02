/* _ZN5Menus16BlockingTutorialD0Ev
 * Menus::BlockingTutorial::~BlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53219
 * Address: 0x0035c859  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53219
 * Status: analysis listing
 */

0035c858 <_ZN5Menus16BlockingTutorialD0Ev>:
  35c858:	b510      	push	{r4, lr}
  35c85a:	4b07      	ldr	r3, [pc, #28]	(35c878 <_ZN5Menus16BlockingTutorialD0Ev+0x20>)
  35c85c:	4a07      	ldr	r2, [pc, #28]	(35c87c <_ZN5Menus16BlockingTutorialD0Ev+0x24>)
  35c85e:	1c04      	adds	r4, r0, #0
  35c860:	447b      	add	r3, pc
  35c862:	589a      	ldr	r2, [r3, r2]
  35c864:	3208      	adds	r2, #8
  35c866:	6002      	str	r2, [r0, #0]
  35c868:	f7ff fc92 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c86c:	1c20      	adds	r0, r4, #0
  35c86e:	f724 fdd9 	bl	281424 <_ZdlPv>
  35c872:	1c20      	adds	r0, r4, #0
  35c874:	bd10      	pop	{r4, pc}
  35c876:	46c0      	nop			(mov r8, r8)
  35c878:	00317324 	.word	0x00317324
  35c87c:	000021c0 	.word	0x000021c0
