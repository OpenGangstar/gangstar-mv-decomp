/* _ZNK12SoundManager10canUseIPodEv
 * SoundManager::canUseIPod() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 61656
 * Address: 0x0036e2b5  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 61656
 * Status: analysis listing
 */

0036e2b4 <_ZNK12SoundManager10canUseIPodEv>:
  36e2b4:	4b02      	ldr	r3, [pc, #8]	(36e2c0 <_ZNK12SoundManager10canUseIPodEv+0xc>)
  36e2b6:	4a03      	ldr	r2, [pc, #12]	(36e2c4 <_ZNK12SoundManager10canUseIPodEv+0x10>)
  36e2b8:	447b      	add	r3, pc
  36e2ba:	589b      	ldr	r3, [r3, r2]
  36e2bc:	7818      	ldrb	r0, [r3, #0]
  36e2be:	4770      	bx	lr
  36e2c0:	003058cc 	.word	0x003058cc
  36e2c4:	00000a90 	.word	0x00000a90
