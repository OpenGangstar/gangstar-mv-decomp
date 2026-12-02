/* nativeSetVolume
 * nativeSetVolume
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46217
 * Address: 0x00374065  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46217
 * Status: analysis listing
 */

00374064 <nativeSetVolume>:
  374064:	b5f0      	push	{r4, r5, r6, r7, lr}
  374066:	4657      	mov	r7, sl
  374068:	4646      	mov	r6, r8
  37406a:	b4c0      	push	{r6, r7}
  37406c:	4b0f      	ldr	r3, [pc, #60]	(3740ac <nativeSetVolume+0x48>)
  37406e:	4682      	mov	sl, r0
  374070:	480f      	ldr	r0, [pc, #60]	(3740b0 <nativeSetVolume+0x4c>)
  374072:	447b      	add	r3, pc
  374074:	b085      	sub	sp, #20
  374076:	5818      	ldr	r0, [r3, r0]
  374078:	248d      	movs	r4, #141
  37407a:	00a4      	lsls	r4, r4, #2
  37407c:	6805      	ldr	r5, [r0, #0]
  37407e:	480d      	ldr	r0, [pc, #52]	(3740b4 <nativeSetVolume+0x50>)
  374080:	682e      	ldr	r6, [r5, #0]
  374082:	181b      	adds	r3, r3, r0
  374084:	681f      	ldr	r7, [r3, #0]
  374086:	6c1b      	ldr	r3, [r3, #64]
  374088:	1c10      	adds	r0, r2, #0
  37408a:	9100      	str	r1, [sp, #0]
  37408c:	4698      	mov	r8, r3
  37408e:	f70a ee26 	blx	27ecdc <_stack+0x1fecdc>
  374092:	9002      	str	r0, [sp, #8]
  374094:	9103      	str	r1, [sp, #12]
  374096:	4642      	mov	r2, r8
  374098:	5934      	ldr	r4, [r6, r4]
  37409a:	1c28      	adds	r0, r5, #0
  37409c:	1c39      	adds	r1, r7, #0
  37409e:	4653      	mov	r3, sl
  3740a0:	47a0      	blx	r4
  3740a2:	b005      	add	sp, #20
  3740a4:	bc0c      	pop	{r2, r3}
  3740a6:	4690      	mov	r8, r2
  3740a8:	469a      	mov	sl, r3
  3740aa:	bdf0      	pop	{r4, r5, r6, r7, pc}
  3740ac:	002ffb12 	.word	0x002ffb12
  3740b0:	0000357c 	.word	0x0000357c
  3740b4:	00437ebc 	.word	0x00437ebc
