/* _ZN13ScriptCommandIN4Data14ActorSneakFromEED0Ev
 * ScriptCommand<Data::ActorSneakFrom>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56383
 * Address: 0x002f7d85  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56383
 * Status: analysis listing
 */

002f7d84 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED0Ev>:
  2f7d84:	b510      	push	{r4, lr}
  2f7d86:	4b0a      	ldr	r3, [pc, #40]	(2f7db0 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED0Ev+0x2c>)
  2f7d88:	4a0a      	ldr	r2, [pc, #40]	(2f7db4 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED0Ev+0x30>)
  2f7d8a:	1c04      	adds	r4, r0, #0
  2f7d8c:	447b      	add	r3, pc
  2f7d8e:	589a      	ldr	r2, [r3, r2]
  2f7d90:	3208      	adds	r2, #8
  2f7d92:	6002      	str	r2, [r0, #0]
  2f7d94:	4a08      	ldr	r2, [pc, #32]	(2f7db8 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED0Ev+0x34>)
  2f7d96:	589a      	ldr	r2, [r3, r2]
  2f7d98:	3208      	adds	r2, #8
  2f7d9a:	6082      	str	r2, [r0, #8]
  2f7d9c:	6980      	ldr	r0, [r0, #24]
  2f7d9e:	2800      	cmp	r0, #0
  2f7da0:	d001      	beq.n	2f7da6 <_ZN13ScriptCommandIN4Data14ActorSneakFromEED0Ev+0x22>
  2f7da2:	f789 fb39 	bl	281418 <_ZdaPv>
  2f7da6:	1c20      	adds	r0, r4, #0
  2f7da8:	f789 fb3c 	bl	281424 <_ZdlPv>
  2f7dac:	1c20      	adds	r0, r4, #0
  2f7dae:	bd10      	pop	{r4, pc}
  2f7db0:	0037bdf8 	.word	0x0037bdf8
  2f7db4:	00003080 	.word	0x00003080
  2f7db8:	00002130 	.word	0x00002130
