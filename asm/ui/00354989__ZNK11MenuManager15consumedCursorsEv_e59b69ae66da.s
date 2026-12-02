/* _ZNK11MenuManager15consumedCursorsEv
 * MenuManager::consumedCursors() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56973
 * Address: 0x00354989  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56973
 * Status: analysis listing
 */

00354988 <_ZNK11MenuManager15consumedCursorsEv>:
  354988:	23f0      	movs	r3, #240
  35498a:	005b      	lsls	r3, r3, #1
  35498c:	58c0      	ldr	r0, [r0, r3]
  35498e:	4770      	bx	lr
