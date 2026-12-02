/* _ZN14ScriptCommands15ActorFollowPath6revertEv
 * ScriptCommands::ActorFollowPath::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72456
 * Address: 0x002f1fed  Size: 0x1c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72456
 * Status: analysis listing
 */

002f1fec <_ZN14ScriptCommands15ActorFollowPath6revertEv>:
  2f1fec:	b510      	push	{r4, lr}
  2f1fee:	1c03      	adds	r3, r0, #0
  2f1ff0:	6959      	ldr	r1, [r3, #20]
  2f1ff2:	6840      	ldr	r0, [r0, #4]
  2f1ff4:	f7f5 ff40 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f1ff8:	4a02      	ldr	r2, [pc, #8]	(2f2004 <_ZN14ScriptCommands15ActorFollowPath6revertEv+0x18>)
  2f1ffa:	2301      	movs	r3, #1
  2f1ffc:	425b      	negs	r3, r3
  2f1ffe:	5083      	str	r3, [r0, r2]
  2f2000:	bd10      	pop	{r4, pc}
  2f2002:	46c0      	nop			(mov r8, r8)
  2f2004:	000005ec 	.word	0x000005ec
