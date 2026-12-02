/* _ZN10Checkpoint6enableEv
 * Checkpoint::enable()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70807
 * Address: 0x0031dca5  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:Checkpoint
 * Source file candidate: Checkpoint.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70807
 * Status: analysis listing
 */

0031dca4 <_ZN10Checkpoint6enableEv>:
  31dca4:	b510      	push	{r4, lr}
  31dca6:	f783 ffb1 	bl	2a1c0c <_ZN11LevelObject6enableEv>
  31dcaa:	bd10      	pop	{r4, pc}
