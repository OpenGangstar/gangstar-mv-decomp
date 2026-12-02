/* _ZN4Data18VehicleChasePlayer8finalizeEv
 * Data::VehicleChasePlayer::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 49012
 * Address: 0x002ebd15  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleChasePlayer
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 49012
 * Status: analysis listing
 */

002ebd14 <_ZN4Data18VehicleChasePlayer8finalizeEv>:
  2ebd14:	b510      	push	{r4, lr}
  2ebd16:	1c04      	adds	r4, r0, #0
  2ebd18:	68c0      	ldr	r0, [r0, #12]
  2ebd1a:	2800      	cmp	r0, #0
  2ebd1c:	d004      	beq.n	2ebd28 <_ZN4Data18VehicleChasePlayer8finalizeEv+0x14>
  2ebd1e:	f795 fb7b 	bl	281418 <_ZdaPv>
  2ebd22:	2300      	movs	r3, #0
  2ebd24:	60e3      	str	r3, [r4, #12]
  2ebd26:	60a3      	str	r3, [r4, #8]
  2ebd28:	6960      	ldr	r0, [r4, #20]
  2ebd2a:	2800      	cmp	r0, #0
  2ebd2c:	d004      	beq.n	2ebd38 <_ZN4Data18VehicleChasePlayer8finalizeEv+0x24>
  2ebd2e:	f795 fb73 	bl	281418 <_ZdaPv>
  2ebd32:	2300      	movs	r3, #0
  2ebd34:	6163      	str	r3, [r4, #20]
  2ebd36:	6123      	str	r3, [r4, #16]
  2ebd38:	bd10      	pop	{r4, pc}
