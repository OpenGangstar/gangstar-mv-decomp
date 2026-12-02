/* appOnTouch
 * appOnTouch
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50604
 * Address: 0x00372e11  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_app.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50604
 * Status: analysis listing
 */

00372e10 <appOnTouch>:
  372e10:	b570      	push	{r4, r5, r6, lr}
  372e12:	4c09      	ldr	r4, [pc, #36]	(372e38 <appOnTouch+0x28>)
  372e14:	4e09      	ldr	r6, [pc, #36]	(372e3c <appOnTouch+0x2c>)
  372e16:	b082      	sub	sp, #8
  372e18:	447c      	add	r4, pc
  372e1a:	59a4      	ldr	r4, [r4, r6]
  372e1c:	9d06      	ldr	r5, [sp, #24]
  372e1e:	9b09      	ldr	r3, [sp, #36]
  372e20:	7824      	ldrb	r4, [r4, #0]
  372e22:	2c00      	cmp	r4, #0
  372e24:	d104      	bne.n	372e30 <appOnTouch+0x20>
  372e26:	9500      	str	r5, [sp, #0]
  372e28:	f1a2 fb5c 	bl	5154e4 <_Z20AndroidAddTouchEventiiiii>
  372e2c:	b002      	add	sp, #8
  372e2e:	bd70      	pop	{r4, r5, r6, pc}
  372e30:	9500      	str	r5, [sp, #0]
  372e32:	f727 fa07 	bl	29a244 <_Z16IGPAddTouchEventiiiii>
  372e36:	e7f9      	b.n	372e2c <appOnTouch+0x1c>
  372e38:	00300d6c 	.word	0x00300d6c
  372e3c:	000021fc 	.word	0x000021fc
