/* _ZN13ScriptManager15returnToVehicleER7Vehicle
 * ScriptManager::returnToVehicle(Vehicle&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61006
 * Address: 0x00308ea9  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61006
 * Status: analysis listing
 */

00308ea8 <_ZN13ScriptManager15returnToVehicleER7Vehicle>:
  308ea8:	b570      	push	{r4, r5, r6, lr}
  308eaa:	1c0c      	adds	r4, r1, #0
  308eac:	f7ff ff6c 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  308eb0:	1c05      	adds	r5, r0, #0
  308eb2:	f7c4 ff51 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  308eb6:	6840      	ldr	r0, [r0, #4]
  308eb8:	f7db fef4 	bl	2e4ca4 <_ZNK7Mission20getLastObjectiveTextEv>
  308ebc:	6068      	str	r0, [r5, #4]
  308ebe:	f7c4 ff4b 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  308ec2:	1c05      	adds	r5, r0, #0
  308ec4:	f7ff ff60 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  308ec8:	1c21      	adds	r1, r4, #0
  308eca:	f7fe fa0b 	bl	3072e4 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle>
  308ece:	2200      	movs	r2, #0
  308ed0:	1c01      	adds	r1, r0, #0
  308ed2:	1c28      	adds	r0, r5, #0
  308ed4:	f7c5 f85c 	bl	2cdf90 <_ZN12StoryManager16missionObjectiveEib>
  308ed8:	1c20      	adds	r0, r4, #0
  308eda:	2101      	movs	r1, #1
  308edc:	f798 fef8 	bl	2a1cd0 <_ZN11LevelObject13showHighlightEi>
  308ee0:	1c20      	adds	r0, r4, #0
  308ee2:	2101      	movs	r1, #1
  308ee4:	2201      	movs	r2, #1
  308ee6:	f7ad fd29 	bl	2b693c <_ZN11CHudManager16displayOnMinimapEP11LevelObjectbb>
  308eea:	bd70      	pop	{r4, r5, r6, pc}
