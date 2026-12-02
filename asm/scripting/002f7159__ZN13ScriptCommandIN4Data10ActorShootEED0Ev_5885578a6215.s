/* _ZN13ScriptCommandIN4Data10ActorShootEED0Ev
 * ScriptCommand<Data::ActorShoot>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54603
 * Address: 0x002f7159  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54603
 * Status: analysis listing
 */

002f7158 <_ZN13ScriptCommandIN4Data10ActorShootEED0Ev>:
  2f7158:	b510      	push	{r4, lr}
  2f715a:	4b0a      	ldr	r3, [pc, #40]	(2f7184 <_ZN13ScriptCommandIN4Data10ActorShootEED0Ev+0x2c>)
  2f715c:	4a0a      	ldr	r2, [pc, #40]	(2f7188 <_ZN13ScriptCommandIN4Data10ActorShootEED0Ev+0x30>)
  2f715e:	1c04      	adds	r4, r0, #0
  2f7160:	447b      	add	r3, pc
  2f7162:	589a      	ldr	r2, [r3, r2]
  2f7164:	3208      	adds	r2, #8
  2f7166:	6002      	str	r2, [r0, #0]
  2f7168:	4a08      	ldr	r2, [pc, #32]	(2f718c <_ZN13ScriptCommandIN4Data10ActorShootEED0Ev+0x34>)
  2f716a:	589a      	ldr	r2, [r3, r2]
  2f716c:	3208      	adds	r2, #8
  2f716e:	6082      	str	r2, [r0, #8]
  2f7170:	6940      	ldr	r0, [r0, #20]
  2f7172:	2800      	cmp	r0, #0
  2f7174:	d001      	beq.n	2f717a <_ZN13ScriptCommandIN4Data10ActorShootEED0Ev+0x22>
  2f7176:	f78a f94f 	bl	281418 <_ZdaPv>
  2f717a:	1c20      	adds	r0, r4, #0
  2f717c:	f78a f952 	bl	281424 <_ZdlPv>
  2f7180:	1c20      	adds	r0, r4, #0
  2f7182:	bd10      	pop	{r4, pc}
  2f7184:	0037ca24 	.word	0x0037ca24
  2f7188:	000029b0 	.word	0x000029b0
  2f718c:	000024b0 	.word	0x000024b0
