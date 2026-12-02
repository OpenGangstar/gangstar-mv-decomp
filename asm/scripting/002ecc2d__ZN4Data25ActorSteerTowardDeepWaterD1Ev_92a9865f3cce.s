/* _ZN4Data25ActorSteerTowardDeepWaterD1Ev
 * Data::ActorSteerTowardDeepWater::~ActorSteerTowardDeepWater()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55560
 * Address: 0x002ecc2d  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::ActorSteerTowardDeepWater
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55560
 * Status: analysis listing
 */

002ecc2c <_ZN4Data25ActorSteerTowardDeepWaterD1Ev>:
  2ecc2c:	b510      	push	{r4, lr}
  2ecc2e:	4b07      	ldr	r3, [pc, #28]	(2ecc4c <_ZN4Data25ActorSteerTowardDeepWaterD1Ev+0x20>)
  2ecc30:	4a07      	ldr	r2, [pc, #28]	(2ecc50 <_ZN4Data25ActorSteerTowardDeepWaterD1Ev+0x24>)
  2ecc32:	1c04      	adds	r4, r0, #0
  2ecc34:	447b      	add	r3, pc
  2ecc36:	589a      	ldr	r2, [r3, r2]
  2ecc38:	3208      	adds	r2, #8
  2ecc3a:	6002      	str	r2, [r0, #0]
  2ecc3c:	68c0      	ldr	r0, [r0, #12]
  2ecc3e:	2800      	cmp	r0, #0
  2ecc40:	d001      	beq.n	2ecc46 <_ZN4Data25ActorSteerTowardDeepWaterD1Ev+0x1a>
  2ecc42:	f794 fbe9 	bl	281418 <_ZdaPv>
  2ecc46:	1c20      	adds	r0, r4, #0
  2ecc48:	bd10      	pop	{r4, pc}
  2ecc4a:	46c0      	nop			(mov r8, r8)
  2ecc4c:	00386f50 	.word	0x00386f50
  2ecc50:	00002edc 	.word	0x00002edc
