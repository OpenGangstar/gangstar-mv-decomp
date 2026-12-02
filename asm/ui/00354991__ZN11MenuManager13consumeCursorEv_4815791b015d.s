/* _ZN11MenuManager13consumeCursorEv
 * MenuManager::consumeCursor()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69185
 * Address: 0x00354991  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69185
 * Status: analysis listing
 */

00354990 <_ZN11MenuManager13consumeCursorEv>:
  354990:	23f0      	movs	r3, #240
  354992:	005b      	lsls	r3, r3, #1
  354994:	58c2      	ldr	r2, [r0, r3]
  354996:	3201      	adds	r2, #1
  354998:	50c2      	str	r2, [r0, r3]
  35499a:	4770      	bx	lr
