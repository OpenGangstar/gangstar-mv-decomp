/* _ZN14ScriptCommands26StoryWaitCheckpointVehicle5setupEv
 * ScriptCommands::StoryWaitCheckpointVehicle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69612
 * Address: 0x002f1b35  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69612
 * Status: analysis listing
 */

002f1b34 <_ZN14ScriptCommands26StoryWaitCheckpointVehicle5setupEv>:
  2f1b34:	b570      	push	{r4, r5, r6, lr}
  2f1b36:	6845      	ldr	r5, [r0, #4]
  2f1b38:	6941      	ldr	r1, [r0, #20]
  2f1b3a:	1c04      	adds	r4, r0, #0
  2f1b3c:	1c28      	adds	r0, r5, #0
  2f1b3e:	f7f6 f99b 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1b42:	6168      	str	r0, [r5, #20]
  2f1b44:	6863      	ldr	r3, [r4, #4]
  2f1b46:	6958      	ldr	r0, [r3, #20]
  2f1b48:	23a8      	movs	r3, #168
  2f1b4a:	6802      	ldr	r2, [r0, #0]
  2f1b4c:	58d3      	ldr	r3, [r2, r3]
  2f1b4e:	4798      	blx	r3
  2f1b50:	bd70      	pop	{r4, r5, r6, pc}
