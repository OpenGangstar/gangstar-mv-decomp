/* _ZN5Menus8MinisaveD0Ev
 * Menus::Minisave::~Minisave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64270
 * Address: 0x0035c8f9  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64270
 * Status: analysis listing
 */

0035c8f8 <_ZN5Menus8MinisaveD0Ev>:
  35c8f8:	b510      	push	{r4, lr}
  35c8fa:	4b07      	ldr	r3, [pc, #28]	(35c918 <_ZN5Menus8MinisaveD0Ev+0x20>)
  35c8fc:	4a07      	ldr	r2, [pc, #28]	(35c91c <_ZN5Menus8MinisaveD0Ev+0x24>)
  35c8fe:	1c04      	adds	r4, r0, #0
  35c900:	447b      	add	r3, pc
  35c902:	589a      	ldr	r2, [r3, r2]
  35c904:	3208      	adds	r2, #8
  35c906:	6002      	str	r2, [r0, #0]
  35c908:	f7ff fc42 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c90c:	1c20      	adds	r0, r4, #0
  35c90e:	f724 fd89 	bl	281424 <_ZdlPv>
  35c912:	1c20      	adds	r0, r4, #0
  35c914:	bd10      	pop	{r4, pc}
  35c916:	46c0      	nop			(mov r8, r8)
  35c918:	00317284 	.word	0x00317284
  35c91c:	000020dc 	.word	0x000020dc
