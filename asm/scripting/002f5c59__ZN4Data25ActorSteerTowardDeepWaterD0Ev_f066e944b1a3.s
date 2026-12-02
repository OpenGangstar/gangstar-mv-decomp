/* _ZN4Data25ActorSteerTowardDeepWaterD0Ev
 * Data::ActorSteerTowardDeepWater::~ActorSteerTowardDeepWater()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60727
 * Address: 0x002f5c59  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSteerTowardDeepWater
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60727
 * Status: analysis listing
 */

002f5c58 <_ZN4Data25ActorSteerTowardDeepWaterD0Ev>:
  2f5c58:	b510      	push	{r4, lr}
  2f5c5a:	4b08      	ldr	r3, [pc, #32]	(2f5c7c <_ZN4Data25ActorSteerTowardDeepWaterD0Ev+0x24>)
  2f5c5c:	4a08      	ldr	r2, [pc, #32]	(2f5c80 <_ZN4Data25ActorSteerTowardDeepWaterD0Ev+0x28>)
  2f5c5e:	1c04      	adds	r4, r0, #0
  2f5c60:	447b      	add	r3, pc
  2f5c62:	589a      	ldr	r2, [r3, r2]
  2f5c64:	3208      	adds	r2, #8
  2f5c66:	6002      	str	r2, [r0, #0]
  2f5c68:	68c0      	ldr	r0, [r0, #12]
  2f5c6a:	2800      	cmp	r0, #0
  2f5c6c:	d001      	beq.n	2f5c72 <_ZN4Data25ActorSteerTowardDeepWaterD0Ev+0x1a>
  2f5c6e:	f78b fbd3 	bl	281418 <_ZdaPv>
  2f5c72:	1c20      	adds	r0, r4, #0
  2f5c74:	f78b fbd6 	bl	281424 <_ZdlPv>
  2f5c78:	1c20      	adds	r0, r4, #0
  2f5c7a:	bd10      	pop	{r4, pc}
  2f5c7c:	0037df24 	.word	0x0037df24
  2f5c80:	00002edc 	.word	0x00002edc
