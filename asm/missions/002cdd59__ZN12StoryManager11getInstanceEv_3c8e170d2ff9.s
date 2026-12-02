/* _ZN12StoryManager11getInstanceEv
 * StoryManager::getInstance()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62969
 * Address: 0x002cdd59  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62969
 * Status: analysis listing
 */

002cdd58 <_ZN12StoryManager11getInstanceEv>:
  2cdd58:	4b02      	ldr	r3, [pc, #8]	(2cdd64 <_ZN12StoryManager11getInstanceEv+0xc>)
  2cdd5a:	4a03      	ldr	r2, [pc, #12]	(2cdd68 <_ZN12StoryManager11getInstanceEv+0x10>)
  2cdd5c:	447b      	add	r3, pc
  2cdd5e:	589b      	ldr	r3, [r3, r2]
  2cdd60:	6818      	ldr	r0, [r3, #0]
  2cdd62:	4770      	bx	lr
  2cdd64:	003a5e28 	.word	0x003a5e28
  2cdd68:	00002908 	.word	0x00002908
