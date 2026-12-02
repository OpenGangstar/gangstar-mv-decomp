/* nativeSetPitch
 * nativeSetPitch
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51956
 * Address: 0x0037413d  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: Android/JNI platform entry point
 * Source file candidate: jni_GLMediaPlayer.c
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51956
 * Status: analysis listing
 */

0037413c <nativeSetPitch>:
  37413c:	b5f0      	push	{r4, r5, r6, r7, lr}
  37413e:	4657      	mov	r7, sl
  374140:	4646      	mov	r6, r8
  374142:	b4c0      	push	{r6, r7}
  374144:	4b0f      	ldr	r3, [pc, #60]	(374184 <nativeSetPitch+0x48>)
  374146:	4682      	mov	sl, r0
  374148:	480f      	ldr	r0, [pc, #60]	(374188 <nativeSetPitch+0x4c>)
  37414a:	447b      	add	r3, pc
  37414c:	b085      	sub	sp, #20
  37414e:	5818      	ldr	r0, [r3, r0]
  374150:	248d      	movs	r4, #141
  374152:	00a4      	lsls	r4, r4, #2
  374154:	6805      	ldr	r5, [r0, #0]
  374156:	480d      	ldr	r0, [pc, #52]	(37418c <nativeSetPitch+0x50>)
  374158:	682e      	ldr	r6, [r5, #0]
  37415a:	181b      	adds	r3, r3, r0
  37415c:	681f      	ldr	r7, [r3, #0]
  37415e:	6cdb      	ldr	r3, [r3, #76]
  374160:	1c10      	adds	r0, r2, #0
  374162:	9100      	str	r1, [sp, #0]
  374164:	4698      	mov	r8, r3
  374166:	f70a edba 	blx	27ecdc <_stack+0x1fecdc>
  37416a:	9002      	str	r0, [sp, #8]
  37416c:	9103      	str	r1, [sp, #12]
  37416e:	4642      	mov	r2, r8
  374170:	5934      	ldr	r4, [r6, r4]
  374172:	1c28      	adds	r0, r5, #0
  374174:	1c39      	adds	r1, r7, #0
  374176:	4653      	mov	r3, sl
  374178:	47a0      	blx	r4
  37417a:	b005      	add	sp, #20
  37417c:	bc0c      	pop	{r2, r3}
  37417e:	4690      	mov	r8, r2
  374180:	469a      	mov	sl, r3
  374182:	bdf0      	pop	{r4, r5, r6, r7, pc}
  374184:	002ffa3a 	.word	0x002ffa3a
  374188:	0000357c 	.word	0x0000357c
  37418c:	00437ebc 	.word	0x00437ebc
