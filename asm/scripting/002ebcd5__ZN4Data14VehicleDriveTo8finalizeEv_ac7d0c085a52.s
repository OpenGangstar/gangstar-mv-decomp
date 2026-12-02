/* _ZN4Data14VehicleDriveTo8finalizeEv
 * Data::VehicleDriveTo::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62604
 * Address: 0x002ebcd5  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::VehicleDriveTo
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62604
 * Status: analysis listing
 */

002ebcd4 <_ZN4Data14VehicleDriveTo8finalizeEv>:
  2ebcd4:	b510      	push	{r4, lr}
  2ebcd6:	1c04      	adds	r4, r0, #0
  2ebcd8:	68c0      	ldr	r0, [r0, #12]
  2ebcda:	2800      	cmp	r0, #0
  2ebcdc:	d004      	beq.n	2ebce8 <_ZN4Data14VehicleDriveTo8finalizeEv+0x14>
  2ebcde:	f795 fb9b 	bl	281418 <_ZdaPv>
  2ebce2:	2300      	movs	r3, #0
  2ebce4:	60e3      	str	r3, [r4, #12]
  2ebce6:	60a3      	str	r3, [r4, #8]
  2ebce8:	69a0      	ldr	r0, [r4, #24]
  2ebcea:	2800      	cmp	r0, #0
  2ebcec:	d004      	beq.n	2ebcf8 <_ZN4Data14VehicleDriveTo8finalizeEv+0x24>
  2ebcee:	f795 fb93 	bl	281418 <_ZdaPv>
  2ebcf2:	2300      	movs	r3, #0
  2ebcf4:	61a3      	str	r3, [r4, #24]
  2ebcf6:	6163      	str	r3, [r4, #20]
  2ebcf8:	bd10      	pop	{r4, pc}
