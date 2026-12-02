/* _ZN8RenderFX14GetSearchIndexEv
 * RenderFX::GetSearchIndex()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62315
 * Address: 0x003b4fb5  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62315
 * Status: analysis listing
 */

003b4fb4 <_ZN8RenderFX14GetSearchIndexEv>:
  3b4fb4:	b510      	push	{r4, lr}
  3b4fb6:	1c04      	adds	r4, r0, #0
  3b4fb8:	3414      	adds	r4, #20
  3b4fba:	1c01      	adds	r1, r0, #0
  3b4fbc:	1c20      	adds	r0, r4, #0
  3b4fbe:	f7ff ff0d 	bl	3b4ddc <_ZN8RenderFX11SearchIndex4InitERS_>
  3b4fc2:	1c20      	adds	r0, r4, #0
  3b4fc4:	bd10      	pop	{r4, pc}
