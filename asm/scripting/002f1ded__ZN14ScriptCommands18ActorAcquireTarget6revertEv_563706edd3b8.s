/* _ZN14ScriptCommands18ActorAcquireTarget6revertEv
 * ScriptCommands::ActorAcquireTarget::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53025
 * Address: 0x002f1ded  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53025
 * Status: analysis listing
 */

002f1dec <_ZN14ScriptCommands18ActorAcquireTarget6revertEv>:
  2f1dec:	b510      	push	{r4, lr}
  2f1dee:	1c03      	adds	r3, r0, #0
  2f1df0:	6959      	ldr	r1, [r3, #20]
  2f1df2:	6840      	ldr	r0, [r0, #4]
  2f1df4:	f7f6 f840 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1df8:	6803      	ldr	r3, [r0, #0]
  2f1dfa:	2100      	movs	r1, #0
  2f1dfc:	1c04      	adds	r4, r0, #0
  2f1dfe:	6a5b      	ldr	r3, [r3, #36]
  2f1e00:	4798      	blx	r3
  2f1e02:	4b02      	ldr	r3, [pc, #8]	(2f1e0c <_ZN14ScriptCommands18ActorAcquireTarget6revertEv+0x20>)
  2f1e04:	2200      	movs	r2, #0
  2f1e06:	50e2      	str	r2, [r4, r3]
  2f1e08:	bd10      	pop	{r4, pc}
  2f1e0a:	46c0      	nop			(mov r8, r8)
  2f1e0c:	0000064c 	.word	0x0000064c
