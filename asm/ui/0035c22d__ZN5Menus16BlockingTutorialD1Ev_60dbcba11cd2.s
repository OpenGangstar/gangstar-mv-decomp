/* _ZN5Menus16BlockingTutorialD1Ev
 * Menus::BlockingTutorial::~BlockingTutorial()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48498
 * Address: 0x0035c22d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48498
 * Status: analysis listing
 */

0035c22c <_ZN5Menus16BlockingTutorialD1Ev>:
  35c22c:	b510      	push	{r4, lr}
  35c22e:	4b05      	ldr	r3, [pc, #20]	(35c244 <_ZN5Menus16BlockingTutorialD1Ev+0x18>)
  35c230:	4a05      	ldr	r2, [pc, #20]	(35c248 <_ZN5Menus16BlockingTutorialD1Ev+0x1c>)
  35c232:	1c04      	adds	r4, r0, #0
  35c234:	447b      	add	r3, pc
  35c236:	589a      	ldr	r2, [r3, r2]
  35c238:	3208      	adds	r2, #8
  35c23a:	6002      	str	r2, [r0, #0]
  35c23c:	f7ff ffa8 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c240:	1c20      	adds	r0, r4, #0
  35c242:	bd10      	pop	{r4, pc}
  35c244:	00317950 	.word	0x00317950
  35c248:	000021c0 	.word	0x000021c0
