/* _ZN14ScriptCommands19StoryWaitCheckpoint6updateEi
 * ScriptCommands::StoryWaitCheckpoint::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66481
 * Address: 0x002fd2e5  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66481
 * Status: analysis listing
 */

002fd2e4 <_ZN14ScriptCommands19StoryWaitCheckpoint6updateEi>:
  2fd2e4:	b510      	push	{r4, lr}
  2fd2e6:	6843      	ldr	r3, [r0, #4]
  2fd2e8:	2101      	movs	r1, #1
  2fd2ea:	6958      	ldr	r0, [r3, #20]
  2fd2ec:	f7ff fe34 	bl	2fcf58 <_ZN14ScriptCommands16UpdateCheckpointEP10Checkpointb>
  2fd2f0:	bd10      	pop	{r4, pc}
