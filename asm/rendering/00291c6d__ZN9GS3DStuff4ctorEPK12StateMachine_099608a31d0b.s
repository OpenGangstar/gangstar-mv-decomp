/* _ZN9GS3DStuff4ctorEPK12StateMachine
 * GS3DStuff::ctor(StateMachine const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67245
 * Address: 0x00291c6d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:GS3DStuff
 * Source file candidate: GS3DStuff.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67245
 * Status: analysis listing
 */

00291c6c <_ZN9GS3DStuff4ctorEPK12StateMachine>:
  291c6c:	b510      	push	{r4, lr}
  291c6e:	4c08      	ldr	r4, [pc, #32]	(291c90 <_ZN9GS3DStuff4ctorEPK12StateMachine+0x24>)
  291c70:	4b08      	ldr	r3, [pc, #32]	(291c94 <_ZN9GS3DStuff4ctorEPK12StateMachine+0x28>)
  291c72:	447c      	add	r4, pc
  291c74:	58e3      	ldr	r3, [r4, r3]
  291c76:	6818      	ldr	r0, [r3, #0]
  291c78:	f023 fd28 	bl	2b56cc <_ZN11CHudManager4showEv>
  291c7c:	4b06      	ldr	r3, [pc, #24]	(291c98 <_ZN9GS3DStuff4ctorEPK12StateMachine+0x2c>)
  291c7e:	58e3      	ldr	r3, [r4, r3]
  291c80:	6818      	ldr	r0, [r3, #0]
  291c82:	f0d5 fadb 	bl	36723c <_ZN15TouchScreenBase5clearEv>
  291c86:	f7f3 f9a7 	bl	284fd8 <_ZN12StateMachine11getInstanceEv>
  291c8a:	f7ff ffd7 	bl	291c3c <_ZN12StateMachine9pushStateI10GSMainMenuEEPT_v>
  291c8e:	bd10      	pop	{r4, pc}
  291c90:	003e1f12 	.word	0x003e1f12
  291c94:	000034a4 	.word	0x000034a4
  291c98:	00000554 	.word	0x00000554
