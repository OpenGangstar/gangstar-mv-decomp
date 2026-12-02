/* _ZN14ScriptCommands12ActorDriveTo4skipEv
 * ScriptCommands::ActorDriveTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65137
 * Address: 0x002e86ed  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65137
 * Status: analysis listing
 */

002e86ec <_ZN14ScriptCommands12ActorDriveTo4skipEv>:
  2e86ec:	b510      	push	{r4, lr}
  2e86ee:	6843      	ldr	r3, [r0, #4]
  2e86f0:	695c      	ldr	r4, [r3, #20]
  2e86f2:	6823      	ldr	r3, [r4, #0]
  2e86f4:	1c20      	adds	r0, r4, #0
  2e86f6:	6a1b      	ldr	r3, [r3, #32]
  2e86f8:	4798      	blx	r3
  2e86fa:	6822      	ldr	r2, [r4, #0]
  2e86fc:	23a2      	movs	r3, #162
  2e86fe:	005b      	lsls	r3, r3, #1
  2e8700:	1c01      	adds	r1, r0, #0
  2e8702:	58d3      	ldr	r3, [r2, r3]
  2e8704:	1c20      	adds	r0, r4, #0
  2e8706:	4798      	blx	r3
  2e8708:	bd10      	pop	{r4, pc}
