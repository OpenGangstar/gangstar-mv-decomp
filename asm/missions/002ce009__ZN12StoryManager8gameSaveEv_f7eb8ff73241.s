/* _ZN12StoryManager8gameSaveEv
 * StoryManager::gameSave()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 58953
 * Address: 0x002ce009  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 58953
 * Status: analysis listing
 */

002ce008 <_ZN12StoryManager8gameSaveEv>:
  2ce008:	b510      	push	{r4, lr}
  2ce00a:	b082      	sub	sp, #8
  2ce00c:	4668      	mov	r0, sp
  2ce00e:	f7fd ff1b 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2ce012:	f7fd f8f3 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  2ce016:	1c01      	adds	r1, r0, #0
  2ce018:	4668      	mov	r0, sp
  2ce01a:	f7fd fb83 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  2ce01e:	4668      	mov	r0, sp
  2ce020:	f7fd fee8 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2ce024:	b002      	add	sp, #8
  2ce026:	bd10      	pop	{r4, pc}
