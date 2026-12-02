/* _ZN12SoundManager11toggleSoundEv
 * SoundManager::toggleSound()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57775
 * Address: 0x0036fbe5  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57775
 * Status: analysis listing
 */

0036fbe4 <_ZN12SoundManager11toggleSoundEv>:
  36fbe4:	b510      	push	{r4, lr}
  36fbe6:	4b09      	ldr	r3, [pc, #36]	(36fc0c <_ZN12SoundManager11toggleSoundEv+0x28>)
  36fbe8:	4a09      	ldr	r2, [pc, #36]	(36fc10 <_ZN12SoundManager11toggleSoundEv+0x2c>)
  36fbea:	447b      	add	r3, pc
  36fbec:	589b      	ldr	r3, [r3, r2]
  36fbee:	781b      	ldrb	r3, [r3, #0]
  36fbf0:	2b00      	cmp	r3, #0
  36fbf2:	d006      	beq.n	36fc02 <_ZN12SoundManager11toggleSoundEv+0x1e>
  36fbf4:	238c      	movs	r3, #140
  36fbf6:	009b      	lsls	r3, r3, #2
  36fbf8:	58c3      	ldr	r3, [r0, r3]
  36fbfa:	079a      	lsls	r2, r3, #30
  36fbfc:	d402      	bmi.n	36fc04 <_ZN12SoundManager11toggleSoundEv+0x20>
  36fbfe:	f7ff fe0b 	bl	36f818 <_ZN12SoundManager4initEv>
  36fc02:	bd10      	pop	{r4, pc}
  36fc04:	f7ff ffc0 	bl	36fb88 <_ZN12SoundManager6unInitEv>
  36fc08:	e7fb      	b.n	36fc02 <_ZN12SoundManager11toggleSoundEv+0x1e>
  36fc0a:	46c0      	nop			(mov r8, r8)
  36fc0c:	00303f9a 	.word	0x00303f9a
  36fc10:	00000a90 	.word	0x00000a90
