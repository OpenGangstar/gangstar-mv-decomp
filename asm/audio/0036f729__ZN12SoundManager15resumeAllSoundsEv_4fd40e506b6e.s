/* _ZN12SoundManager15resumeAllSoundsEv
 * SoundManager::resumeAllSounds()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52362
 * Address: 0x0036f729  Size: 0x12
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52362
 * Status: analysis listing
 */

0036f728 <_ZN12SoundManager15resumeAllSoundsEv>:
  36f728:	b510      	push	{r4, lr}
  36f72a:	1c04      	adds	r4, r0, #0
  36f72c:	f004 fd5c 	bl	3741e8 <nativeResumeAllSounds>
  36f730:	238f      	movs	r3, #143
  36f732:	009b      	lsls	r3, r3, #2
  36f734:	2200      	movs	r2, #0
  36f736:	54e2      	strb	r2, [r4, r3]
  36f738:	bd10      	pop	{r4, pc}
