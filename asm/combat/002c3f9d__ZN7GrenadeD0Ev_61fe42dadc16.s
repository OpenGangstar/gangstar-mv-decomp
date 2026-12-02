/* _ZN7GrenadeD0Ev
 * Grenade::~Grenade()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67838
 * Address: 0x002c3f9d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Grenade
 * Source file candidate: Grenade.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67838
 * Status: analysis listing
 */

002c3f9c <_ZN7GrenadeD0Ev>:
  2c3f9c:	b510      	push	{r4, lr}
  2c3f9e:	1c04      	adds	r4, r0, #0
  2c3fa0:	f7ff ffba 	bl	2c3f18 <_ZN7GrenadeD1Ev>
  2c3fa4:	1c20      	adds	r0, r4, #0
  2c3fa6:	f7bd fa3d 	bl	281424 <_ZdlPv>
  2c3faa:	1c20      	adds	r0, r4, #0
  2c3fac:	bd10      	pop	{r4, pc}
