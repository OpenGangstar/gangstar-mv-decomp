/* _ZN5Menus9CarRepairD1Ev
 * Menus::CarRepair::~CarRepair()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 45973
 * Address: 0x0035c54d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 45973
 * Status: analysis listing
 */

0035c54c <_ZN5Menus9CarRepairD1Ev>:
  35c54c:	b510      	push	{r4, lr}
  35c54e:	4b05      	ldr	r3, [pc, #20]	(35c564 <_ZN5Menus9CarRepairD1Ev+0x18>)
  35c550:	4a05      	ldr	r2, [pc, #20]	(35c568 <_ZN5Menus9CarRepairD1Ev+0x1c>)
  35c552:	1c04      	adds	r4, r0, #0
  35c554:	447b      	add	r3, pc
  35c556:	589a      	ldr	r2, [r3, r2]
  35c558:	3208      	adds	r2, #8
  35c55a:	6002      	str	r2, [r0, #0]
  35c55c:	f7ff fe18 	bl	35c190 <_ZN9MenuStateD2Ev>
  35c560:	1c20      	adds	r0, r4, #0
  35c562:	bd10      	pop	{r4, pc}
  35c564:	00317630 	.word	0x00317630
  35c568:	000020dc 	.word	0x000020dc
