/* _Z28VehicleExplosionAnimCallbackPN6glitch5scene19ITimelineControllerEPv
 * VehicleExplosionAnimCallback(glitch::scene::ITimelineController*, void*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56813
 * Address: 0x00347ebd  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:VehicleExplosionAnimCallback
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56813
 * Status: analysis listing
 */

00347ebc <_Z28VehicleExplosionAnimCallbackPN6glitch5scene19ITimelineControllerEPv>:
  347ebc:	b510      	push	{r4, lr}
  347ebe:	1c08      	adds	r0, r1, #0
  347ec0:	f7ff ffea 	bl	347e98 <_ZN7Vehicle13postExplosionEv>
  347ec4:	bd10      	pop	{r4, pc}
