/* _ZN6WeaponD0Ev
 * Weapon::~Weapon()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48750
 * Address: 0x002c777d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: combat
 * Component: unassigned
 * Attribution evidence: symbol scope:Weapon
 * Source file candidate: Weapon.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48750
 * Status: analysis listing
 */

002c777c <_ZN6WeaponD0Ev>:
  2c777c:	b510      	push	{r4, lr}
  2c777e:	1c04      	adds	r4, r0, #0
  2c7780:	f7ff ffb6 	bl	2c76f0 <_ZN6WeaponD1Ev>
  2c7784:	1c20      	adds	r0, r4, #0
  2c7786:	f7b9 fe4d 	bl	281424 <_ZdlPv>
  2c778a:	1c20      	adds	r0, r4, #0
  2c778c:	bd10      	pop	{r4, pc}
