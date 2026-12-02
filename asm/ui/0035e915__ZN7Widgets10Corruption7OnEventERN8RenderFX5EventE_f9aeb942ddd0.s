/* _ZN7Widgets10Corruption7OnEventERN8RenderFX5EventE
 * Widgets::Corruption::OnEvent(RenderFX::Event&)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62579
 * Address: 0x0035e915  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:Widgets
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62579
 * Status: analysis listing
 */

0035e914 <_ZN7Widgets10Corruption7OnEventERN8RenderFX5EventE>:
  35e914:	b570      	push	{r4, r5, r6, lr}
  35e916:	4b0d      	ldr	r3, [pc, #52]	(35e94c <_ZN7Widgets10Corruption7OnEventERN8RenderFX5EventE+0x38>)
  35e918:	688a      	ldr	r2, [r1, #8]
  35e91a:	1c05      	adds	r5, r0, #0
  35e91c:	447b      	add	r3, pc
  35e91e:	1c0c      	adds	r4, r1, #0
  35e920:	2a06      	cmp	r2, #6
  35e922:	d000      	beq.n	35e926 <_ZN7Widgets10Corruption7OnEventERN8RenderFX5EventE+0x12>
  35e924:	bd70      	pop	{r4, r5, r6, pc}
  35e926:	6848      	ldr	r0, [r1, #4]
  35e928:	4909      	ldr	r1, [pc, #36]	(35e950 <_ZN7Widgets10Corruption7OnEventERN8RenderFX5EventE+0x3c>)
  35e92a:	1859      	adds	r1, r3, r1
  35e92c:	f71f ef96 	blx	27e85c <_stack+0x1fe85c>
  35e930:	2800      	cmp	r0, #0
  35e932:	d1f7      	bne.n	35e924 <_ZN7Widgets10Corruption7OnEventERN8RenderFX5EventE+0x10>
  35e934:	68e8      	ldr	r0, [r5, #12]
  35e936:	2800      	cmp	r0, #0
  35e938:	d004      	beq.n	35e944 <_ZN7Widgets10Corruption7OnEventERN8RenderFX5EventE+0x30>
  35e93a:	6803      	ldr	r3, [r0, #0]
  35e93c:	1c29      	adds	r1, r5, #0
  35e93e:	2201      	movs	r2, #1
  35e940:	6bdb      	ldr	r3, [r3, #60]
  35e942:	4798      	blx	r3
  35e944:	2201      	movs	r2, #1
  35e946:	2324      	movs	r3, #36
  35e948:	54e2      	strb	r2, [r4, r3]
  35e94a:	e7eb      	b.n	35e924 <_ZN7Widgets10Corruption7OnEventERN8RenderFX5EventE+0x10>
  35e94c:	00315268 	.word	0x00315268
  35e950:	fff502bc 	.word	0xfff502bc
