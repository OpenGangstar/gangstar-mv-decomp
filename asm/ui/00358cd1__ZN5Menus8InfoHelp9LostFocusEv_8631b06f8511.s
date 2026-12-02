/* _ZN5Menus8InfoHelp9LostFocusEv
 * Menus::InfoHelp::LostFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70318
 * Address: 0x00358cd1  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70318
 * Status: analysis listing
 */

00358cd0 <_ZN5Menus8InfoHelp9LostFocusEv>:
  358cd0:	b510      	push	{r4, lr}
  358cd2:	f7ff ffe9 	bl	358ca8 <_ZN5Menus10InGameMenu9LostFocusEv>
  358cd6:	f7fd f901 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  358cda:	23f6      	movs	r3, #246
  358cdc:	005b      	lsls	r3, r3, #1
  358cde:	58c2      	ldr	r2, [r0, r3]
  358ce0:	2300      	movs	r3, #0
  358ce2:	2a12      	cmp	r2, #18
  358ce4:	dd03      	ble.n	358cee <_ZN5Menus8InfoHelp9LostFocusEv+0x1e>
  358ce6:	23f4      	movs	r3, #244
  358ce8:	005b      	lsls	r3, r3, #1
  358cea:	58c3      	ldr	r3, [r0, r3]
  358cec:	6c9b      	ldr	r3, [r3, #72]
  358cee:	1c18      	adds	r0, r3, #0
  358cf0:	2100      	movs	r1, #0
  358cf2:	f005 f99d 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  358cf6:	bd10      	pop	{r4, pc}
