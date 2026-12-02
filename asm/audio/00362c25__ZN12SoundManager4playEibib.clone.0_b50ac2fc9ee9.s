/* _ZN12SoundManager4playEibib.clone.0
 * _ZN12SoundManager4playEibib.clone.0
 * Annotated retail objdump listing for analysis.
 * Symbol index: 15761
 * Address: 0x00362c25  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: audio
 * Component: unassigned
 * Attribution evidence: symbol scope:SoundManager; source-marker subsystem differs:ui
 * Source file candidate: MenuWidget.cpp
 * Section: .text
 * Local source marker: (15409, 'MenuWidget.cpp')
 * Alias local source evidence: [(15409, 'MenuWidget.cpp')]
 * Alias symbol indices: 15761
 * Status: analysis listing
 */

00362c24 <_ZN12SoundManager4playEibib.clone.0>:
  362c24:	b570      	push	{r4, r5, r6, lr}
  362c26:	249f      	movs	r4, #159
  362c28:	23fe      	movs	r3, #254
  362c2a:	b086      	sub	sp, #24
  362c2c:	00a4      	lsls	r4, r4, #2
  362c2e:	2201      	movs	r2, #1
  362c30:	059b      	lsls	r3, r3, #22
  362c32:	5502      	strb	r2, [r0, r4]
  362c34:	2600      	movs	r6, #0
  362c36:	9300      	str	r3, [sp, #0]
  362c38:	9202      	str	r2, [sp, #8]
  362c3a:	9303      	str	r3, [sp, #12]
  362c3c:	2200      	movs	r2, #0
  362c3e:	2300      	movs	r3, #0
  362c40:	1c05      	adds	r5, r0, #0
  362c42:	9601      	str	r6, [sp, #4]
  362c44:	9604      	str	r6, [sp, #16]
  362c46:	f00d fc87 	bl	370558 <_ZN12SoundManager6playExEiPKN6glitch4core8vector3dIfEEbfibfPFvvE>
  362c4a:	b006      	add	sp, #24
  362c4c:	552e      	strb	r6, [r5, r4]
  362c4e:	bd70      	pop	{r4, r5, r6, pc}
