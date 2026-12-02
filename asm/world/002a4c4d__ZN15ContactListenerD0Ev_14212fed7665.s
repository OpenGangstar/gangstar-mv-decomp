/* _ZN15ContactListenerD0Ev
 * ContactListener::~ContactListener()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 55540
 * Address: 0x002a4c4d  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: world
 * Component: unassigned
 * Attribution evidence: symbol scope:ContactListener; source-marker subsystem differs:characters
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 55540
 * Status: analysis listing
 */

002a4c4c <_ZN15ContactListenerD0Ev>:
  2a4c4c:	b510      	push	{r4, lr}
  2a4c4e:	4b05      	ldr	r3, [pc, #20]	(2a4c64 <_ZN15ContactListenerD0Ev+0x18>)
  2a4c50:	4a05      	ldr	r2, [pc, #20]	(2a4c68 <_ZN15ContactListenerD0Ev+0x1c>)
  2a4c52:	1c04      	adds	r4, r0, #0
  2a4c54:	447b      	add	r3, pc
  2a4c56:	589a      	ldr	r2, [r3, r2]
  2a4c58:	3208      	adds	r2, #8
  2a4c5a:	6002      	str	r2, [r0, #0]
  2a4c5c:	f7dc fbe2 	bl	281424 <_ZdlPv>
  2a4c60:	1c20      	adds	r0, r4, #0
  2a4c62:	bd10      	pop	{r4, pc}
  2a4c64:	003cef30 	.word	0x003cef30
  2a4c68:	000025d0 	.word	0x000025d0
