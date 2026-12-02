/* _ZN14ScriptCommands13ActorWaitStop4skipEv
 * ScriptCommands::ActorWaitStop::skip()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 59112
 * Address: 0x002f3d3d  Size: 0x3e
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 59112
 * Status: analysis listing
 */

002f3d3c <_ZN14ScriptCommands13ActorWaitStop4skipEv>:
  2f3d3c:	b530      	push	{r4, r5, lr}
  2f3d3e:	6843      	ldr	r3, [r0, #4]
  2f3d40:	b085      	sub	sp, #20
  2f3d42:	695c      	ldr	r4, [r3, #20]
  2f3d44:	6823      	ldr	r3, [r4, #0]
  2f3d46:	1c20      	adds	r0, r4, #0
  2f3d48:	6a1b      	ldr	r3, [r3, #32]
  2f3d4a:	4798      	blx	r3
  2f3d4c:	2800      	cmp	r0, #0
  2f3d4e:	d012      	beq.n	2f3d76 <_ZN14ScriptCommands13ActorWaitStop4skipEv+0x3a>
  2f3d50:	6823      	ldr	r3, [r4, #0]
  2f3d52:	1c20      	adds	r0, r4, #0
  2f3d54:	ad01      	add	r5, sp, #4
  2f3d56:	6a1b      	ldr	r3, [r3, #32]
  2f3d58:	4798      	blx	r3
  2f3d5a:	6803      	ldr	r3, [r0, #0]
  2f3d5c:	1c01      	adds	r1, r0, #0
  2f3d5e:	1c28      	adds	r0, r5, #0
  2f3d60:	6ddb      	ldr	r3, [r3, #92]
  2f3d62:	4798      	blx	r3
  2f3d64:	1c29      	adds	r1, r5, #0
  2f3d66:	1c20      	adds	r0, r4, #0
  2f3d68:	f028 fb78 	bl	31c45c <_ZN9Character6moveToEN6glitch4core8vector3dIfEE>
  2f3d6c:	6823      	ldr	r3, [r4, #0]
  2f3d6e:	1c20      	adds	r0, r4, #0
  2f3d70:	2100      	movs	r1, #0
  2f3d72:	69db      	ldr	r3, [r3, #28]
  2f3d74:	4798      	blx	r3
  2f3d76:	b005      	add	sp, #20
  2f3d78:	bd30      	pop	{r4, r5, pc}
