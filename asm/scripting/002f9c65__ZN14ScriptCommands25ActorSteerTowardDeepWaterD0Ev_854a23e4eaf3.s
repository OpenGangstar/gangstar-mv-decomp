/* _ZN14ScriptCommands25ActorSteerTowardDeepWaterD0Ev
 * ScriptCommands::ActorSteerTowardDeepWater::~ActorSteerTowardDeepWater()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70849
 * Address: 0x002f9c65  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70849
 * Status: analysis listing
 */

002f9c64 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD0Ev>:
  2f9c64:	b510      	push	{r4, lr}
  2f9c66:	4b0a      	ldr	r3, [pc, #40]	(2f9c90 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD0Ev+0x2c>)
  2f9c68:	4a0a      	ldr	r2, [pc, #40]	(2f9c94 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD0Ev+0x30>)
  2f9c6a:	1c04      	adds	r4, r0, #0
  2f9c6c:	447b      	add	r3, pc
  2f9c6e:	589a      	ldr	r2, [r3, r2]
  2f9c70:	3208      	adds	r2, #8
  2f9c72:	6002      	str	r2, [r0, #0]
  2f9c74:	4a08      	ldr	r2, [pc, #32]	(2f9c98 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD0Ev+0x34>)
  2f9c76:	589a      	ldr	r2, [r3, r2]
  2f9c78:	3208      	adds	r2, #8
  2f9c7a:	6082      	str	r2, [r0, #8]
  2f9c7c:	6940      	ldr	r0, [r0, #20]
  2f9c7e:	2800      	cmp	r0, #0
  2f9c80:	d001      	beq.n	2f9c86 <_ZN14ScriptCommands25ActorSteerTowardDeepWaterD0Ev+0x22>
  2f9c82:	f787 fbc9 	bl	281418 <_ZdaPv>
  2f9c86:	1c20      	adds	r0, r4, #0
  2f9c88:	f787 fbcc 	bl	281424 <_ZdlPv>
  2f9c8c:	1c20      	adds	r0, r4, #0
  2f9c8e:	bd10      	pop	{r4, pc}
  2f9c90:	00379f18 	.word	0x00379f18
  2f9c94:	00000a60 	.word	0x00000a60
  2f9c98:	00002edc 	.word	0x00002edc
