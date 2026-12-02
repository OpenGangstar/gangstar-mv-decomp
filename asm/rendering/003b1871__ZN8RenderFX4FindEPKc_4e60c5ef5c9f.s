/* _ZN8RenderFX4FindEPKc
 * RenderFX::Find(char const*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60130
 * Address: 0x003b1871  Size: 0x46
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60130
 * Status: analysis listing
 */

003b1870 <_ZN8RenderFX4FindEPKc>:
  3b1870:	b570      	push	{r4, r5, r6, lr}
  3b1872:	6c02      	ldr	r2, [r0, #64]
  3b1874:	1c04      	adds	r4, r0, #0
  3b1876:	1c0e      	adds	r6, r1, #0
  3b1878:	f7ff fd82 	bl	3b1380 <_ZN8RenderFX4FindEPKcPN7gameswf9characterE>
  3b187c:	1e05      	subs	r5, r0, #0
  3b187e:	d001      	beq.n	3b1884 <_ZN8RenderFX4FindEPKc+0x14>
  3b1880:	1c28      	adds	r0, r5, #0
  3b1882:	bd70      	pop	{r4, r5, r6, pc}
  3b1884:	6be3      	ldr	r3, [r4, #60]
  3b1886:	1c20      	adds	r0, r4, #0
  3b1888:	1c31      	adds	r1, r6, #0
  3b188a:	691a      	ldr	r2, [r3, #16]
  3b188c:	f7ff fd78 	bl	3b1380 <_ZN8RenderFX4FindEPKcPN7gameswf9characterE>
  3b1890:	1e05      	subs	r5, r0, #0
  3b1892:	d1f5      	bne.n	3b1880 <_ZN8RenderFX4FindEPKc+0x10>
  3b1894:	6be0      	ldr	r0, [r4, #60]
  3b1896:	f7db fa1f 	bl	38ccd8 <_ZN7gameswf4root14get_root_movieEv>
  3b189a:	1c31      	adds	r1, r6, #0
  3b189c:	f7d4 ffa2 	bl	3867e4 <_ZN7gameswf9as_object11find_targetEPKc>
  3b18a0:	1e04      	subs	r4, r0, #0
  3b18a2:	d0ed      	beq.n	3b1880 <_ZN8RenderFX4FindEPKc+0x10>
  3b18a4:	6823      	ldr	r3, [r4, #0]
  3b18a6:	1c20      	adds	r0, r4, #0
  3b18a8:	2101      	movs	r1, #1
  3b18aa:	689b      	ldr	r3, [r3, #8]
  3b18ac:	4798      	blx	r3
  3b18ae:	2800      	cmp	r0, #0
  3b18b0:	d0e6      	beq.n	3b1880 <_ZN8RenderFX4FindEPKc+0x10>
  3b18b2:	1c25      	adds	r5, r4, #0
  3b18b4:	e7e4      	b.n	3b1880 <_ZN8RenderFX4FindEPKc+0x10>
