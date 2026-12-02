/* _ZN8RenderFX9GotoFrameEPN7gameswf9characterEib
 * RenderFX::GotoFrame(gameswf::character*, int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 47667
 * Address: 0x003b0a0d  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 47667
 * Status: analysis listing
 */

003b0a0c <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib>:
  3b0a0c:	b570      	push	{r4, r5, r6, lr}
  3b0a0e:	1c0c      	adds	r4, r1, #0
  3b0a10:	1c16      	adds	r6, r2, #0
  3b0a12:	1c1d      	adds	r5, r3, #0
  3b0a14:	2900      	cmp	r1, #0
  3b0a16:	d016      	beq.n	3b0a46 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib+0x3a>
  3b0a18:	680b      	ldr	r3, [r1, #0]
  3b0a1a:	1c08      	adds	r0, r1, #0
  3b0a1c:	2102      	movs	r1, #2
  3b0a1e:	689b      	ldr	r3, [r3, #8]
  3b0a20:	4798      	blx	r3
  3b0a22:	2800      	cmp	r0, #0
  3b0a24:	d00f      	beq.n	3b0a46 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEib+0x3a>
  3b0a26:	6822      	ldr	r2, [r4, #0]
  3b0a28:	23a6      	movs	r3, #166
  3b0a2a:	005b      	lsls	r3, r3, #1
  3b0a2c:	58d3      	ldr	r3, [r2, r3]
  3b0a2e:	1c31      	adds	r1, r6, #0
  3b0a30:	1c20      	adds	r0, r4, #0
  3b0a32:	4798      	blx	r3
  3b0a34:	2101      	movs	r1, #1
  3b0a36:	6822      	ldr	r2, [r4, #0]
  3b0a38:	404d      	eors	r5, r1
  3b0a3a:	0629      	lsls	r1, r5, #24
  3b0a3c:	2394      	movs	r3, #148
  3b0a3e:	0e09      	lsrs	r1, r1, #24
  3b0a40:	58d3      	ldr	r3, [r2, r3]
  3b0a42:	1c20      	adds	r0, r4, #0
  3b0a44:	4798      	blx	r3
  3b0a46:	bd70      	pop	{r4, r5, r6, pc}
