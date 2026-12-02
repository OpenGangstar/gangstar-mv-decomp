/* _ZN6Rocket11setLauncherEP9Character
 * Rocket::setLauncher(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61608
 * Address: 0x002c4f11  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Rocket
 * Source file candidate: Rocket.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61608
 * Status: analysis listing
 */

002c4f10 <_ZN6Rocket11setLauncherEP9Character>:
  2c4f10:	b510      	push	{r4, lr}
  2c4f12:	6341      	str	r1, [r0, #52]
  2c4f14:	6989      	ldr	r1, [r1, #24]
  2c4f16:	6980      	ldr	r0, [r0, #24]
  2c4f18:	2200      	movs	r2, #0
  2c4f1a:	2300      	movs	r3, #0
  2c4f1c:	f7e8 fad0 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  2c4f20:	bd10      	pop	{r4, pc}
