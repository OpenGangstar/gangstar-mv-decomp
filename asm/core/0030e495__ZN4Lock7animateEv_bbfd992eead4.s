/* _ZN4Lock7animateEv
 * Lock::animate()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62549
 * Address: 0x0030e495  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: core
 * Component: unassigned
 * Attribution evidence: symbol scope:Lock; source-marker subsystem differs:characters
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62549
 * Status: analysis listing
 */

0030e494 <_ZN4Lock7animateEv>:
  30e494:	b510      	push	{r4, lr}
  30e496:	6880      	ldr	r0, [r0, #8]
  30e498:	f0db f82c 	bl	3e94f4 <_ZNK6glitch5scene10ISceneNode12getAnimatorsEv>
  30e49c:	6803      	ldr	r3, [r0, #0]
  30e49e:	6898      	ldr	r0, [r3, #8]
  30e4a0:	6803      	ldr	r3, [r0, #0]
  30e4a2:	6c5b      	ldr	r3, [r3, #68]
  30e4a4:	4798      	blx	r3
  30e4a6:	6803      	ldr	r3, [r0, #0]
  30e4a8:	2100      	movs	r1, #0
  30e4aa:	68db      	ldr	r3, [r3, #12]
  30e4ac:	4798      	blx	r3
  30e4ae:	bd10      	pop	{r4, pc}
