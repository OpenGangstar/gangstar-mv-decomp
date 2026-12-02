/* _ZN14ScriptCommands13FactionStatus5setupEv
 * ScriptCommands::FactionStatus::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56528
 * Address: 0x002fd7a1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56528
 * Status: analysis listing
 */

002fd7a0 <_ZN14ScriptCommands13FactionStatus5setupEv>:
  2fd7a0:	b570      	push	{r4, r5, r6, lr}
  2fd7a2:	4c05      	ldr	r4, [pc, #20]	(2fd7b8 <_ZN14ScriptCommands13FactionStatus5setupEv+0x18>)
  2fd7a4:	1c05      	adds	r5, r0, #0
  2fd7a6:	f7c5 ffa9 	bl	2c36fc <_ZN15FactionsManager11getInstanceEv>
  2fd7aa:	4b04      	ldr	r3, [pc, #16]	(2fd7bc <_ZN14ScriptCommands13FactionStatus5setupEv+0x1c>)
  2fd7ac:	447c      	add	r4, pc
  2fd7ae:	7c29      	ldrb	r1, [r5, #16]
  2fd7b0:	58e2      	ldr	r2, [r4, r3]
  2fd7b2:	696b      	ldr	r3, [r5, #20]
  2fd7b4:	54d1      	strb	r1, [r2, r3]
  2fd7b6:	bd70      	pop	{r4, r5, r6, pc}
  2fd7b8:	003763d8 	.word	0x003763d8
  2fd7bc:	000027a0 	.word	0x000027a0
