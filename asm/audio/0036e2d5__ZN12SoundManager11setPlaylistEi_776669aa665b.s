/* _ZN12SoundManager11setPlaylistEi
 * SoundManager::setPlaylist(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46186
 * Address: 0x0036e2d5  Size: 0x32
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46186
 * Status: analysis listing
 */

0036e2d4 <_ZN12SoundManager11setPlaylistEi>:
  36e2d4:	b510      	push	{r4, lr}
  36e2d6:	1c4b      	adds	r3, r1, #1
  36e2d8:	db09      	blt.n	36e2ee <_ZN12SoundManager11setPlaylistEi+0x1a>
  36e2da:	238c      	movs	r3, #140
  36e2dc:	009b      	lsls	r3, r3, #2
  36e2de:	58c4      	ldr	r4, [r0, r3]
  36e2e0:	2220      	movs	r2, #32
  36e2e2:	4322      	orrs	r2, r4
  36e2e4:	50c2      	str	r2, [r0, r3]
  36e2e6:	238e      	movs	r3, #142
  36e2e8:	009b      	lsls	r3, r3, #2
  36e2ea:	50c1      	str	r1, [r0, r3]
  36e2ec:	bd10      	pop	{r4, pc}
  36e2ee:	238c      	movs	r3, #140
  36e2f0:	009b      	lsls	r3, r3, #2
  36e2f2:	58c2      	ldr	r2, [r0, r3]
  36e2f4:	2120      	movs	r1, #32
  36e2f6:	438a      	bics	r2, r1
  36e2f8:	50c2      	str	r2, [r0, r3]
  36e2fa:	238e      	movs	r3, #142
  36e2fc:	2202      	movs	r2, #2
  36e2fe:	009b      	lsls	r3, r3, #2
  36e300:	4252      	negs	r2, r2
  36e302:	50c2      	str	r2, [r0, r3]
  36e304:	e7f2      	b.n	36e2ec <_ZN12SoundManager11setPlaylistEi+0x18>
