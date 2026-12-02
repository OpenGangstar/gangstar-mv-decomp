/* _ZN12SoundManager14isSoundPlayingEi
 * SoundManager::isSoundPlaying(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59388
 * Address: 0x0036ee5d  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59388
 * Status: analysis listing
 */

0036ee5c <_ZN12SoundManager14isSoundPlayingEi>:
  36ee5c:	b510      	push	{r4, lr}
  36ee5e:	4b06      	ldr	r3, [pc, #24]	(36ee78 <_ZN12SoundManager14isSoundPlayingEi+0x1c>)
  36ee60:	4a06      	ldr	r2, [pc, #24]	(36ee7c <_ZN12SoundManager14isSoundPlayingEi+0x20>)
  36ee62:	2000      	movs	r0, #0
  36ee64:	447b      	add	r3, pc
  36ee66:	589b      	ldr	r3, [r3, r2]
  36ee68:	781b      	ldrb	r3, [r3, #0]
  36ee6a:	2b00      	cmp	r3, #0
  36ee6c:	d100      	bne.n	36ee70 <_ZN12SoundManager14isSoundPlayingEi+0x14>
  36ee6e:	bd10      	pop	{r4, pc}
  36ee70:	1c08      	adds	r0, r1, #0
  36ee72:	f005 fa51 	bl	374318 <nativeIsMediaPlaying>
  36ee76:	e7fa      	b.n	36ee6e <_ZN12SoundManager14isSoundPlayingEi+0x12>
  36ee78:	00304d20 	.word	0x00304d20
  36ee7c:	00000a90 	.word	0x00000a90
