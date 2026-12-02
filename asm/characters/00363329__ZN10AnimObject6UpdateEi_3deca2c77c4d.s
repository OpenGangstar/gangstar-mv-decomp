/* _ZN10AnimObject6UpdateEi
 * AnimObject::Update(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 56115
 * Address: 0x00363329  Size: 0x14
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimObject
 * Source file candidate: AnimObject.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 56115
 * Status: analysis listing
 */

00363328 <_ZN10AnimObject6UpdateEi>:
  363328:	b510      	push	{r4, lr}
  36332a:	1c04      	adds	r4, r0, #0
  36332c:	1c08      	adds	r0, r1, #0
  36332e:	f71b ed30 	blx	27ed90 <_stack+0x1fed90>
  363332:	1c01      	adds	r1, r0, #0
  363334:	1c20      	adds	r0, r4, #0
  363336:	f7ff ffb1 	bl	36329c <_ZN10AnimObject11UpdateFrameEf>
  36333a:	bd10      	pop	{r4, pc}
