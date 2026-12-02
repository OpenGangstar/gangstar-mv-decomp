/* _ZN4BoatD0Ev
 * Boat::~Boat()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52517
 * Address: 0x00336bbd  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Boat
 * Source file candidate: Boat.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52517
 * Status: analysis listing
 */

00336bbc <_ZN4BoatD0Ev>:
  336bbc:	b510      	push	{r4, lr}
  336bbe:	1c04      	adds	r4, r0, #0
  336bc0:	f7ff ffe8 	bl	336b94 <_ZN4BoatD1Ev>
  336bc4:	1c20      	adds	r0, r4, #0
  336bc6:	f74a fc2d 	bl	281424 <_ZdlPv>
  336bca:	1c20      	adds	r0, r4, #0
  336bcc:	bd10      	pop	{r4, pc}
