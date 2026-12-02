/* _ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle5setupEv
 * ScriptCommands::SystemPreventSpawnInFrontOfVehicle::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55609
 * Address: 0x002f214d  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55609
 * Status: analysis listing
 */

002f214c <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle5setupEv>:
  2f214c:	b510      	push	{r4, lr}
  2f214e:	1c04      	adds	r4, r0, #0
  2f2150:	69a1      	ldr	r1, [r4, #24]
  2f2152:	6840      	ldr	r0, [r0, #4]
  2f2154:	f7f5 fe90 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f2158:	7c23      	ldrb	r3, [r4, #16]
  2f215a:	2b00      	cmp	r3, #0
  2f215c:	d100      	bne.n	2f2160 <_ZN14ScriptCommands34SystemPreventSpawnInFrontOfVehicle5setupEv+0x14>
  2f215e:	2000      	movs	r0, #0
  2f2160:	f03a f972 	bl	32c448 <_ZN9SpawnZone16SetChasedVehicleEP7Vehicle>
  2f2164:	bd10      	pop	{r4, pc}
