/* _ZN7Molotov11setLauncherEP9Character
 * Molotov::setLauncher(Character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62758
 * Address: 0x002c4591  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Molotov
 * Source file candidate: Molotov.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62758
 * Status: analysis listing
 */

002c4590 <_ZN7Molotov11setLauncherEP9Character>:
  2c4590:	b510      	push	{r4, lr}
  2c4592:	6341      	str	r1, [r0, #52]
  2c4594:	6989      	ldr	r1, [r1, #24]
  2c4596:	6980      	ldr	r0, [r0, #24]
  2c4598:	2200      	movs	r2, #0
  2c459a:	2300      	movs	r3, #0
  2c459c:	f7e8 ff90 	bl	2ad4c0 <_ZN16PhysicAttributes13SetPhysicInfoERKS_ii>
  2c45a0:	bd10      	pop	{r4, pc}
