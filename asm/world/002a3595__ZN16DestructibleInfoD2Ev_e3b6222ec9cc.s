/* _ZN16DestructibleInfoD2Ev
 * DestructibleInfo::~DestructibleInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59422
 * Address: 0x002a3595  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59422
 * Status: analysis listing
 */

002a3594 <_ZN16DestructibleInfoD2Ev>:
  2a3594:	b510      	push	{r4, lr}
  2a3596:	1c04      	adds	r4, r0, #0
  2a3598:	f7ff fff4 	bl	2a3584 <_ZN16DestructibleInfo6DeinitEv>
  2a359c:	1c20      	adds	r0, r4, #0
  2a359e:	bd10      	pop	{r4, pc}
