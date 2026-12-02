/* _ZN11Application23IGPGLLIVELanguageSwitchEib
 * Application::IGPGLLIVELanguageSwitch(int, bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 51946
 * Address: 0x002835f1  Size: 0x20
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 51946
 * Status: analysis listing
 */

002835f0 <_ZN11Application23IGPGLLIVELanguageSwitchEib>:
  2835f0:	b510      	push	{r4, lr}
  2835f2:	1c14      	adds	r4, r2, #0
  2835f4:	f7fe ff08 	bl	282408 <_ZN11Application11GetInstanceEv>
  2835f8:	4b04      	ldr	r3, [pc, #16]	(28360c <_ZN11Application23IGPGLLIVELanguageSwitchEib+0x1c>)
  2835fa:	58c3      	ldr	r3, [r0, r3]
  2835fc:	6858      	ldr	r0, [r3, #4]
  2835fe:	2805      	cmp	r0, #5
  283600:	dd03      	ble.n	28360a <_ZN11Application23IGPGLLIVELanguageSwitchEib+0x1a>
  283602:	1e63      	subs	r3, r4, #1
  283604:	419c      	sbcs	r4, r3
  283606:	4264      	negs	r4, r4
  283608:	4020      	ands	r0, r4
  28360a:	bd10      	pop	{r4, pc}
  28360c:	000179e0 	.word	0x000179e0
