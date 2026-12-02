/* _ZN4Data15VehicleSetSpeed8finalizeEv
 * Data::VehicleSetSpeed::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57493
 * Address: 0x002ebcfd  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleSetSpeed
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57493
 * Status: analysis listing
 */

002ebcfc <_ZN4Data15VehicleSetSpeed8finalizeEv>:
  2ebcfc:	b510      	push	{r4, lr}
  2ebcfe:	1c04      	adds	r4, r0, #0
  2ebd00:	6900      	ldr	r0, [r0, #16]
  2ebd02:	2800      	cmp	r0, #0
  2ebd04:	d004      	beq.n	2ebd10 <_ZN4Data15VehicleSetSpeed8finalizeEv+0x14>
  2ebd06:	f795 fb87 	bl	281418 <_ZdaPv>
  2ebd0a:	2300      	movs	r3, #0
  2ebd0c:	6123      	str	r3, [r4, #16]
  2ebd0e:	60e3      	str	r3, [r4, #12]
  2ebd10:	bd10      	pop	{r4, pc}
