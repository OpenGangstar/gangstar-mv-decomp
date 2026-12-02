/* _ZN12StoryManager8gameLoadEb
 * StoryManager::gameLoad(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54918
 * Address: 0x002ce1d1  Size: 0x3a
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54918
 * Status: analysis listing
 */

002ce1d0 <_ZN12StoryManager8gameLoadEb>:
  2ce1d0:	b530      	push	{r4, r5, lr}
  2ce1d2:	b083      	sub	sp, #12
  2ce1d4:	1c0d      	adds	r5, r1, #0
  2ce1d6:	4668      	mov	r0, sp
  2ce1d8:	f7fd fe36 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  2ce1dc:	2d00      	cmp	r5, #0
  2ce1de:	d00b      	beq.n	2ce1f8 <_ZN12StoryManager8gameLoadEb+0x28>
  2ce1e0:	f7ff fdba 	bl	2cdd58 <_ZN12StoryManager11getInstanceEv>
  2ce1e4:	2201      	movs	r2, #1
  2ce1e6:	2100      	movs	r1, #0
  2ce1e8:	4252      	negs	r2, r2
  2ce1ea:	f7ff ff1d 	bl	2ce028 <_ZN12StoryManager9gameResetEbi>
  2ce1ee:	4668      	mov	r0, sp
  2ce1f0:	f7fd fe00 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  2ce1f4:	b003      	add	sp, #12
  2ce1f6:	bd30      	pop	{r4, r5, pc}
  2ce1f8:	f7fd f800 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  2ce1fc:	1c01      	adds	r1, r0, #0
  2ce1fe:	4668      	mov	r0, sp
  2ce200:	f7fd ffca 	bl	2cc198 <_ZN8SaveGame12LoadAndApplyEPKc>
  2ce204:	2800      	cmp	r0, #0
  2ce206:	d1f2      	bne.n	2ce1ee <_ZN12StoryManager8gameLoadEb+0x1e>
  2ce208:	e7ea      	b.n	2ce1e0 <_ZN12StoryManager8gameLoadEb+0x10>
