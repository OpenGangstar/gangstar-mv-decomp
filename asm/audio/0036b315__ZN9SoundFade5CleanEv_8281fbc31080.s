/* _ZN9SoundFade5CleanEv
 * SoundFade::Clean()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51987
 * Address: 0x0036b315  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundFade
 * Source file candidate: CarSounds.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51987
 * Status: analysis listing
 */

0036b314 <_ZN9SoundFade5CleanEv>:
  36b314:	b570      	push	{r4, r5, r6, lr}
  36b316:	4c06      	ldr	r4, [pc, #24]	(36b330 <_ZN9SoundFade5CleanEv+0x1c>)
  36b318:	4d06      	ldr	r5, [pc, #24]	(36b334 <_ZN9SoundFade5CleanEv+0x20>)
  36b31a:	447c      	add	r4, pc
  36b31c:	5963      	ldr	r3, [r4, r5]
  36b31e:	6818      	ldr	r0, [r3, #0]
  36b320:	2800      	cmp	r0, #0
  36b322:	d001      	beq.n	36b328 <_ZN9SoundFade5CleanEv+0x14>
  36b324:	f716 f878 	bl	281418 <_ZdaPv>
  36b328:	5963      	ldr	r3, [r4, r5]
  36b32a:	2200      	movs	r2, #0
  36b32c:	601a      	str	r2, [r3, #0]
  36b32e:	bd70      	pop	{r4, r5, r6, pc}
  36b330:	0030886a 	.word	0x0030886a
  36b334:	00001fbc 	.word	0x00001fbc
