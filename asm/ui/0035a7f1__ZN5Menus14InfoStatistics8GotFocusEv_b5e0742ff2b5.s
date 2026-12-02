/* _ZN5Menus14InfoStatistics8GotFocusEv
 * Menus::InfoStatistics::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56101
 * Address: 0x0035a7f1  Size: 0x2a
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56101
 * Status: analysis listing
 */

0035a7f0 <_ZN5Menus14InfoStatistics8GotFocusEv>:
  35a7f0:	b510      	push	{r4, lr}
  35a7f2:	f7ff ff9f 	bl	35a734 <_ZN5Menus5Infos8GotFocusEv>
  35a7f6:	f7fb fb71 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35a7fa:	23f6      	movs	r3, #246
  35a7fc:	005b      	lsls	r3, r3, #1
  35a7fe:	58c2      	ldr	r2, [r0, r3]
  35a800:	2300      	movs	r3, #0
  35a802:	2a01      	cmp	r2, #1
  35a804:	dd03      	ble.n	35a80e <_ZN5Menus14InfoStatistics8GotFocusEv+0x1e>
  35a806:	23f4      	movs	r3, #244
  35a808:	005b      	lsls	r3, r3, #1
  35a80a:	58c3      	ldr	r3, [r0, r3]
  35a80c:	685b      	ldr	r3, [r3, #4]
  35a80e:	1c18      	adds	r0, r3, #0
  35a810:	2101      	movs	r1, #1
  35a812:	2201      	movs	r2, #1
  35a814:	f007 fb66 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35a818:	bd10      	pop	{r4, pc}
