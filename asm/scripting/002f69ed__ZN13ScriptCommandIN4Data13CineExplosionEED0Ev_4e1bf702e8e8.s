/* _ZN13ScriptCommandIN4Data13CineExplosionEED0Ev
 * ScriptCommand<Data::CineExplosion>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 71027
 * Address: 0x002f69ed  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 71027
 * Status: analysis listing
 */

002f69ec <_ZN13ScriptCommandIN4Data13CineExplosionEED0Ev>:
  2f69ec:	b510      	push	{r4, lr}
  2f69ee:	4b0a      	ldr	r3, [pc, #40]	(2f6a18 <_ZN13ScriptCommandIN4Data13CineExplosionEED0Ev+0x2c>)
  2f69f0:	4a0a      	ldr	r2, [pc, #40]	(2f6a1c <_ZN13ScriptCommandIN4Data13CineExplosionEED0Ev+0x30>)
  2f69f2:	1c04      	adds	r4, r0, #0
  2f69f4:	447b      	add	r3, pc
  2f69f6:	589a      	ldr	r2, [r3, r2]
  2f69f8:	3208      	adds	r2, #8
  2f69fa:	6002      	str	r2, [r0, #0]
  2f69fc:	4a08      	ldr	r2, [pc, #32]	(2f6a20 <_ZN13ScriptCommandIN4Data13CineExplosionEED0Ev+0x34>)
  2f69fe:	589a      	ldr	r2, [r3, r2]
  2f6a00:	3208      	adds	r2, #8
  2f6a02:	6082      	str	r2, [r0, #8]
  2f6a04:	6940      	ldr	r0, [r0, #20]
  2f6a06:	2800      	cmp	r0, #0
  2f6a08:	d001      	beq.n	2f6a0e <_ZN13ScriptCommandIN4Data13CineExplosionEED0Ev+0x22>
  2f6a0a:	f78a fd05 	bl	281418 <_ZdaPv>
  2f6a0e:	1c20      	adds	r0, r4, #0
  2f6a10:	f78a fd08 	bl	281424 <_ZdlPv>
  2f6a14:	1c20      	adds	r0, r4, #0
  2f6a16:	bd10      	pop	{r4, pc}
  2f6a18:	0037d190 	.word	0x0037d190
  2f6a1c:	00001b60 	.word	0x00001b60
  2f6a20:	00001868 	.word	0x00001868
