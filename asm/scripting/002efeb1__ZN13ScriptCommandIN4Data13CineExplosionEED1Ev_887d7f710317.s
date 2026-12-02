/* _ZN13ScriptCommandIN4Data13CineExplosionEED1Ev
 * ScriptCommand<Data::CineExplosion>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67711
 * Address: 0x002efeb1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67711
 * Status: analysis listing
 */

002efeb0 <_ZN13ScriptCommandIN4Data13CineExplosionEED1Ev>:
  2efeb0:	b510      	push	{r4, lr}
  2efeb2:	4b09      	ldr	r3, [pc, #36]	(2efed8 <_ZN13ScriptCommandIN4Data13CineExplosionEED1Ev+0x28>)
  2efeb4:	4a09      	ldr	r2, [pc, #36]	(2efedc <_ZN13ScriptCommandIN4Data13CineExplosionEED1Ev+0x2c>)
  2efeb6:	1c04      	adds	r4, r0, #0
  2efeb8:	447b      	add	r3, pc
  2efeba:	589a      	ldr	r2, [r3, r2]
  2efebc:	3208      	adds	r2, #8
  2efebe:	6002      	str	r2, [r0, #0]
  2efec0:	4a07      	ldr	r2, [pc, #28]	(2efee0 <_ZN13ScriptCommandIN4Data13CineExplosionEED1Ev+0x30>)
  2efec2:	589a      	ldr	r2, [r3, r2]
  2efec4:	3208      	adds	r2, #8
  2efec6:	6082      	str	r2, [r0, #8]
  2efec8:	6940      	ldr	r0, [r0, #20]
  2efeca:	2800      	cmp	r0, #0
  2efecc:	d001      	beq.n	2efed2 <_ZN13ScriptCommandIN4Data13CineExplosionEED1Ev+0x22>
  2efece:	f791 faa3 	bl	281418 <_ZdaPv>
  2efed2:	1c20      	adds	r0, r4, #0
  2efed4:	bd10      	pop	{r4, pc}
  2efed6:	46c0      	nop			(mov r8, r8)
  2efed8:	00383ccc 	.word	0x00383ccc
  2efedc:	00001b60 	.word	0x00001b60
  2efee0:	00001868 	.word	0x00001868
