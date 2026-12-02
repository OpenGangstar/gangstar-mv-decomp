/* _ZN15CControlManager9setTargetEP11LevelObject
 * CControlManager::setTarget(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57667
 * Address: 0x002c1149  Size: 0x10
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57667
 * Status: analysis listing
 */

002c1148 <_ZN15CControlManager9setTargetEP11LevelObject>:
  2c1148:	b510      	push	{r4, lr}
  2c114a:	6800      	ldr	r0, [r0, #0]
  2c114c:	2800      	cmp	r0, #0
  2c114e:	d002      	beq.n	2c1156 <_ZN15CControlManager9setTargetEP11LevelObject+0xe>
  2c1150:	6803      	ldr	r3, [r0, #0]
  2c1152:	6a5b      	ldr	r3, [r3, #36]
  2c1154:	4798      	blx	r3
  2c1156:	bd10      	pop	{r4, pc}
