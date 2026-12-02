/* _ZN7Grenade11setLauncherEP9Character
 * Grenade::setLauncher(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72304
 * Address: 0x002c3cf9  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72304
 * Status: analysis listing
 */

002c3cf8 <_ZN7Grenade11setLauncherEP9Character>:
  2c3cf8:	b510      	push	{r4, lr}
  2c3cfa:	6341      	str	r1, [r0, #52]
  2c3cfc:	6989      	ldr	r1, [r1, #24]
  2c3cfe:	6980      	ldr	r0, [r0, #24]
  2c3d00:	2200      	movs	r2, #0
  2c3d02:	2300      	movs	r3, #0
  2c3d04:	f7e9 fbdc 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  2c3d08:	bd10      	pop	{r4, pc}
