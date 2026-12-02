/* _ZN14ScriptCommands14ActorSneakFrom6revertEv
 * ScriptCommands::ActorSneakFrom::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46838
 * Address: 0x002f3d29  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46838
 * Status: analysis listing
 */

002f3d28 <_ZN14ScriptCommands14ActorSneakFrom6revertEv>:
  2f3d28:	b510      	push	{r4, lr}
  2f3d2a:	1c04      	adds	r4, r0, #0
  2f3d2c:	f7da f814 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2f3d30:	69e1      	ldr	r1, [r4, #28]
  2f3d32:	6840      	ldr	r0, [r0, #4]
  2f3d34:	f7f0 ffca 	bl	2e4ccc <_ZN7Mission15removeConditionEP17IMissionCondition>
  2f3d38:	bd10      	pop	{r4, pc}
