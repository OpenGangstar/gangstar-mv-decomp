/* _ZN12SoundManager5clearEv
 * SoundManager::clear()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56931
 * Address: 0x0036e239  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager
 * Source file candidate: SoundManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56931
 * Status: analysis listing
 */

0036e238 <_ZN12SoundManager5clearEv>:
  36e238:	b510      	push	{r4, lr}
  36e23a:	4c06      	ldr	r4, [pc, #24]	(36e254 <_ZN12SoundManager5clearEv+0x1c>)
  36e23c:	447c      	add	r4, pc
  36e23e:	2800      	cmp	r0, #0
  36e240:	d002      	beq.n	36e248 <_ZN12SoundManager5clearEv+0x10>
  36e242:	6803      	ldr	r3, [r0, #0]
  36e244:	685b      	ldr	r3, [r3, #4]
  36e246:	4798      	blx	r3
  36e248:	4b03      	ldr	r3, [pc, #12]	(36e258 <_ZN12SoundManager5clearEv+0x20>)
  36e24a:	2200      	movs	r2, #0
  36e24c:	58e3      	ldr	r3, [r4, r3]
  36e24e:	601a      	str	r2, [r3, #0]
  36e250:	bd10      	pop	{r4, pc}
  36e252:	46c0      	nop			(mov r8, r8)
  36e254:	00305948 	.word	0x00305948
  36e258:	000013fc 	.word	0x000013fc
