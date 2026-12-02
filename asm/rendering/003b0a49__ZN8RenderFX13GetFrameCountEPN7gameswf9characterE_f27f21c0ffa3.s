/* _ZN8RenderFX13GetFrameCountEPN7gameswf9characterE
 * RenderFX::GetFrameCount(gameswf::character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60980
 * Address: 0x003b0a49  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60980
 * Status: analysis listing
 */

003b0a48 <_ZN8RenderFX13GetFrameCountEPN7gameswf9characterE>:
  3b0a48:	b510      	push	{r4, lr}
  3b0a4a:	1e0c      	subs	r4, r1, #0
  3b0a4c:	d006      	beq.n	3b0a5c <_ZN8RenderFX13GetFrameCountEPN7gameswf9characterE+0x14>
  3b0a4e:	6823      	ldr	r3, [r4, #0]
  3b0a50:	1c20      	adds	r0, r4, #0
  3b0a52:	2102      	movs	r1, #2
  3b0a54:	689b      	ldr	r3, [r3, #8]
  3b0a56:	4798      	blx	r3
  3b0a58:	2800      	cmp	r0, #0
  3b0a5a:	d101      	bne.n	3b0a60 <_ZN8RenderFX13GetFrameCountEPN7gameswf9characterE+0x18>
  3b0a5c:	2000      	movs	r0, #0
  3b0a5e:	bd10      	pop	{r4, pc}
  3b0a60:	6822      	ldr	r2, [r4, #0]
  3b0a62:	239e      	movs	r3, #158
  3b0a64:	005b      	lsls	r3, r3, #1
  3b0a66:	58d3      	ldr	r3, [r2, r3]
  3b0a68:	1c20      	adds	r0, r4, #0
  3b0a6a:	4798      	blx	r3
  3b0a6c:	e7f7      	b.n	3b0a5e <_ZN8RenderFX13GetFrameCountEPN7gameswf9characterE+0x16>
