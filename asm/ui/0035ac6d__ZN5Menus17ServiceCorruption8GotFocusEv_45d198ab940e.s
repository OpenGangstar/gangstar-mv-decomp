/* _ZN5Menus17ServiceCorruption8GotFocusEv
 * Menus::ServiceCorruption::GotFocus()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69672
 * Address: 0x0035ac6d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Menus
 * Source file candidate: MenuState.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69672
 * Status: analysis listing
 */

0035ac6c <_ZN5Menus17ServiceCorruption8GotFocusEv>:
  35ac6c:	b570      	push	{r4, r5, r6, lr}
  35ac6e:	1c06      	adds	r6, r0, #0
  35ac70:	f7ff ffa6 	bl	35abc0 <_ZN5Menus8Services8GotFocusEv>
  35ac74:	f7fb f932 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  35ac78:	23f6      	movs	r3, #246
  35ac7a:	005b      	lsls	r3, r3, #1
  35ac7c:	58c3      	ldr	r3, [r0, r3]
  35ac7e:	1c04      	adds	r4, r0, #0
  35ac80:	2000      	movs	r0, #0
  35ac82:	2b01      	cmp	r3, #1
  35ac84:	dd03      	ble.n	35ac8e <_ZN5Menus17ServiceCorruption8GotFocusEv+0x22>
  35ac86:	23f4      	movs	r3, #244
  35ac88:	005b      	lsls	r3, r3, #1
  35ac8a:	58e3      	ldr	r3, [r4, r3]
  35ac8c:	6858      	ldr	r0, [r3, #4]
  35ac8e:	2103      	movs	r1, #3
  35ac90:	2201      	movs	r2, #1
  35ac92:	f007 f927 	bl	361ee4 <_ZN7Widgets6IGMenu15SetActiveButtonENS0_7eButtonEb>
  35ac96:	23f6      	movs	r3, #246
  35ac98:	005b      	lsls	r3, r3, #1
  35ac9a:	58e3      	ldr	r3, [r4, r3]
  35ac9c:	2500      	movs	r5, #0
  35ac9e:	2b05      	cmp	r3, #5
  35aca0:	dd03      	ble.n	35acaa <_ZN5Menus17ServiceCorruption8GotFocusEv+0x3e>
  35aca2:	23f4      	movs	r3, #244
  35aca4:	005b      	lsls	r3, r3, #1
  35aca6:	58e3      	ldr	r3, [r4, r3]
  35aca8:	695d      	ldr	r5, [r3, #20]
  35acaa:	1c31      	adds	r1, r6, #0
  35acac:	1c28      	adds	r0, r5, #0
  35acae:	f003 f9bf 	bl	35e030 <_ZN10MenuWidget11SetListenerEP9MenuState>
  35acb2:	f72d fcb3 	bl	28861c <_ZN18WantedLevelManager11getInstanceEv>
  35acb6:	6841      	ldr	r1, [r0, #4]
  35acb8:	1c28      	adds	r0, r5, #0
  35acba:	f003 fa61 	bl	35e180 <_ZN7Widgets10Corruption14SetWantedLevelEi>
  35acbe:	bd70      	pop	{r4, r5, r6, pc}
