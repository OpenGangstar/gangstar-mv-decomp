/* _ZN14ScriptCommands9CineStart5setupEv
 * ScriptCommands::CineStart::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58772
 * Address: 0x002e9bd5  Size: 0x18
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58772
 * Status: analysis listing
 */

002e9bd4 <_ZN14ScriptCommands9CineStart5setupEv>:
  2e9bd4:	4b03      	ldr	r3, [pc, #12]	(2e9be4 <_ZN14ScriptCommands9CineStart5setupEv+0x10>)
  2e9bd6:	4a04      	ldr	r2, [pc, #16]	(2e9be8 <_ZN14ScriptCommands9CineStart5setupEv+0x14>)
  2e9bd8:	447b      	add	r3, pc
  2e9bda:	589b      	ldr	r3, [r3, r2]
  2e9bdc:	7c02      	ldrb	r2, [r0, #16]
  2e9bde:	701a      	strb	r2, [r3, #0]
  2e9be0:	4770      	bx	lr
  2e9be2:	46c0      	nop			(mov r8, r8)
  2e9be4:	00389fac 	.word	0x00389fac
  2e9be8:	000010c8 	.word	0x000010c8
