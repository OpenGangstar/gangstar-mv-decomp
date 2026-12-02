/* _ZN12SoundManager22isSoundPlayingCallbackEii
 * SoundManager::isSoundPlayingCallback(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 52019
 * Address: 0x003701ad  Size: 0x1a
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 52019
 * Status: analysis listing
 */

003701ac <_ZN12SoundManager22isSoundPlayingCallbackEii>:
  3701ac:	b570      	push	{r4, r5, r6, lr}
  3701ae:	1c05      	adds	r5, r0, #0
  3701b0:	1c0c      	adds	r4, r1, #0
  3701b2:	2000      	movs	r0, #0
  3701b4:	2900      	cmp	r1, #0
  3701b6:	db05      	blt.n	3701c4 <_ZN12SoundManager22isSoundPlayingCallbackEii+0x18>
  3701b8:	f714 fef0 	bl	284f9c <_ZN12SoundManager11getInstanceEv>
  3701bc:	1c29      	adds	r1, r5, #0
  3701be:	1c22      	adds	r2, r4, #0
  3701c0:	f7fe fe5e 	bl	36ee80 <_ZN12SoundManager14isSoundPlayingEii>
  3701c4:	bd70      	pop	{r4, r5, r6, pc}
