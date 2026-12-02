/* _ZN4Data13VehicleBounce8finalizeEv
 * Data::VehicleBounce::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69398
 * Address: 0x002ebd95  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleBounce
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69398
 * Status: analysis listing
 */

002ebd94 <_ZN4Data13VehicleBounce8finalizeEv>:
  2ebd94:	b510      	push	{r4, lr}
  2ebd96:	1c04      	adds	r4, r0, #0
  2ebd98:	6940      	ldr	r0, [r0, #20]
  2ebd9a:	2800      	cmp	r0, #0
  2ebd9c:	d004      	beq.n	2ebda8 <_ZN4Data13VehicleBounce8finalizeEv+0x14>
  2ebd9e:	f795 fb3b 	bl	281418 <_ZdaPv>
  2ebda2:	2300      	movs	r3, #0
  2ebda4:	6163      	str	r3, [r4, #20]
  2ebda6:	6123      	str	r3, [r4, #16]
  2ebda8:	bd10      	pop	{r4, pc}
