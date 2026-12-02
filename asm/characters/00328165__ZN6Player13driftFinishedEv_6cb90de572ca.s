/* _ZN6Player13driftFinishedEv
 * Player::driftFinished()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46430
 * Address: 0x00328165  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46430
 * Status: analysis listing
 */

00328164 <_ZN6Player13driftFinishedEv>:
  328164:	b570      	push	{r4, r5, r6, lr}
  328166:	22f6      	movs	r2, #246
  328168:	00d2      	lsls	r2, r2, #3
  32816a:	4b0a      	ldr	r3, [pc, #40]	(328194 <_ZN6Player13driftFinishedEv+0x30>)
  32816c:	1c04      	adds	r4, r0, #0
  32816e:	5880      	ldr	r0, [r0, r2]
  328170:	447b      	add	r3, pc
  328172:	2863      	cmp	r0, #99
  328174:	dd09      	ble.n	32818a <_ZN6Player13driftFinishedEv+0x26>
  328176:	4a08      	ldr	r2, [pc, #32]	(328198 <_ZN6Player13driftFinishedEv+0x34>)
  328178:	2164      	movs	r1, #100
  32817a:	589b      	ldr	r3, [r3, r2]
  32817c:	681d      	ldr	r5, [r3, #0]
  32817e:	f756 eb3e 	blx	27e7fc <_stack+0x1fe7fc>
  328182:	1c01      	adds	r1, r0, #0
  328184:	1c28      	adds	r0, r5, #0
  328186:	f7a5 f85f 	bl	2cd248 <_ZN18AchievementManager11recordDriftEi>
  32818a:	23f6      	movs	r3, #246
  32818c:	00db      	lsls	r3, r3, #3
  32818e:	2200      	movs	r2, #0
  328190:	50e2      	str	r2, [r4, r3]
  328192:	bd70      	pop	{r4, r5, r6, pc}
  328194:	0034ba14 	.word	0x0034ba14
  328198:	00000950 	.word	0x00000950
