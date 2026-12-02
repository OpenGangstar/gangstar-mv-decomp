/* Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeGetInfo
 * Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeGetInfo
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64319
 * Address: 0x00373871  Size: 0x64
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: Android_main.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64319
 * Status: analysis listing
 */

00373870 <Java_com_gameloft_android_TBFV_GloftGMHP_ML_Gangster2_nativeGetInfo>:
  373870:	b5f0      	push	{r4, r5, r6, r7, lr}
  373872:	4647      	mov	r7, r8
  373874:	b480      	push	{r7}
  373876:	1c1e      	adds	r6, r3, #0
  373878:	6803      	ldr	r3, [r0, #0]
  37387a:	25a9      	movs	r5, #169
  37387c:	00ad      	lsls	r5, r5, #2
  37387e:	595b      	ldr	r3, [r3, r5]
  373880:	1c11      	adds	r1, r2, #0
  373882:	2200      	movs	r2, #0
  373884:	1c04      	adds	r4, r0, #0
  373886:	4798      	blx	r3
  373888:	f70a ee20 	blx	27e4cc <_stack+0x1fe4cc>
  37388c:	6823      	ldr	r3, [r4, #0]
  37388e:	4680      	mov	r8, r0
  373890:	1c31      	adds	r1, r6, #0
  373892:	595b      	ldr	r3, [r3, r5]
  373894:	2200      	movs	r2, #0
  373896:	1c20      	adds	r0, r4, #0
  373898:	4798      	blx	r3
  37389a:	f70a ee18 	blx	27e4cc <_stack+0x1fe4cc>
  37389e:	6823      	ldr	r3, [r4, #0]
  3738a0:	1c06      	adds	r6, r0, #0
  3738a2:	9906      	ldr	r1, [sp, #24]
  3738a4:	595b      	ldr	r3, [r3, r5]
  3738a6:	2200      	movs	r2, #0
  3738a8:	1c20      	adds	r0, r4, #0
  3738aa:	4798      	blx	r3
  3738ac:	f70a ee0e 	blx	27e4cc <_stack+0x1fe4cc>
  3738b0:	6823      	ldr	r3, [r4, #0]
  3738b2:	1c07      	adds	r7, r0, #0
  3738b4:	9907      	ldr	r1, [sp, #28]
  3738b6:	595b      	ldr	r3, [r3, r5]
  3738b8:	2200      	movs	r2, #0
  3738ba:	1c20      	adds	r0, r4, #0
  3738bc:	4798      	blx	r3
  3738be:	f70a ee06 	blx	27e4cc <_stack+0x1fe4cc>
  3738c2:	1c31      	adds	r1, r6, #0
  3738c4:	1c03      	adds	r3, r0, #0
  3738c6:	1c3a      	adds	r2, r7, #0
  3738c8:	4640      	mov	r0, r8
  3738ca:	f205 ed02 	blx	5792d0 <get_info>
  3738ce:	bc04      	pop	{r2}
  3738d0:	4690      	mov	r8, r2
  3738d2:	bdf0      	pop	{r4, r5, r6, r7, pc}
