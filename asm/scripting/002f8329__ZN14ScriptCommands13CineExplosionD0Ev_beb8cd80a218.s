/* _ZN14ScriptCommands13CineExplosionD0Ev
 * ScriptCommands::CineExplosion::~CineExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61317
 * Address: 0x002f8329  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61317
 * Status: analysis listing
 */

002f8328 <_ZN14ScriptCommands13CineExplosionD0Ev>:
  2f8328:	b510      	push	{r4, lr}
  2f832a:	4b0a      	ldr	r3, [pc, #40]	(2f8354 <_ZN14ScriptCommands13CineExplosionD0Ev+0x2c>)
  2f832c:	4a0a      	ldr	r2, [pc, #40]	(2f8358 <_ZN14ScriptCommands13CineExplosionD0Ev+0x30>)
  2f832e:	1c04      	adds	r4, r0, #0
  2f8330:	447b      	add	r3, pc
  2f8332:	589a      	ldr	r2, [r3, r2]
  2f8334:	3208      	adds	r2, #8
  2f8336:	6002      	str	r2, [r0, #0]
  2f8338:	4a08      	ldr	r2, [pc, #32]	(2f835c <_ZN14ScriptCommands13CineExplosionD0Ev+0x34>)
  2f833a:	589a      	ldr	r2, [r3, r2]
  2f833c:	3208      	adds	r2, #8
  2f833e:	6082      	str	r2, [r0, #8]
  2f8340:	6940      	ldr	r0, [r0, #20]
  2f8342:	2800      	cmp	r0, #0
  2f8344:	d001      	beq.n	2f834a <_ZN14ScriptCommands13CineExplosionD0Ev+0x22>
  2f8346:	f789 f867 	bl	281418 <_ZdaPv>
  2f834a:	1c20      	adds	r0, r4, #0
  2f834c:	f789 f86a 	bl	281424 <_ZdlPv>
  2f8350:	1c20      	adds	r0, r4, #0
  2f8352:	bd10      	pop	{r4, pc}
  2f8354:	0037b854 	.word	0x0037b854
  2f8358:	00001b60 	.word	0x00001b60
  2f835c:	00001868 	.word	0x00001868
