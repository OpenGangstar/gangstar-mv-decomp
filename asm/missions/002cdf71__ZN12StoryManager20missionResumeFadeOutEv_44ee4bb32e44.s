/* _ZN12StoryManager20missionResumeFadeOutEv
 * StoryManager::missionResumeFadeOut()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66677
 * Address: 0x002cdf71  Size: 0xe
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66677
 * Status: analysis listing
 */

002cdf70 <_ZN12StoryManager20missionResumeFadeOutEv>:
  2cdf70:	b510      	push	{r4, lr}
  2cdf72:	6840      	ldr	r0, [r0, #4]
  2cdf74:	2800      	cmp	r0, #0
  2cdf76:	d001      	beq.n	2cdf7c <_ZN12StoryManager20missionResumeFadeOutEv+0xc>
  2cdf78:	f016 fef6 	bl	2e4d68 <_ZN7Mission13resumeFadeOutEv>
  2cdf7c:	bd10      	pop	{r4, pc}
