/* _ZN4Data14ObjectToEscapeD0Ev
 * Data::ObjectToEscape::~ObjectToEscape()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50079
 * Address: 0x002f6129  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ObjectToEscape
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50079
 * Status: analysis listing
 */

002f6128 <_ZN4Data14ObjectToEscapeD0Ev>:
  2f6128:	b510      	push	{r4, lr}
  2f612a:	4b08      	ldr	r3, [pc, #32]	(2f614c <_ZN4Data14ObjectToEscapeD0Ev+0x24>)
  2f612c:	4a08      	ldr	r2, [pc, #32]	(2f6150 <_ZN4Data14ObjectToEscapeD0Ev+0x28>)
  2f612e:	1c04      	adds	r4, r0, #0
  2f6130:	447b      	add	r3, pc
  2f6132:	589a      	ldr	r2, [r3, r2]
  2f6134:	3208      	adds	r2, #8
  2f6136:	6002      	str	r2, [r0, #0]
  2f6138:	6940      	ldr	r0, [r0, #20]
  2f613a:	2800      	cmp	r0, #0
  2f613c:	d001      	beq.n	2f6142 <_ZN4Data14ObjectToEscapeD0Ev+0x1a>
  2f613e:	f78b f96b 	bl	281418 <_ZdaPv>
  2f6142:	1c20      	adds	r0, r4, #0
  2f6144:	f78b f96e 	bl	281424 <_ZdlPv>
  2f6148:	1c20      	adds	r0, r4, #0
  2f614a:	bd10      	pop	{r4, pc}
  2f614c:	0037da54 	.word	0x0037da54
  2f6150:	00001848 	.word	0x00001848
