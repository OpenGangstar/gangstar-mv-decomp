/* _ZN14ScriptCommands22SystemWaitForStreaming5setupEv
 * ScriptCommands::SystemWaitForStreaming::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67300
 * Address: 0x002f2115  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67300
 * Status: analysis listing
 */

002f2114 <_ZN14ScriptCommands22SystemWaitForStreaming5setupEv>:
  2f2114:	b510      	push	{r4, lr}
  2f2116:	4b08      	ldr	r3, [pc, #32]	(2f2138 <_ZN14ScriptCommands22SystemWaitForStreaming5setupEv+0x24>)
  2f2118:	4a08      	ldr	r2, [pc, #32]	(2f213c <_ZN14ScriptCommands22SystemWaitForStreaming5setupEv+0x28>)
  2f211a:	447b      	add	r3, pc
  2f211c:	589b      	ldr	r3, [r3, r2]
  2f211e:	2200      	movs	r2, #0
  2f2120:	601a      	str	r2, [r3, #0]
  2f2122:	2301      	movs	r3, #1
  2f2124:	7443      	strb	r3, [r0, #17]
  2f2126:	7c03      	ldrb	r3, [r0, #16]
  2f2128:	2b00      	cmp	r3, #0
  2f212a:	d004      	beq.n	2f2136 <_ZN14ScriptCommands22SystemWaitForStreaming5setupEv+0x22>
  2f212c:	f016 fe2c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  2f2130:	2101      	movs	r1, #1
  2f2132:	f014 ff07 	bl	306f44 <_ZN13ScriptManager16WaitForStreamingEb>
  2f2136:	bd10      	pop	{r4, pc}
  2f2138:	00381a6a 	.word	0x00381a6a
  2f213c:	00000678 	.word	0x00000678
