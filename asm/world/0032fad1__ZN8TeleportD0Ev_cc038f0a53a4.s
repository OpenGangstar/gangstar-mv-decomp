/* _ZN8TeleportD0Ev
 * Teleport::~Teleport()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61753
 * Address: 0x0032fad1  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:Teleport
 * Source file candidate: Teleport.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61753
 * Status: analysis listing
 */

0032fad0 <_ZN8TeleportD0Ev>:
  32fad0:	b510      	push	{r4, lr}
  32fad2:	1c04      	adds	r4, r0, #0
  32fad4:	f7ff ffd8 	bl	32fa88 <_ZN8TeleportD1Ev>
  32fad8:	1c20      	adds	r0, r4, #0
  32fada:	f751 fca3 	bl	281424 <_ZdlPv>
  32fade:	1c20      	adds	r0, r4, #0
  32fae0:	bd10      	pop	{r4, pc}
