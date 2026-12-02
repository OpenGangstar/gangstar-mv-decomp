/* _ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE
 * RenderFX::ReplaceTexture(char const*, glitch::video::ITexture*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 72365
 * Address: 0x003b3435  Size: 0xa4
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 72365
 * Status: analysis listing
 */

003b3434 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE>:
  3b3434:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b3436:	4657      	mov	r7, sl
  3b3438:	4646      	mov	r6, r8
  3b343a:	b4c0      	push	{r6, r7}
  3b343c:	4c24      	ldr	r4, [pc, #144]	(3b34d0 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0x9c>)
  3b343e:	4e25      	ldr	r6, [pc, #148]	(3b34d4 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0xa0>)
  3b3440:	b087      	sub	sp, #28
  3b3442:	447c      	add	r4, pc
  3b3444:	59a3      	ldr	r3, [r4, r6]
  3b3446:	4692      	mov	sl, r2
  3b3448:	4688      	mov	r8, r1
  3b344a:	681b      	ldr	r3, [r3, #0]
  3b344c:	9305      	str	r3, [sp, #20]
  3b344e:	6bc3      	ldr	r3, [r0, #60]
  3b3450:	6918      	ldr	r0, [r3, #16]
  3b3452:	2398      	movs	r3, #152
  3b3454:	005b      	lsls	r3, r3, #1
  3b3456:	6802      	ldr	r2, [r0, #0]
  3b3458:	58d3      	ldr	r3, [r2, r3]
  3b345a:	4798      	blx	r3
  3b345c:	1e05      	subs	r5, r0, #0
  3b345e:	d025      	beq.n	3b34ac <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0x78>
  3b3460:	682b      	ldr	r3, [r5, #0]
  3b3462:	1c28      	adds	r0, r5, #0
  3b3464:	2108      	movs	r1, #8
  3b3466:	689b      	ldr	r3, [r3, #8]
  3b3468:	4798      	blx	r3
  3b346a:	2800      	cmp	r0, #0
  3b346c:	d01e      	beq.n	3b34ac <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0x78>
  3b346e:	4641      	mov	r1, r8
  3b3470:	4668      	mov	r0, sp
  3b3472:	f7a1 fc17 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  3b3476:	682b      	ldr	r3, [r5, #0]
  3b3478:	1c28      	adds	r0, r5, #0
  3b347a:	4669      	mov	r1, sp
  3b347c:	6d9b      	ldr	r3, [r3, #88]
  3b347e:	466f      	mov	r7, sp
  3b3480:	4798      	blx	r3
  3b3482:	1e05      	subs	r5, r0, #0
  3b3484:	d00e      	beq.n	3b34a4 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0x70>
  3b3486:	682b      	ldr	r3, [r5, #0]
  3b3488:	1c28      	adds	r0, r5, #0
  3b348a:	2121      	movs	r1, #33
  3b348c:	689b      	ldr	r3, [r3, #8]
  3b348e:	4798      	blx	r3
  3b3490:	2800      	cmp	r0, #0
  3b3492:	d007      	beq.n	3b34a4 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0x70>
  3b3494:	682b      	ldr	r3, [r5, #0]
  3b3496:	1c28      	adds	r0, r5, #0
  3b3498:	6adb      	ldr	r3, [r3, #44]
  3b349a:	4798      	blx	r3
  3b349c:	6803      	ldr	r3, [r0, #0]
  3b349e:	4651      	mov	r1, sl
  3b34a0:	6a1b      	ldr	r3, [r3, #32]
  3b34a2:	4798      	blx	r3
  3b34a4:	2300      	movs	r3, #0
  3b34a6:	56fb      	ldrsb	r3, [r7, r3]
  3b34a8:	3301      	adds	r3, #1
  3b34aa:	d009      	beq.n	3b34c0 <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0x8c>
  3b34ac:	59a3      	ldr	r3, [r4, r6]
  3b34ae:	9a05      	ldr	r2, [sp, #20]
  3b34b0:	681b      	ldr	r3, [r3, #0]
  3b34b2:	429a      	cmp	r2, r3
  3b34b4:	d109      	bne.n	3b34ca <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0x96>
  3b34b6:	b007      	add	sp, #28
  3b34b8:	bc0c      	pop	{r2, r3}
  3b34ba:	4690      	mov	r8, r2
  3b34bc:	469a      	mov	sl, r3
  3b34be:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b34c0:	68f8      	ldr	r0, [r7, #12]
  3b34c2:	68b9      	ldr	r1, [r7, #8]
  3b34c4:	f7c4 f9ce 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b34c8:	e7f0      	b.n	3b34ac <_ZN8RenderFX14ReplaceTextureEPKcPN6glitch5video8ITextureE+0x78>
  3b34ca:	f6cb e9c2 	blx	27e850 <_stack+0x1fe850>
  3b34ce:	46c0      	nop			(mov r8, r8)
  3b34d0:	002c0742 	.word	0x002c0742
  3b34d4:	00002ec8 	.word	0x00002ec8
