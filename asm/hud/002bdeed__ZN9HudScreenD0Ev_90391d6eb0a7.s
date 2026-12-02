/* _ZN9HudScreenD0Ev
 * HudScreen::~HudScreen()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54347
 * Address: 0x002bdeed  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:HudScreen; source-marker subsystem differs:ui
 * Source file candidate: Screen.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54347
 * Status: analysis listing
 */

002bdeec <_ZN9HudScreenD0Ev>:
  2bdeec:	b510      	push	{r4, lr}
  2bdeee:	1c04      	adds	r4, r0, #0
  2bdef0:	f7ff ffdc 	bl	2bdeac <_ZN9HudScreenD1Ev>
  2bdef4:	1c20      	adds	r0, r4, #0
  2bdef6:	f7c3 fa95 	bl	281424 <_ZdlPv>
  2bdefa:	1c20      	adds	r0, r4, #0
  2bdefc:	bd10      	pop	{r4, pc}
