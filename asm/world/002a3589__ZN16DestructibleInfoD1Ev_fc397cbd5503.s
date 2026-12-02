/* _ZN16DestructibleInfoD1Ev
 * DestructibleInfo::~DestructibleInfo()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54788
 * Address: 0x002a3589  Size: 0xc
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:DestructibleInfo; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54788
 * Status: analysis listing
 */

002a3588 <_ZN16DestructibleInfoD1Ev>:
  2a3588:	b510      	push	{r4, lr}
  2a358a:	1c04      	adds	r4, r0, #0
  2a358c:	f7ff fffa 	bl	2a3584 <_ZN16DestructibleInfo6DeinitEv>
  2a3590:	1c20      	adds	r0, r4, #0
  2a3592:	bd10      	pop	{r4, pc}
