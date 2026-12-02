/* _ZN14ScriptCommands13CineExplosionD1Ev
 * ScriptCommands::CineExplosion::~CineExplosion()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48954
 * Address: 0x002efe69  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48954
 * Status: analysis listing
 */

002efe68 <_ZN14ScriptCommands13CineExplosionD1Ev>:
  2efe68:	b510      	push	{r4, lr}
  2efe6a:	4b09      	ldr	r3, [pc, #36]	(2efe90 <_ZN14ScriptCommands13CineExplosionD1Ev+0x28>)
  2efe6c:	4a09      	ldr	r2, [pc, #36]	(2efe94 <_ZN14ScriptCommands13CineExplosionD1Ev+0x2c>)
  2efe6e:	1c04      	adds	r4, r0, #0
  2efe70:	447b      	add	r3, pc
  2efe72:	589a      	ldr	r2, [r3, r2]
  2efe74:	3208      	adds	r2, #8
  2efe76:	6002      	str	r2, [r0, #0]
  2efe78:	4a07      	ldr	r2, [pc, #28]	(2efe98 <_ZN14ScriptCommands13CineExplosionD1Ev+0x30>)
  2efe7a:	589a      	ldr	r2, [r3, r2]
  2efe7c:	3208      	adds	r2, #8
  2efe7e:	6082      	str	r2, [r0, #8]
  2efe80:	6940      	ldr	r0, [r0, #20]
  2efe82:	2800      	cmp	r0, #0
  2efe84:	d001      	beq.n	2efe8a <_ZN14ScriptCommands13CineExplosionD1Ev+0x22>
  2efe86:	f791 fac7 	bl	281418 <_ZdaPv>
  2efe8a:	1c20      	adds	r0, r4, #0
  2efe8c:	bd10      	pop	{r4, pc}
  2efe8e:	46c0      	nop			(mov r8, r8)
  2efe90:	00383d14 	.word	0x00383d14
  2efe94:	00001b60 	.word	0x00001b60
  2efe98:	00001868 	.word	0x00001868
