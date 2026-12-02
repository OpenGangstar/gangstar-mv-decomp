/* _ZN9HealthBarD0Ev
 * HealthBar::~HealthBar()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52060
 * Address: 0x002ba3c1  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HealthBar
 * Source file candidate: HealthBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52060
 * Status: analysis listing
 */

002ba3c0 <_ZN9HealthBarD0Ev>:
  2ba3c0:	b510      	push	{r4, lr}
  2ba3c2:	1c04      	adds	r4, r0, #0
  2ba3c4:	f7ff ffdc 	bl	2ba380 <_ZN9HealthBarD1Ev>
  2ba3c8:	1c20      	adds	r0, r4, #0
  2ba3ca:	f7c7 f82b 	bl	281424 <_ZdlPv>
  2ba3ce:	1c20      	adds	r0, r4, #0
  2ba3d0:	bd10      	pop	{r4, pc}
