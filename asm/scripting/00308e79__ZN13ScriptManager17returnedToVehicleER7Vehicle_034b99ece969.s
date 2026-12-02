/* _ZN13ScriptManager17returnedToVehicleER7Vehicle
 * ScriptManager::returnedToVehicle(Vehicle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70350
 * Address: 0x00308e79  Size: 0x2e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70350
 * Status: analysis listing
 */

00308e78 <_ZN13ScriptManager17returnedToVehicleER7Vehicle>:
  308e78:	b570      	push	{r4, r5, r6, lr}
  308e7a:	1c0c      	adds	r4, r1, #0
  308e7c:	f7c4 ff6c 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  308e80:	1c05      	adds	r5, r0, #0
  308e82:	f7ff ff81 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  308e86:	2200      	movs	r2, #0
  308e88:	6841      	ldr	r1, [r0, #4]
  308e8a:	1c28      	adds	r0, r5, #0
  308e8c:	f7c5 f880 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  308e90:	2101      	movs	r1, #1
  308e92:	1c20      	adds	r0, r4, #0
  308e94:	4249      	negs	r1, r1
  308e96:	f798 ff1b 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  308e9a:	1c20      	adds	r0, r4, #0
  308e9c:	2100      	movs	r1, #0
  308e9e:	2201      	movs	r2, #1
  308ea0:	f7ad fd4c 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  308ea4:	bd70      	pop	{r4, r5, r6, pc}
