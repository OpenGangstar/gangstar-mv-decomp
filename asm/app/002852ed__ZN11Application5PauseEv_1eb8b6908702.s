/* _ZN11Application5PauseEv
 * Application::Pause()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62204
 * Address: 0x002852ed  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62204
 * Status: analysis listing
 */

002852ec <_ZN11Application5PauseEv>:
  2852ec:	b510      	push	{r4, lr}
  2852ee:	4b0c      	ldr	r3, [pc, #48]	(285320 <_ZN11Application5PauseEv+0x34>)
  2852f0:	b082      	sub	sp, #8
  2852f2:	58c0      	ldr	r0, [r0, r3]
  2852f4:	6803      	ldr	r3, [r0, #0]
  2852f6:	699b      	ldr	r3, [r3, #24]
  2852f8:	4798      	blx	r3
  2852fa:	f015 fd5b 	bl	29adb4 <_ZN9GSLoading12isGameLoadedEv>
  2852fe:	2800      	cmp	r0, #0
  285300:	d00b      	beq.n	28531a <_ZN11Application5PauseEv+0x2e>
  285302:	4668      	mov	r0, sp
  285304:	f046 fda0 	bl	2cbe48 <_ZN8SaveGameC1Ev>
  285308:	f045 ff78 	bl	2cb1fc <_ZN8SaveGame18GetDefaultFilenameEv>
  28530c:	1c01      	adds	r1, r0, #0
  28530e:	4668      	mov	r0, sp
  285310:	f046 fa08 	bl	2cb724 <_ZN8SaveGame13SampleAndSaveEPKc>
  285314:	4668      	mov	r0, sp
  285316:	f046 fd6d 	bl	2cbdf4 <_ZN8SaveGameD1Ev>
  28531a:	b002      	add	sp, #8
  28531c:	bd10      	pop	{r4, pc}
  28531e:	46c0      	nop			(mov r8, r8)
  285320:	000179dc 	.word	0x000179dc
