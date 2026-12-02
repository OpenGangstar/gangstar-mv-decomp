/* _ZN5Menus8CopBribeD1Ev
 * Menus::CopBribe::~CopBribe()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46567
 * Address: 0x0035c52d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46567
 * Status: analysis listing
 */

0035c52c <_ZN5Menus8CopBribeD1Ev>:
  35c52c:	b510      	push	{r4, lr}
  35c52e:	4b05      	ldr	r3, [pc, #20]	(35c544 <_ZN5Menus8CopBribeD1Ev+0x18>)
  35c530:	4a05      	ldr	r2, [pc, #20]	(35c548 <_ZN5Menus8CopBribeD1Ev+0x1c>)
  35c532:	1c04      	adds	r4, r0, #0
  35c534:	447b      	add	r3, pc
  35c536:	589a      	ldr	r2, [r3, r2]
  35c538:	3208      	adds	r2, #8
  35c53a:	6002      	str	r2, [r0, #0]
  35c53c:	f7ff fe28 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c540:	1c20      	adds	r0, r4, #0
  35c542:	bd10      	pop	{r4, pc}
  35c544:	00317650 	.word	0x00317650
  35c548:	000020dc 	.word	0x000020dc
