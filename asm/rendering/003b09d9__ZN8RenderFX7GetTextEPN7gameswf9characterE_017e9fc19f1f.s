/* _ZN8RenderFX7GetTextEPN7gameswf9characterE
 * RenderFX::GetText(gameswf::character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51218
 * Address: 0x003b09d9  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51218
 * Status: analysis listing
 */

003b09d8 <_ZN8RenderFX7GetTextEPN7gameswf9characterE>:
  3b09d8:	b510      	push	{r4, lr}
  3b09da:	1e0c      	subs	r4, r1, #0
  3b09dc:	d006      	beq.n	3b09ec <_ZN8RenderFX7GetTextEPN7gameswf9characterE+0x14>
  3b09de:	6823      	ldr	r3, [r4, #0]
  3b09e0:	1c20      	adds	r0, r4, #0
  3b09e2:	2120      	movs	r1, #32
  3b09e4:	689b      	ldr	r3, [r3, #8]
  3b09e6:	4798      	blx	r3
  3b09e8:	2800      	cmp	r0, #0
  3b09ea:	d101      	bne.n	3b09f0 <_ZN8RenderFX7GetTextEPN7gameswf9characterE+0x18>
  3b09ec:	2000      	movs	r0, #0
  3b09ee:	bd10      	pop	{r4, pc}
  3b09f0:	23a4      	movs	r3, #164
  3b09f2:	005b      	lsls	r3, r3, #1
  3b09f4:	4a04      	ldr	r2, [pc, #16]	(3b0a08 <_ZN8RenderFX7GetTextEPN7gameswf9characterE+0x30>)
  3b09f6:	56e3      	ldrsb	r3, [r4, r3]
  3b09f8:	18a0      	adds	r0, r4, r2
  3b09fa:	3301      	adds	r3, #1
  3b09fc:	d1f7      	bne.n	3b09ee <_ZN8RenderFX7GetTextEPN7gameswf9characterE+0x16>
  3b09fe:	23aa      	movs	r3, #170
  3b0a00:	005b      	lsls	r3, r3, #1
  3b0a02:	58e0      	ldr	r0, [r4, r3]
  3b0a04:	e7f3      	b.n	3b09ee <_ZN8RenderFX7GetTextEPN7gameswf9characterE+0x16>
  3b0a06:	46c0      	nop			(mov r8, r8)
  3b0a08:	00000149 	.word	0x00000149
