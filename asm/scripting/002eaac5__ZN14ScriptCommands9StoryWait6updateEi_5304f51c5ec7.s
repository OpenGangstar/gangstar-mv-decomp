/* _ZN14ScriptCommands9StoryWait6updateEi
 * ScriptCommands::StoryWait::update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67461
 * Address: 0x002eaac5  Size: 0x22
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67461
 * Status: analysis listing
 */

002eaac4 <_ZN14ScriptCommands9StoryWait6updateEi>:
  2eaac4:	6942      	ldr	r2, [r0, #20]
  2eaac6:	1c03      	adds	r3, r0, #0
  2eaac8:	1c50      	adds	r0, r2, #1
  2eaaca:	d009      	beq.n	2eaae0 <_ZN14ScriptCommands9StoryWait6updateEi+0x1c>
  2eaacc:	1a51      	subs	r1, r2, r1
  2eaace:	6159      	str	r1, [r3, #20]
  2eaad0:	2000      	movs	r0, #0
  2eaad2:	2900      	cmp	r1, #0
  2eaad4:	da03      	bge.n	2eaade <_ZN14ScriptCommands9StoryWait6updateEi+0x1a>
  2eaad6:	2201      	movs	r2, #1
  2eaad8:	4252      	negs	r2, r2
  2eaada:	615a      	str	r2, [r3, #20]
  2eaadc:	2001      	movs	r0, #1
  2eaade:	4770      	bx	lr
  2eaae0:	6919      	ldr	r1, [r3, #16]
  2eaae2:	6159      	str	r1, [r3, #20]
  2eaae4:	e7f4      	b.n	2eaad0 <_ZN14ScriptCommands9StoryWait6updateEi+0xc>
