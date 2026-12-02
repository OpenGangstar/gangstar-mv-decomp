/* _ZN14ScriptCommands13FactionStatus6revertEv
 * ScriptCommands::FactionStatus::revert()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46705
 * Address: 0x002fd781  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46705
 * Status: analysis listing
 */

002fd780 <_ZN14ScriptCommands13FactionStatus6revertEv>:
  2fd780:	b570      	push	{r4, r5, r6, lr}
  2fd782:	4c05      	ldr	r4, [pc, #20]	(2fd798 <_ZN14ScriptCommands13FactionStatus6revertEv+0x18>)
  2fd784:	1c05      	adds	r5, r0, #0
  2fd786:	f7c5 ffb9 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  2fd78a:	4b04      	ldr	r3, [pc, #16]	(2fd79c <_ZN14ScriptCommands13FactionStatus6revertEv+0x1c>)
  2fd78c:	447c      	add	r4, pc
  2fd78e:	2101      	movs	r1, #1
  2fd790:	58e2      	ldr	r2, [r4, r3]
  2fd792:	696b      	ldr	r3, [r5, #20]
  2fd794:	54d1      	strb	r1, [r2, r3]
  2fd796:	bd70      	pop	{r4, r5, r6, pc}
  2fd798:	003763f8 	.word	0x003763f8
  2fd79c:	000027a0 	.word	0x000027a0
