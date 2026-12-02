/* _ZN4Data11SystemDebugD1Ev
 * Data::SystemDebug::~SystemDebug()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69102
 * Address: 0x002f168d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemDebug
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69102
 * Status: analysis listing
 */

002f168c <_ZN4Data11SystemDebugD1Ev>:
  2f168c:	b510      	push	{r4, lr}
  2f168e:	4b07      	ldr	r3, [pc, #28]	(2f16ac <_ZN4Data11SystemDebugD1Ev+0x20>)
  2f1690:	4a07      	ldr	r2, [pc, #28]	(2f16b0 <_ZN4Data11SystemDebugD1Ev+0x24>)
  2f1692:	1c04      	adds	r4, r0, #0
  2f1694:	447b      	add	r3, pc
  2f1696:	589a      	ldr	r2, [r3, r2]
  2f1698:	3208      	adds	r2, #8
  2f169a:	6002      	str	r2, [r0, #0]
  2f169c:	68c0      	ldr	r0, [r0, #12]
  2f169e:	2800      	cmp	r0, #0
  2f16a0:	d001      	beq.n	2f16a6 <_ZN4Data11SystemDebugD1Ev+0x1a>
  2f16a2:	f78f feb9 	bl	281418 <_ZdaPv>
  2f16a6:	1c20      	adds	r0, r4, #0
  2f16a8:	bd10      	pop	{r4, pc}
  2f16aa:	46c0      	nop			(mov r8, r8)
  2f16ac:	003824f0 	.word	0x003824f0
  2f16b0:	000022ec 	.word	0x000022ec
