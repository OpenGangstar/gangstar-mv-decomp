/* _ZN8RenderFX4FindEPKcPN7gameswf9characterE
 * RenderFX::Find(char const*, gameswf::character*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72308
 * Address: 0x003b1381  Size: 0x26
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72308
 * Status: analysis listing
 */

003b1380 <_ZN8RenderFX4FindEPKcPN7gameswf9characterE>:
  3b1380:	b510      	push	{r4, lr}
  3b1382:	1c04      	adds	r4, r0, #0
  3b1384:	1c0b      	adds	r3, r1, #0
  3b1386:	2a00      	cmp	r2, #0
  3b1388:	d00b      	beq.n	3b13a2 <_ZN8RenderFX4FindEPKcPN7gameswf9characterE+0x22>
  3b138a:	2900      	cmp	r1, #0
  3b138c:	d009      	beq.n	3b13a2 <_ZN8RenderFX4FindEPKcPN7gameswf9characterE+0x22>
  3b138e:	1c11      	adds	r1, r2, #0
  3b1390:	3018      	adds	r0, #24
  3b1392:	1c1a      	adds	r2, r3, #0
  3b1394:	f7ff fc74 	bl	3b0c80 <_ZN8RenderFX15DepthSearchData4InitEPN7gameswf9characterEPKc>
  3b1398:	1c20      	adds	r0, r4, #0
  3b139a:	2100      	movs	r1, #0
  3b139c:	f7ff ff1c 	bl	3b11d8 <_ZN8RenderFX11DepthSearchEi>
  3b13a0:	bd10      	pop	{r4, pc}
  3b13a2:	2000      	movs	r0, #0
  3b13a4:	e7fc      	b.n	3b13a0 <_ZN8RenderFX4FindEPKcPN7gameswf9characterE+0x20>
