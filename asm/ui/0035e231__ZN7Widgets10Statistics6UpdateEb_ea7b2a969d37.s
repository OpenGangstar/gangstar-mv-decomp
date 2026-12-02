/* _ZN7Widgets10Statistics6UpdateEb
 * Widgets::Statistics::Update(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66285
 * Address: 0x0035e231  Size: 0x50
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66285
 * Status: analysis listing
 */

0035e230 <_ZN7Widgets10Statistics6UpdateEb>:
  35e230:	b570      	push	{r4, r5, r6, lr}
  35e232:	1c04      	adds	r4, r0, #0
  35e234:	6a40      	ldr	r0, [r0, #36]
  35e236:	2398      	movs	r3, #152
  35e238:	1c0d      	adds	r5, r1, #0
  35e23a:	6802      	ldr	r2, [r0, #0]
  35e23c:	58d3      	ldr	r3, [r2, r3]
  35e23e:	4798      	blx	r3
  35e240:	2800      	cmp	r0, #0
  35e242:	d10f      	bne.n	35e264 <_ZN7Widgets10Statistics6UpdateEb+0x34>
  35e244:	2d00      	cmp	r5, #0
  35e246:	d004      	beq.n	35e252 <_ZN7Widgets10Statistics6UpdateEb+0x22>
  35e248:	6e23      	ldr	r3, [r4, #96]
  35e24a:	2100      	movs	r1, #0
  35e24c:	2b00      	cmp	r3, #0
  35e24e:	d110      	bne.n	35e272 <_ZN7Widgets10Statistics6UpdateEb+0x42>
  35e250:	6161      	str	r1, [r4, #20]
  35e252:	6823      	ldr	r3, [r4, #0]
  35e254:	1c20      	adds	r0, r4, #0
  35e256:	699b      	ldr	r3, [r3, #24]
  35e258:	4798      	blx	r3
  35e25a:	6e23      	ldr	r3, [r4, #96]
  35e25c:	2100      	movs	r1, #0
  35e25e:	2b00      	cmp	r3, #0
  35e260:	d101      	bne.n	35e266 <_ZN7Widgets10Statistics6UpdateEb+0x36>
  35e262:	6161      	str	r1, [r4, #20]
  35e264:	bd70      	pop	{r4, r5, r6, pc}
  35e266:	6960      	ldr	r0, [r4, #20]
  35e268:	1d19      	adds	r1, r3, #4
  35e26a:	3001      	adds	r0, #1
  35e26c:	f720 ed60 	blx	27ed30 <_stack+0x1fed30>
  35e270:	e7f7      	b.n	35e262 <_ZN7Widgets10Statistics6UpdateEb+0x32>
  35e272:	6960      	ldr	r0, [r4, #20]
  35e274:	1d19      	adds	r1, r3, #4
  35e276:	3001      	adds	r0, #1
  35e278:	f720 ed5a 	blx	27ed30 <_stack+0x1fed30>
  35e27c:	6161      	str	r1, [r4, #20]
  35e27e:	e7e8      	b.n	35e252 <_ZN7Widgets10Statistics6UpdateEb+0x22>
