/* _ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb
 * RenderFX::GotoFrame(gameswf::character*, char const*, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65837
 * Address: 0x003b3611  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: rendering
 * Component: unassigned
 * Attribution evidence: symbol scope:RenderFX; source-marker subsystem differs:ui
 * Source file candidate: menufx.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65837
 * Status: analysis listing
 */

003b3610 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb>:
  3b3610:	b5f0      	push	{r4, r5, r6, r7, lr}
  3b3612:	4657      	mov	r7, sl
  3b3614:	464e      	mov	r6, r9
  3b3616:	4645      	mov	r5, r8
  3b3618:	b4e0      	push	{r5, r6, r7}
  3b361a:	4c23      	ldr	r4, [pc, #140]	(3b36a8 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x98>)
  3b361c:	4e23      	ldr	r6, [pc, #140]	(3b36ac <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x9c>)
  3b361e:	469a      	mov	sl, r3
  3b3620:	447c      	add	r4, pc
  3b3622:	59a3      	ldr	r3, [r4, r6]
  3b3624:	b086      	sub	sp, #24
  3b3626:	1c0d      	adds	r5, r1, #0
  3b3628:	681b      	ldr	r3, [r3, #0]
  3b362a:	4690      	mov	r8, r2
  3b362c:	9305      	str	r3, [sp, #20]
  3b362e:	2900      	cmp	r1, #0
  3b3630:	d026      	beq.n	3b3680 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x70>
  3b3632:	680b      	ldr	r3, [r1, #0]
  3b3634:	1c08      	adds	r0, r1, #0
  3b3636:	2102      	movs	r1, #2
  3b3638:	689b      	ldr	r3, [r3, #8]
  3b363a:	4798      	blx	r3
  3b363c:	2800      	cmp	r0, #0
  3b363e:	d01f      	beq.n	3b3680 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x70>
  3b3640:	682a      	ldr	r2, [r5, #0]
  3b3642:	239c      	movs	r3, #156
  3b3644:	4641      	mov	r1, r8
  3b3646:	58d3      	ldr	r3, [r2, r3]
  3b3648:	4668      	mov	r0, sp
  3b364a:	466f      	mov	r7, sp
  3b364c:	4699      	mov	r9, r3
  3b364e:	f7a1 fb29 	bl	354ca4 <_ZN7gameswf9tu_stringC1EPKc>
  3b3652:	1c28      	adds	r0, r5, #0
  3b3654:	4669      	mov	r1, sp
  3b3656:	47c8      	blx	r9
  3b3658:	2300      	movs	r3, #0
  3b365a:	56fb      	ldrsb	r3, [r7, r3]
  3b365c:	4680      	mov	r8, r0
  3b365e:	3301      	adds	r3, #1
  3b3660:	d01a      	beq.n	3b3698 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x88>
  3b3662:	4643      	mov	r3, r8
  3b3664:	2b00      	cmp	r3, #0
  3b3666:	d00b      	beq.n	3b3680 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x70>
  3b3668:	682a      	ldr	r2, [r5, #0]
  3b366a:	4653      	mov	r3, sl
  3b366c:	2101      	movs	r1, #1
  3b366e:	4059      	eors	r1, r3
  3b3670:	0609      	lsls	r1, r1, #24
  3b3672:	2394      	movs	r3, #148
  3b3674:	1c28      	adds	r0, r5, #0
  3b3676:	0e09      	lsrs	r1, r1, #24
  3b3678:	58d3      	ldr	r3, [r2, r3]
  3b367a:	4798      	blx	r3
  3b367c:	2001      	movs	r0, #1
  3b367e:	e000      	b.n	3b3682 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x72>
  3b3680:	2000      	movs	r0, #0
  3b3682:	59a3      	ldr	r3, [r4, r6]
  3b3684:	9a05      	ldr	r2, [sp, #20]
  3b3686:	681b      	ldr	r3, [r3, #0]
  3b3688:	429a      	cmp	r2, r3
  3b368a:	d10a      	bne.n	3b36a2 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x92>
  3b368c:	b006      	add	sp, #24
  3b368e:	bc1c      	pop	{r2, r3, r4}
  3b3690:	4690      	mov	r8, r2
  3b3692:	4699      	mov	r9, r3
  3b3694:	46a2      	mov	sl, r4
  3b3696:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3b3698:	9803      	ldr	r0, [sp, #12]
  3b369a:	9902      	ldr	r1, [sp, #8]
  3b369c:	f7c4 f8e2 	bl	377864 <_ZN7gameswf13free_internalEPvj>
  3b36a0:	e7df      	b.n	3b3662 <_ZN8RenderFX9GotoFrameEPN7gameswf9characterEPKcb+0x52>
  3b36a2:	f6cb e8d6 	blx	27e850 <_stack+0x1fe850>
  3b36a6:	46c0      	nop			(mov r8, r8)
  3b36a8:	002c0564 	.word	0x002c0564
  3b36ac:	00002ec8 	.word	0x00002ec8
