/* _ZN14ScriptCommands10ActorRunTo4skipEv
 * ScriptCommands::ActorRunTo::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59624
 * Address: 0x002f1e9d  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59624
 * Status: analysis listing
 */

002f1e9c <_ZN14ScriptCommands10ActorRunTo4skipEv>:
  2f1e9c:	b570      	push	{r4, r5, r6, lr}
  2f1e9e:	1c04      	adds	r4, r0, #0
  2f1ea0:	69e1      	ldr	r1, [r4, #28]
  2f1ea2:	6840      	ldr	r0, [r0, #4]
  2f1ea4:	f7f5 ffe8 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1ea8:	6961      	ldr	r1, [r4, #20]
  2f1eaa:	1c05      	adds	r5, r0, #0
  2f1eac:	6860      	ldr	r0, [r4, #4]
  2f1eae:	f7f5 ffe3 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1eb2:	682a      	ldr	r2, [r5, #0]
  2f1eb4:	23a2      	movs	r3, #162
  2f1eb6:	005b      	lsls	r3, r3, #1
  2f1eb8:	1c01      	adds	r1, r0, #0
  2f1eba:	58d3      	ldr	r3, [r2, r3]
  2f1ebc:	1c28      	adds	r0, r5, #0
  2f1ebe:	4798      	blx	r3
  2f1ec0:	bd70      	pop	{r4, r5, r6, pc}
