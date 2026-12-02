/* _ZN13ScriptCommandIN4Data10ActorRunToEED0Ev
 * ScriptCommand<Data::ActorRunTo>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51420
 * Address: 0x002f4a75  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51420
 * Status: analysis listing
 */

002f4a74 <_ZN13ScriptCommandIN4Data10ActorRunToEED0Ev>:
  2f4a74:	b510      	push	{r4, lr}
  2f4a76:	4b09      	ldr	r3, [pc, #36]	(2f4a9c <_ZN13ScriptCommandIN4Data10ActorRunToEED0Ev+0x28>)
  2f4a78:	4a09      	ldr	r2, [pc, #36]	(2f4aa0 <_ZN13ScriptCommandIN4Data10ActorRunToEED0Ev+0x2c>)
  2f4a7a:	1c04      	adds	r4, r0, #0
  2f4a7c:	447b      	add	r3, pc
  2f4a7e:	589a      	ldr	r2, [r3, r2]
  2f4a80:	1c13      	adds	r3, r2, #0
  2f4a82:	3308      	adds	r3, #8
  2f4a84:	323c      	adds	r2, #60
  2f4a86:	6003      	str	r3, [r0, #0]
  2f4a88:	6082      	str	r2, [r0, #8]
  2f4a8a:	3008      	adds	r0, #8
  2f4a8c:	f7f8 fce6 	bl	2ed45c <_ZN4Data10ActorRunToD2Ev>
  2f4a90:	1c20      	adds	r0, r4, #0
  2f4a92:	f78c fcc7 	bl	281424 <_ZdlPv>
  2f4a96:	1c20      	adds	r0, r4, #0
  2f4a98:	bd10      	pop	{r4, pc}
  2f4a9a:	46c0      	nop			(mov r8, r8)
  2f4a9c:	0037f108 	.word	0x0037f108
  2f4aa0:	00002584 	.word	0x00002584
