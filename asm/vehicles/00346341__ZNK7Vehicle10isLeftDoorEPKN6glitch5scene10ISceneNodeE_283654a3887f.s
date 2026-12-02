/* _ZNK7Vehicle10isLeftDoorEPKN6glitch5scene10ISceneNodeE
 * Vehicle::isLeftDoor(glitch::scene::ISceneNode const*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54992
 * Address: 0x00346341  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54992
 * Status: analysis listing
 */

00346340 <_ZNK7Vehicle10isLeftDoorEPKN6glitch5scene10ISceneNodeE>:
  346340:	23a8      	movs	r3, #168
  346342:	005b      	lsls	r3, r3, #1
  346344:	58c0      	ldr	r0, [r0, r3]
  346346:	1a40      	subs	r0, r0, r1
  346348:	4243      	negs	r3, r0
  34634a:	4158      	adcs	r0, r3
  34634c:	4770      	bx	lr
