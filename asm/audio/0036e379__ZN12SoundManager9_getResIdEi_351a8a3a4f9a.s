/* _ZN12SoundManager9_getResIdEi
 * SoundManager::_getResId(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53936
 * Address: 0x0036e379  Size: 0xa
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53936
 * Status: analysis listing
 */

0036e378 <_ZN12SoundManager9_getResIdEi>:
  36e378:	2396      	movs	r3, #150
  36e37a:	009b      	lsls	r3, r3, #2
  36e37c:	58c3      	ldr	r3, [r0, r3]
  36e37e:	18c8      	adds	r0, r1, r3
  36e380:	4770      	bx	lr
