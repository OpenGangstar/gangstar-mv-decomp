/* _ZN4Data34SystemPreventSpawnInFrontOfVehicle8finalizeEv
 * Data::SystemPreventSpawnInFrontOfVehicle::finalize()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52510
 * Address: 0x002ec175  Size: 0x16
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: Data record is a template argument of scripting:Data::SystemPreventSpawnInFrontOfVehicle
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52510
 * Status: analysis listing
 */

002ec174 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle8finalizeEv>:
  2ec174:	b510      	push	{r4, lr}
  2ec176:	1c04      	adds	r4, r0, #0
  2ec178:	6900      	ldr	r0, [r0, #16]
  2ec17a:	2800      	cmp	r0, #0
  2ec17c:	d004      	beq.n	2ec188 <_ZN4Data34SystemPreventSpawnInFrontOfVehicle8finalizeEv+0x14>
  2ec17e:	f795 f94b 	bl	281418 <_ZdaPv>
  2ec182:	2300      	movs	r3, #0
  2ec184:	6123      	str	r3, [r4, #16]
  2ec186:	60e3      	str	r3, [r4, #12]
  2ec188:	bd10      	pop	{r4, pc}
