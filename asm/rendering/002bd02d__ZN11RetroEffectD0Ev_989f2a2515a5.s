/* _ZN11RetroEffectD0Ev
 * RetroEffect::~RetroEffect()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46119
 * Address: 0x002bd02d  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RetroEffect
 * Source file candidate: RetroEffect.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46119
 * Status: analysis listing
 */

002bd02c <_ZN11RetroEffectD0Ev>:
  2bd02c:	b510      	push	{r4, lr}
  2bd02e:	1c04      	adds	r4, r0, #0
  2bd030:	f7ff ffd8 	bl	2bcfe4 <_ZN11RetroEffectD1Ev>
  2bd034:	1c20      	adds	r0, r4, #0
  2bd036:	f7c4 f9f5 	bl	281424 <_ZdlPv>
  2bd03a:	1c20      	adds	r0, r4, #0
  2bd03c:	bd10      	pop	{r4, pc}
