/* _ZN11MenuManager16hideChapterIntroEv
 * MenuManager::hideChapterIntro()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54569
 * Address: 0x00354ac1  Size: 0x34
 * Instruction mode: Thumb
 * Gameplay area: ui
 * Component: unassigned
 * Attribution evidence: symbol scope:MenuManager
 * Source file candidate: MenuManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54569
 * Status: analysis listing
 */

00354ac0 <_ZN11MenuManager16hideChapterIntroEv>:
  354ac0:	b500      	push	{lr}
  354ac2:	2281      	movs	r2, #129
  354ac4:	0092      	lsls	r2, r2, #2
  354ac6:	2102      	movs	r1, #2
  354ac8:	5081      	str	r1, [r0, r2]
  354aca:	4b07      	ldr	r3, [pc, #28]	(354ae8 <_ZN11MenuManager16hideChapterIntroEv+0x28>)
  354acc:	22b4      	movs	r2, #180
  354ace:	5880      	ldr	r0, [r0, r2]
  354ad0:	4906      	ldr	r1, [pc, #24]	(354aec <_ZN11MenuManager16hideChapterIntroEv+0x2c>)
  354ad2:	4a07      	ldr	r2, [pc, #28]	(354af0 <_ZN11MenuManager16hideChapterIntroEv+0x30>)
  354ad4:	447b      	add	r3, pc
  354ad6:	b083      	sub	sp, #12
  354ad8:	1859      	adds	r1, r3, r1
  354ada:	189a      	adds	r2, r3, r2
  354adc:	2300      	movs	r3, #0
  354ade:	9300      	str	r3, [sp, #0]
  354ae0:	f05f ffd8 	bl	3b4a94 <_ZN8RenderFX16InvokeASCallbackEPKcS1_PKN7gameswf8as_valueEi>
  354ae4:	b003      	add	sp, #12
  354ae6:	bd00      	pop	{pc}
  354ae8:	0031f0b0 	.word	0x0031f0b0
  354aec:	fff4f4a8 	.word	0xfff4f4a8
  354af0:	fff4f4b0 	.word	0xfff4f4b0
