/* _ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED1Ev
 * ScriptCommand<Data::ActorSteerTowardDeepWater>::~ScriptCommand()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62536
 * Address: 0x002ecbf9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommand
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62536
 * Status: analysis listing
 */

002ecbf8 <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED1Ev>:
  2ecbf8:	b510      	push	{r4, lr}
  2ecbfa:	4b09      	ldr	r3, [pc, #36]	(2ecc20 <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED1Ev+0x28>)
  2ecbfc:	4a09      	ldr	r2, [pc, #36]	(2ecc24 <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED1Ev+0x2c>)
  2ecbfe:	1c04      	adds	r4, r0, #0
  2ecc00:	447b      	add	r3, pc
  2ecc02:	589a      	ldr	r2, [r3, r2]
  2ecc04:	3208      	adds	r2, #8
  2ecc06:	6002      	str	r2, [r0, #0]
  2ecc08:	4a07      	ldr	r2, [pc, #28]	(2ecc28 <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED1Ev+0x30>)
  2ecc0a:	589a      	ldr	r2, [r3, r2]
  2ecc0c:	3208      	adds	r2, #8
  2ecc0e:	6082      	str	r2, [r0, #8]
  2ecc10:	6940      	ldr	r0, [r0, #20]
  2ecc12:	2800      	cmp	r0, #0
  2ecc14:	d001      	beq.n	2ecc1a <_ZN13ScriptCommandIN4Data25ActorSteerTowardDeepWaterEED1Ev+0x22>
  2ecc16:	f794 fbff 	bl	281418 <_ZdaPv>
  2ecc1a:	1c20      	adds	r0, r4, #0
  2ecc1c:	bd10      	pop	{r4, pc}
  2ecc1e:	46c0      	nop			(mov r8, r8)
  2ecc20:	00386f84 	.word	0x00386f84
  2ecc24:	00000a60 	.word	0x00000a60
  2ecc28:	00002edc 	.word	0x00002edc
