/* _ZN14ScriptCommands9CineStart17canStartCinematicEv
 * ScriptCommands::CineStart::canStartCinematic()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 54138
 * Address: 0x002f3aa1  Size: 0x48
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 54138
 * Status: analysis listing
 */

002f3aa0 <_ZN14ScriptCommands9CineStart17canStartCinematicEv>:
  2f3aa0:	b510      	push	{r4, lr}
  2f3aa2:	4b0e      	ldr	r3, [pc, #56]	(2f3adc <_ZN14ScriptCommands9CineStart17canStartCinematicEv+0x3c>)
  2f3aa4:	4a0e      	ldr	r2, [pc, #56]	(2f3ae0 <_ZN14ScriptCommands9CineStart17canStartCinematicEv+0x40>)
  2f3aa6:	2124      	movs	r1, #36
  2f3aa8:	447b      	add	r3, pc
  2f3aaa:	589b      	ldr	r3, [r3, r2]
  2f3aac:	6818      	ldr	r0, [r3, #0]
  2f3aae:	6803      	ldr	r3, [r0, #0]
  2f3ab0:	6adb      	ldr	r3, [r3, #44]
  2f3ab2:	4798      	blx	r3
  2f3ab4:	2800      	cmp	r0, #0
  2f3ab6:	d101      	bne.n	2f3abc <_ZN14ScriptCommands9CineStart17canStartCinematicEv+0x1c>
  2f3ab8:	2000      	movs	r0, #0
  2f3aba:	bd10      	pop	{r4, pc}
  2f3abc:	f78e fca4 	bl	282408 <_ZN11Application11GetInstanceEv>
  2f3ac0:	4b08      	ldr	r3, [pc, #32]	(2f3ae4 <_ZN14ScriptCommands9CineStart17canStartCinematicEv+0x44>)
  2f3ac2:	58c0      	ldr	r0, [r0, r3]
  2f3ac4:	f7cd fb26 	bl	2c1114 <_ZN15CControlManager14isInTransitionEv>
  2f3ac8:	2800      	cmp	r0, #0
  2f3aca:	d1f5      	bne.n	2f3ab8 <_ZN14ScriptCommands9CineStart17canStartCinematicEv+0x18>
  2f3acc:	f062 fa06 	bl	355edc <_ZN11MenuManager11getInstanceEv>
  2f3ad0:	23fe      	movs	r3, #254
  2f3ad2:	005b      	lsls	r3, r3, #1
  2f3ad4:	58c0      	ldr	r0, [r0, r3]
  2f3ad6:	4243      	negs	r3, r0
  2f3ad8:	4158      	adcs	r0, r3
  2f3ada:	e7ee      	b.n	2f3aba <_ZN14ScriptCommands9CineStart17canStartCinematicEv+0x1a>
  2f3adc:	003800dc 	.word	0x003800dc
  2f3ae0:	00002844 	.word	0x00002844
  2f3ae4:	000179e4 	.word	0x000179e4
