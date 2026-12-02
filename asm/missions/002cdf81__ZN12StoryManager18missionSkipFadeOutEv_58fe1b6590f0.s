/* _ZN12StoryManager18missionSkipFadeOutEv
 * StoryManager::missionSkipFadeOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60063
 * Address: 0x002cdf81  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60063
 * Status: analysis listing
 */

002cdf80 <_ZN12StoryManager18missionSkipFadeOutEv>:
  2cdf80:	b510      	push	{r4, lr}
  2cdf82:	6840      	ldr	r0, [r0, #4]
  2cdf84:	2800      	cmp	r0, #0
  2cdf86:	d001      	beq.n	2cdf8c <_ZN12StoryManager18missionSkipFadeOutEv+0xc>
  2cdf88:	f016 feea 	bl	2e4d60 <_ZN7Mission11skipFadeOutEv>
  2cdf8c:	bd10      	pop	{r4, pc}
