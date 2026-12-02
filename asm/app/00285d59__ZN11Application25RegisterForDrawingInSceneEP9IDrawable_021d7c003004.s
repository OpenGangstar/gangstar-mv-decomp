/* _ZN11Application25RegisterForDrawingInSceneEP9IDrawable
 * Application::RegisterForDrawingInScene(IDrawable*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59376
 * Address: 0x00285d59  Size: 0x2c
 * Instruction mode: Thumb
 * Gameplay area: app
 * Component: unassigned
 * Attribution evidence: symbol scope:Application
 * Source file candidate: Application.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59376
 * Status: analysis listing
 */

00285d58 <_ZN11Application25RegisterForDrawingInSceneEP9IDrawable>:
  285d58:	b570      	push	{r4, r5, r6, lr}
  285d5a:	1c04      	adds	r4, r0, #0
  285d5c:	1e0d      	subs	r5, r1, #0
  285d5e:	d00b      	beq.n	285d78 <_ZN11Application25RegisterForDrawingInSceneEP9IDrawable+0x20>
  285d60:	200c      	movs	r0, #12
  285d62:	f7fb fca1 	bl	2816a8 <_Z11CustomAllocj>
  285d66:	4b05      	ldr	r3, [pc, #20]	(285d7c <_ZN11Application25RegisterForDrawingInSceneEP9IDrawable+0x24>)
  285d68:	6085      	str	r5, [r0, #8]
  285d6a:	4d05      	ldr	r5, [pc, #20]	(285d80 <_ZN11Application25RegisterForDrawingInSceneEP9IDrawable+0x28>)
  285d6c:	58e2      	ldr	r2, [r4, r3]
  285d6e:	1961      	adds	r1, r4, r5
  285d70:	6001      	str	r1, [r0, #0]
  285d72:	6042      	str	r2, [r0, #4]
  285d74:	6010      	str	r0, [r2, #0]
  285d76:	50e0      	str	r0, [r4, r3]
  285d78:	bd70      	pop	{r4, r5, r6, pc}
  285d7a:	46c0      	nop			(mov r8, r8)
  285d7c:	000179a8 	.word	0x000179a8
  285d80:	000179a4 	.word	0x000179a4
