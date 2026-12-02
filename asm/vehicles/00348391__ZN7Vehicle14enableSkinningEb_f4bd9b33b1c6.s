/* _ZN7Vehicle14enableSkinningEb
 * Vehicle::enableSkinning(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50994
 * Address: 0x00348391  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50994
 * Status: analysis listing
 */

00348390 <_ZN7Vehicle14enableSkinningEb>:
  348390:	b510      	push	{r4, lr}
  348392:	23b0      	movs	r3, #176
  348394:	005b      	lsls	r3, r3, #1
  348396:	58c0      	ldr	r0, [r0, r3]
  348398:	2800      	cmp	r0, #0
  34839a:	d002      	beq.n	3483a2 <_ZN7Vehicle14enableSkinningEb+0x12>
  34839c:	2101      	movs	r1, #1
  34839e:	f153 fc87 	bl	49bcb0 <_ZN6glitch7collada21CSkinnedMeshSceneNode20setIsSkinningEnabledEb>
  3483a2:	bd10      	pop	{r4, pc}
