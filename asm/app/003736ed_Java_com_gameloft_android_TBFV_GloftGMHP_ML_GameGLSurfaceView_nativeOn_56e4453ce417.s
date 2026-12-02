/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66013
 * Address: 0x003736ed  Size: 0x84
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66013
 * Status: analysis listing
 */

003736ec <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch>:
  3736ec:	b5f0      	push	{r4, r5, r6, r7, lr}
  3736ee:	4657      	mov	r7, sl
  3736f0:	4646      	mov	r6, r8
  3736f2:	b4c0      	push	{r6, r7}
  3736f4:	4c1b      	ldr	r4, [pc, #108]	(373764 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch+0x78>)
  3736f6:	469a      	mov	sl, r3
  3736f8:	4b1b      	ldr	r3, [pc, #108]	(373768 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch+0x7c>)
  3736fa:	447c      	add	r4, pc
  3736fc:	b0c9      	sub	sp, #292
  3736fe:	58e5      	ldr	r5, [r4, r3]
  373700:	ae05      	add	r6, sp, #20
  373702:	1c30      	adds	r0, r6, #0
  373704:	682b      	ldr	r3, [r5, #0]
  373706:	2100      	movs	r1, #0
  373708:	4690      	mov	r8, r2
  37370a:	9347      	str	r3, [sp, #284]
  37370c:	9f52      	ldr	r7, [sp, #328]
  37370e:	f70b ea6e 	blx	27ebec <_stack+0x1febec>
  373712:	21fa      	movs	r1, #250
  373714:	6870      	ldr	r0, [r6, #4]
  373716:	0089      	lsls	r1, r1, #2
  373718:	f70b e870 	blx	27e7fc <_stack+0x1fe7fc>
  37371c:	9e05      	ldr	r6, [sp, #20]
  37371e:	23fa      	movs	r3, #250
  373720:	009b      	lsls	r3, r3, #2
  373722:	4373      	muls	r3, r6
  373724:	4911      	ldr	r1, [pc, #68]	(37376c <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch+0x80>)
  373726:	18c6      	adds	r6, r0, r3
  373728:	1c32      	adds	r2, r6, #0
  37372a:	1861      	adds	r1, r4, r1
  37372c:	a807      	add	r0, sp, #28
  37372e:	f70b ebd8 	blx	27eee0 <_stack+0x1feee0>
  373732:	2301      	movs	r3, #1
  373734:	9300      	str	r3, [sp, #0]
  373736:	9b54      	ldr	r3, [sp, #336]
  373738:	9a50      	ldr	r2, [sp, #320]
  37373a:	4640      	mov	r0, r8
  37373c:	9301      	str	r3, [sp, #4]
  37373e:	9b55      	ldr	r3, [sp, #340]
  373740:	4651      	mov	r1, sl
  373742:	9703      	str	r7, [sp, #12]
  373744:	9302      	str	r3, [sp, #8]
  373746:	1c33      	adds	r3, r6, #0
  373748:	f7ff fb62 	bl	372e10 <appOnTouch>
  37374c:	9a47      	ldr	r2, [sp, #284]
  37374e:	682b      	ldr	r3, [r5, #0]
  373750:	429a      	cmp	r2, r3
  373752:	d104      	bne.n	37375e <Java_com_gameloft_android_TBFV_GloftGMHP_ML_GameGLSurfaceView_nativeOnTouch+0x72>
  373754:	b049      	add	sp, #292
  373756:	bc0c      	pop	{r2, r3}
  373758:	4690      	mov	r8, r2
  37375a:	469a      	mov	sl, r3
  37375c:	bdf0      	pop	{r4, r5, r6, r7, pc}
  37375e:	f70b e878 	blx	27e850 <_stack+0x1fe850>
  373762:	46c0      	nop			(mov r8, r8)
  373764:	0030048a 	.word	0x0030048a
  373768:	00002ec8 	.word	0x00002ec8
  37376c:	fff521a0 	.word	0xfff521a0
