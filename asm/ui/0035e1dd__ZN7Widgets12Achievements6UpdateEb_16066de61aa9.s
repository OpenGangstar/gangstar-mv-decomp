/* _ZN7Widgets12Achievements6UpdateEb
 * Widgets::Achievements::Update(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 69319
 * Address: 0x0035e1dd  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 69319
 * Status: analysis listing
 */

0035e1dc <_ZN7Widgets12Achievements6UpdateEb>:
  35e1dc:	b570      	push	{r4, r5, r6, lr}
  35e1de:	1c04      	adds	r4, r0, #0
  35e1e0:	6a80      	ldr	r0, [r0, #40]
  35e1e2:	2398      	movs	r3, #152
  35e1e4:	1c0d      	adds	r5, r1, #0
  35e1e6:	6802      	ldr	r2, [r0, #0]
  35e1e8:	58d3      	ldr	r3, [r2, r3]
  35e1ea:	4798      	blx	r3
  35e1ec:	2800      	cmp	r0, #0
  35e1ee:	d111      	bne.n	35e214 <_ZN7Widgets12Achievements6UpdateEb+0x38>
  35e1f0:	2d00      	cmp	r5, #0
  35e1f2:	d005      	beq.n	35e200 <_ZN7Widgets12Achievements6UpdateEb+0x24>
  35e1f4:	238c      	movs	r3, #140
  35e1f6:	58e3      	ldr	r3, [r4, r3]
  35e1f8:	2100      	movs	r1, #0
  35e1fa:	2b00      	cmp	r3, #0
  35e1fc:	d111      	bne.n	35e222 <_ZN7Widgets12Achievements6UpdateEb+0x46>
  35e1fe:	6161      	str	r1, [r4, #20]
  35e200:	6823      	ldr	r3, [r4, #0]
  35e202:	1c20      	adds	r0, r4, #0
  35e204:	699b      	ldr	r3, [r3, #24]
  35e206:	4798      	blx	r3
  35e208:	238c      	movs	r3, #140
  35e20a:	58e3      	ldr	r3, [r4, r3]
  35e20c:	2100      	movs	r1, #0
  35e20e:	2b00      	cmp	r3, #0
  35e210:	d101      	bne.n	35e216 <_ZN7Widgets12Achievements6UpdateEb+0x3a>
  35e212:	6161      	str	r1, [r4, #20]
  35e214:	bd70      	pop	{r4, r5, r6, pc}
  35e216:	6960      	ldr	r0, [r4, #20]
  35e218:	1c99      	adds	r1, r3, #2
  35e21a:	3001      	adds	r0, #1
  35e21c:	f720 ed88 	blx	27ed30 <_stack+0x1fed30>
  35e220:	e7f7      	b.n	35e212 <_ZN7Widgets12Achievements6UpdateEb+0x36>
  35e222:	6960      	ldr	r0, [r4, #20]
  35e224:	1c99      	adds	r1, r3, #2
  35e226:	3001      	adds	r0, #1
  35e228:	f720 ed82 	blx	27ed30 <_stack+0x1fed30>
  35e22c:	6161      	str	r1, [r4, #20]
  35e22e:	e7e7      	b.n	35e200 <_ZN7Widgets12Achievements6UpdateEb+0x24>
