/* _ZNK12SoundManager11getPlaylistEv
 * SoundManager::getPlaylist() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61571
 * Address: 0x0036e2cd  Size: 0x8
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61571
 * Status: analysis listing
 */

0036e2cc <_ZNK12SoundManager11getPlaylistEv>:
  36e2cc:	238e      	movs	r3, #142
  36e2ce:	009b      	lsls	r3, r3, #2
  36e2d0:	58c0      	ldr	r0, [r0, r3]
  36e2d2:	4770      	bx	lr
