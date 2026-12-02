/* _ZN14ScriptCommands14ObjectToEscapeD1Ev
 * ScriptCommands::ObjectToEscape::~ObjectToEscape()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72332
 * Address: 0x002f0749  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72332
 * Status: analysis listing
 */

002f0748 <_ZN14ScriptCommands14ObjectToEscapeD1Ev>:
  2f0748:	b510      	push	{r4, lr}
  2f074a:	4b09      	ldr	r3, [pc, #36]	(2f0770 <_ZN14ScriptCommands14ObjectToEscapeD1Ev+0x28>)
  2f074c:	4a09      	ldr	r2, [pc, #36]	(2f0774 <_ZN14ScriptCommands14ObjectToEscapeD1Ev+0x2c>)
  2f074e:	1c04      	adds	r4, r0, #0
  2f0750:	447b      	add	r3, pc
  2f0752:	589a      	ldr	r2, [r3, r2]
  2f0754:	3208      	adds	r2, #8
  2f0756:	6002      	str	r2, [r0, #0]
  2f0758:	4a07      	ldr	r2, [pc, #28]	(2f0778 <_ZN14ScriptCommands14ObjectToEscapeD1Ev+0x30>)
  2f075a:	589a      	ldr	r2, [r3, r2]
  2f075c:	3208      	adds	r2, #8
  2f075e:	6082      	str	r2, [r0, #8]
  2f0760:	69c0      	ldr	r0, [r0, #28]
  2f0762:	2800      	cmp	r0, #0
  2f0764:	d001      	beq.n	2f076a <_ZN14ScriptCommands14ObjectToEscapeD1Ev+0x22>
  2f0766:	f790 fe57 	bl	281418 <_ZdaPv>
  2f076a:	1c20      	adds	r0, r4, #0
  2f076c:	bd10      	pop	{r4, pc}
  2f076e:	46c0      	nop			(mov r8, r8)
  2f0770:	00383434 	.word	0x00383434
  2f0774:	000025c0 	.word	0x000025c0
  2f0778:	00001848 	.word	0x00001848
