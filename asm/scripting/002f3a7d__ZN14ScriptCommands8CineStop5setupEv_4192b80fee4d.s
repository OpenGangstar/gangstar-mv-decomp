/* _ZN14ScriptCommands8CineStop5setupEv
 * ScriptCommands::CineStop::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60467
 * Address: 0x002f3a7d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60467
 * Status: analysis listing
 */

002f3a7c <_ZN14ScriptCommands8CineStop5setupEv>:
  2f3a7c:	b510      	push	{r4, lr}
  2f3a7e:	1c04      	adds	r4, r0, #0
  2f3a80:	f015 f982 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3a84:	68c3      	ldr	r3, [r0, #12]
  2f3a86:	2b02      	cmp	r3, #2
  2f3a88:	d000      	beq.n	2f3a8c <_ZN14ScriptCommands8CineStop5setupEv+0x10>
  2f3a8a:	bd10      	pop	{r4, pc}
  2f3a8c:	6862      	ldr	r2, [r4, #4]
  2f3a8e:	2100      	movs	r1, #0
  2f3a90:	2324      	movs	r3, #36
  2f3a92:	54d1      	strb	r1, [r2, r3]
  2f3a94:	f015 f978 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f3a98:	2103      	movs	r1, #3
  2f3a9a:	f014 f8e1 	bl	307c60 <_ZN13ScriptManager8setStateENS_5StateE>
  2f3a9e:	e7f4      	b.n	2f3a8a <_ZN14ScriptCommands8CineStop5setupEv+0xe>
