/* _ZN5Menus3Map9LostFocusEv
 * Menus::Map::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63646
 * Address: 0x003597d1  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63646
 * Status: analysis listing
 */

003597d0 <_ZN5Menus3Map9LostFocusEv>:
  3597d0:	b510      	push	{r4, lr}
  3597d2:	f7ff f999 	bl	358b08 <_ZN9MenuState9LostFocusEv>
  3597d6:	4c05      	ldr	r4, [pc, #20]	(3597ec <_ZN5Menus3Map9LostFocusEv+0x1c>)
  3597d8:	f7fc fb80 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  3597dc:	f7fe fc22 	bl	358024 <_ZN11MenuManager10cleanupMapEv>
  3597e0:	4b03      	ldr	r3, [pc, #12]	(3597f0 <_ZN5Menus3Map9LostFocusEv+0x20>)
  3597e2:	447c      	add	r4, pc
  3597e4:	2200      	movs	r2, #0
  3597e6:	58e3      	ldr	r3, [r4, r3]
  3597e8:	701a      	strb	r2, [r3, #0]
  3597ea:	bd10      	pop	{r4, pc}
  3597ec:	0031a3a2 	.word	0x0031a3a2
  3597f0:	0000129c 	.word	0x0000129c
