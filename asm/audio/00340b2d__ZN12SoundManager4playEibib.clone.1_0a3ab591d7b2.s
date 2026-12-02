/* _ZN12SoundManager4playEibib.clone.1
 * _ZN12SoundManager4playEibib.clone.1
 * Annotated retail objdump listing for analysis.
 * Symbol index: 13912
 * Address: 0x00340b2d  Size: 0x30
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source-marker subsystem differs:vehicles
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: (13840, 'Helicopter.cpp')
 * Alias local source evidence: [(13840, 'Helicopter.cpp')]
 * Alias symbol indices: 13912
 * Status: analysis listing
 */

00340b2c <_ZN12SoundManager4playEibib.clone.1>:
  340b2c:	b5f0      	push	{r4, r5, r6, r7, lr}
  340b2e:	1c17      	adds	r7, r2, #0
  340b30:	249f      	movs	r4, #159
  340b32:	22fe      	movs	r2, #254
  340b34:	b087      	sub	sp, #28
  340b36:	1c05      	adds	r5, r0, #0
  340b38:	00a4      	lsls	r4, r4, #2
  340b3a:	2001      	movs	r0, #1
  340b3c:	0592      	lsls	r2, r2, #22
  340b3e:	5528      	strb	r0, [r5, r4]
  340b40:	2600      	movs	r6, #0
  340b42:	9200      	str	r2, [sp, #0]
  340b44:	9301      	str	r3, [sp, #4]
  340b46:	9002      	str	r0, [sp, #8]
  340b48:	9203      	str	r2, [sp, #12]
  340b4a:	1c28      	adds	r0, r5, #0
  340b4c:	1c3b      	adds	r3, r7, #0
  340b4e:	2200      	movs	r2, #0
  340b50:	9604      	str	r6, [sp, #16]
  340b52:	f02f fd01 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  340b56:	b007      	add	sp, #28
  340b58:	552e      	strb	r6, [r5, r4]
  340b5a:	bdf0      	pop	{r4, r5, r6, r7, pc}
