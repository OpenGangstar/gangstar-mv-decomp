/* _ZN6Player12pollForCoverEv
 * Player::pollForCover()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66910
 * Address: 0x00328035  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66910
 * Status: analysis listing
 */

00328034 <_ZN6Player12pollForCoverEv>:
  328034:	b570      	push	{r4, r5, r6, lr}
  328036:	1d05      	adds	r5, r0, #4
  328038:	1c04      	adds	r4, r0, #0
  32803a:	1c28      	adds	r0, r5, #0
  32803c:	f7e4 fa18 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  328040:	2800      	cmp	r0, #0
  328042:	d004      	beq.n	32804e <_ZN6Player12pollForCoverEv+0x1a>
  328044:	23f3      	movs	r3, #243
  328046:	00db      	lsls	r3, r3, #3
  328048:	58e3      	ldr	r3, [r4, r3]
  32804a:	2b00      	cmp	r3, #0
  32804c:	d003      	beq.n	328056 <_ZN6Player12pollForCoverEv+0x22>
  32804e:	1c28      	adds	r0, r5, #0
  328050:	f7e9 fb70 	bl	311734 <_ZN9Character12pollForCoverEv>
  328054:	bd70      	pop	{r4, r5, r6, pc}
  328056:	4b05      	ldr	r3, [pc, #20]	(32806c <_ZN6Player12pollForCoverEv+0x38>)
  328058:	58e3      	ldr	r3, [r4, r3]
  32805a:	2b00      	cmp	r3, #0
  32805c:	d1f7      	bne.n	32804e <_ZN6Player12pollForCoverEv+0x1a>
  32805e:	2391      	movs	r3, #145
  328060:	00db      	lsls	r3, r3, #3
  328062:	58e3      	ldr	r3, [r4, r3]
  328064:	2b00      	cmp	r3, #0
  328066:	d0f5      	beq.n	328054 <_ZN6Player12pollForCoverEv+0x20>
  328068:	e7f1      	b.n	32804e <_ZN6Player12pollForCoverEv+0x1a>
  32806a:	46c0      	nop			(mov r8, r8)
  32806c:	0000068c 	.word	0x0000068c
