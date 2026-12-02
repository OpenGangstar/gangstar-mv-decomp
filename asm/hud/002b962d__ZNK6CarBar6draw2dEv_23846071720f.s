/* _ZNK6CarBar6draw2dEv
 * CarBar::draw2d() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53191
 * Address: 0x002b962d  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CarBar
 * Source file candidate: CarBar.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53191
 * Status: analysis listing
 */

002b962c <_ZNK6CarBar6draw2dEv>:
  2b962c:	b510      	push	{r4, lr}
  2b962e:	4b0e      	ldr	r3, [pc, #56]	(2b9668 <_ZNK6CarBar6draw2dEv+0x3c>)
  2b9630:	4a0e      	ldr	r2, [pc, #56]	(2b966c <_ZNK6CarBar6draw2dEv+0x40>)
  2b9632:	1c04      	adds	r4, r0, #0
  2b9634:	447b      	add	r3, pc
  2b9636:	589b      	ldr	r3, [r3, r2]
  2b9638:	681a      	ldr	r2, [r3, #0]
  2b963a:	68c3      	ldr	r3, [r0, #12]
  2b963c:	07d9      	lsls	r1, r3, #31
  2b963e:	d504      	bpl.n	2b964a <_ZNK6CarBar6draw2dEv+0x1e>
  2b9640:	2a00      	cmp	r2, #0
  2b9642:	d003      	beq.n	2b964c <_ZNK6CarBar6draw2dEv+0x20>
  2b9644:	1c20      	adds	r0, r4, #0
  2b9646:	f000 fce9 	bl	2ba01c <_ZNK5Gauge6draw2dEv>
  2b964a:	bd10      	pop	{r4, pc}
  2b964c:	23b1      	movs	r3, #177
  2b964e:	00db      	lsls	r3, r3, #3
  2b9650:	58d3      	ldr	r3, [r2, r3]
  2b9652:	0559      	lsls	r1, r3, #21
  2b9654:	d5f9      	bpl.n	2b964a <_ZNK6CarBar6draw2dEv+0x1e>
  2b9656:	6852      	ldr	r2, [r2, #4]
  2b9658:	2386      	movs	r3, #134
  2b965a:	005b      	lsls	r3, r3, #1
  2b965c:	58d3      	ldr	r3, [r2, r3]
  2b965e:	2004      	movs	r0, #4
  2b9660:	4798      	blx	r3
  2b9662:	2800      	cmp	r0, #0
  2b9664:	d1ee      	bne.n	2b9644 <_ZNK6CarBar6draw2dEv+0x18>
  2b9666:	e7f0      	b.n	2b964a <_ZNK6CarBar6draw2dEv+0x1e>
  2b9668:	003ba550 	.word	0x003ba550
  2b966c:	00002844 	.word	0x00002844
