/* _ZNK13ScriptManager8drawFadeEv
 * ScriptManager::drawFade() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66456
 * Address: 0x00307bdd  Size: 0x54
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66456
 * Status: analysis listing
 */

00307bdc <_ZNK13ScriptManager8drawFadeEv>:
  307bdc:	b530      	push	{r4, r5, lr}
  307bde:	b089      	sub	sp, #36
  307be0:	f77a fc12 	bl	282408 <_ZN11Application11GetInstanceEv>
  307be4:	4b0f      	ldr	r3, [pc, #60]	(307c24 <_ZNK13ScriptManager8drawFadeEv+0x48>)
  307be6:	a907      	add	r1, sp, #28
  307be8:	aa06      	add	r2, sp, #24
  307bea:	58c3      	ldr	r3, [r0, r3]
  307bec:	4c0e      	ldr	r4, [pc, #56]	(307c28 <_ZNK13ScriptManager8drawFadeEv+0x4c>)
  307bee:	695d      	ldr	r5, [r3, #20]
  307bf0:	f77b fd6c 	bl	2836cc <_ZNK11Application19GetScreenDimensionsERiS0_>
  307bf4:	4b0d      	ldr	r3, [pc, #52]	(307c2c <_ZNK13ScriptManager8drawFadeEv+0x50>)
  307bf6:	447c      	add	r4, pc
  307bf8:	aa05      	add	r2, sp, #20
  307bfa:	58e3      	ldr	r3, [r4, r3]
  307bfc:	1c28      	adds	r0, r5, #0
  307bfe:	7819      	ldrb	r1, [r3, #0]
  307c00:	2300      	movs	r3, #0
  307c02:	7013      	strb	r3, [r2, #0]
  307c04:	7053      	strb	r3, [r2, #1]
  307c06:	7093      	strb	r3, [r2, #2]
  307c08:	70d1      	strb	r1, [r2, #3]
  307c0a:	aa01      	add	r2, sp, #4
  307c0c:	6053      	str	r3, [r2, #4]
  307c0e:	9301      	str	r3, [sp, #4]
  307c10:	9b07      	ldr	r3, [sp, #28]
  307c12:	9905      	ldr	r1, [sp, #20]
  307c14:	6093      	str	r3, [r2, #8]
  307c16:	9b06      	ldr	r3, [sp, #24]
  307c18:	60d3      	str	r3, [r2, #12]
  307c1a:	2300      	movs	r3, #0
  307c1c:	f160 fb54 	bl	4682c8 <_ZN6glitch5video9C2DDriver15draw2DRectangleENS0_6SColorERKNS_4core4rectIiEEPS6_>
  307c20:	b009      	add	sp, #36
  307c22:	bd30      	pop	{r4, r5, pc}
  307c24:	000179bc 	.word	0x000179bc
  307c28:	0036bf8e 	.word	0x0036bf8e
  307c2c:	0000103c 	.word	0x0000103c
