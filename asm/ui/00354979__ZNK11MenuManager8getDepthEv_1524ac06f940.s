/* _ZNK11MenuManager8getDepthEv
 * MenuManager::getDepth() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69930
 * Address: 0x00354979  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69930
 * Status: analysis listing
 */

00354978 <_ZNK11MenuManager8getDepthEv>:
  354978:	23b4      	movs	r3, #180
  35497a:	58c2      	ldr	r2, [r0, r3]
  35497c:	238c      	movs	r3, #140
  35497e:	005b      	lsls	r3, r3, #1
  354980:	58d0      	ldr	r0, [r2, r3]
  354982:	4770      	bx	lr
