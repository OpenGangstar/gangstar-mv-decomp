/* _ZN5Menus8InfoHelpD1Ev
 * Menus::InfoHelp::~InfoHelp()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56948
 * Address: 0x0035c42d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56948
 * Status: analysis listing
 */

0035c42c <_ZN5Menus8InfoHelpD1Ev>:
  35c42c:	b510      	push	{r4, lr}
  35c42e:	4b05      	ldr	r3, [pc, #20]	(35c444 <_ZN5Menus8InfoHelpD1Ev+0x18>)
  35c430:	4a05      	ldr	r2, [pc, #20]	(35c448 <_ZN5Menus8InfoHelpD1Ev+0x1c>)
  35c432:	1c04      	adds	r4, r0, #0
  35c434:	447b      	add	r3, pc
  35c436:	589a      	ldr	r2, [r3, r2]
  35c438:	3208      	adds	r2, #8
  35c43a:	6002      	str	r2, [r0, #0]
  35c43c:	f7ff fea8 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c440:	1c20      	adds	r0, r4, #0
  35c442:	bd10      	pop	{r4, pc}
  35c444:	00317750 	.word	0x00317750
  35c448:	000032c4 	.word	0x000032c4
