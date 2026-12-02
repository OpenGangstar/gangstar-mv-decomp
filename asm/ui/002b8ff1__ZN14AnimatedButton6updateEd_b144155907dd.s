/* _ZN14AnimatedButton6updateEd
 * AnimatedButton::update(double)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50793
 * Address: 0x002b8ff1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatedButton
 * Source file candidate: AnimatedButton.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50793
 * Status: analysis listing
 */

002b8ff0 <_ZN14AnimatedButton6updateEd>:
  2b8ff0:	b570      	push	{r4, r5, r6, lr}
  2b8ff2:	1c1d      	adds	r5, r3, #0
  2b8ff4:	1c14      	adds	r4, r2, #0
  2b8ff6:	1c06      	adds	r6, r0, #0
  2b8ff8:	f006 fce6 	bl	2bf9c8 <_ZN13VirtualButton6updateEd>
  2b8ffc:	1c29      	adds	r1, r5, #0
  2b8ffe:	1c20      	adds	r0, r4, #0
  2b9000:	f7c5 edd0 	blx	27eba4 <_stack+0x1feba4>
  2b9004:	6df6      	ldr	r6, [r6, #92]
  2b9006:	1c01      	adds	r1, r0, #0
  2b9008:	1c30      	adds	r0, r6, #0
  2b900a:	f0aa f947 	bl	36329c <_ZN10AnimObject11UpdateFrameEf>
  2b900e:	bd70      	pop	{r4, r5, r6, pc}
