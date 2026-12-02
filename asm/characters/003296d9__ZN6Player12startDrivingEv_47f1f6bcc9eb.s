/* _ZN6Player12startDrivingEv
 * Player::startDriving()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57580
 * Address: 0x003296d9  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Player
 * Source file candidate: Player.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57580
 * Status: analysis listing
 */

003296d8 <_ZN6Player12startDrivingEv>:
  3296d8:	b5f0      	push	{r4, r5, r6, r7, lr}
  3296da:	4647      	mov	r7, r8
  3296dc:	b480      	push	{r7}
  3296de:	4e1e      	ldr	r6, [pc, #120]	(329758 <_ZN6Player12startDrivingEv+0x80>)
  3296e0:	1d02      	adds	r2, r0, #4
  3296e2:	1c04      	adds	r4, r0, #0
  3296e4:	1c10      	adds	r0, r2, #0
  3296e6:	4690      	mov	r8, r2
  3296e8:	f7ec f90c 	bl	315904 <_ZN9Character12startDrivingEv>
  3296ec:	59a0      	ldr	r0, [r4, r6]
  3296ee:	23f0      	movs	r3, #240
  3296f0:	25c0      	movs	r5, #192
  3296f2:	6802      	ldr	r2, [r0, #0]
  3296f4:	006d      	lsls	r5, r5, #1
  3296f6:	4f19      	ldr	r7, [pc, #100]	(32975c <_ZN6Player12startDrivingEv+0x84>)
  3296f8:	58d3      	ldr	r3, [r2, r3]
  3296fa:	4798      	blx	r3
  3296fc:	59a3      	ldr	r3, [r4, r6]
  3296fe:	4a18      	ldr	r2, [pc, #96]	(329760 <_ZN6Player12startDrivingEv+0x88>)
  329700:	447f      	add	r7, pc
  329702:	5959      	ldr	r1, [r3, r5]
  329704:	400a      	ands	r2, r1
  329706:	515a      	str	r2, [r3, r5]
  329708:	59a6      	ldr	r6, [r4, r6]
  32970a:	23c8      	movs	r3, #200
  32970c:	005b      	lsls	r3, r3, #1
  32970e:	6832      	ldr	r2, [r6, #0]
  329710:	1c30      	adds	r0, r6, #0
  329712:	58d3      	ldr	r3, [r2, r3]
  329714:	4798      	blx	r3
  329716:	5973      	ldr	r3, [r6, r5]
  329718:	009a      	lsls	r2, r3, #2
  32971a:	d402      	bmi.n	329722 <_ZN6Player12startDrivingEv+0x4a>
  32971c:	23a7      	movs	r3, #167
  32971e:	009b      	lsls	r3, r3, #2
  329720:	50f0      	str	r0, [r6, r3]
  329722:	4b10      	ldr	r3, [pc, #64]	(329764 <_ZN6Player12startDrivingEv+0x8c>)
  329724:	2201      	movs	r2, #1
  329726:	4640      	mov	r0, r8
  329728:	50e2      	str	r2, [r4, r3]
  32972a:	f7e2 fea1 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  32972e:	2800      	cmp	r0, #0
  329730:	d00e      	beq.n	329750 <_ZN6Player12startDrivingEv+0x78>
  329732:	f7f7 fb2b 	bl	320d8c <_ZN10EnvZoneMgr3GetEv>
  329736:	f7f7 fc25 	bl	320f84 <_ZN10EnvZoneMgr17StopAmbientSoundsEv>
  32973a:	4b0b      	ldr	r3, [pc, #44]	(329768 <_ZN6Player12startDrivingEv+0x90>)
  32973c:	58fb      	ldr	r3, [r7, r3]
  32973e:	6818      	ldr	r0, [r3, #0]
  329740:	f78c f878 	bl	2b5834 <_ZN11CHudManager14activateScreenEv>
  329744:	f7df fb20 	bl	308d88 <_ZN13ScriptManager11getInstanceEv>
  329748:	4b03      	ldr	r3, [pc, #12]	(329758 <_ZN6Player12startDrivingEv+0x80>)
  32974a:	58e1      	ldr	r1, [r4, r3]
  32974c:	f7dd fea6 	bl	30749c <_ZN13ScriptManager12playerDrivesEP7Vehicle>
  329750:	bc04      	pop	{r2}
  329752:	4690      	mov	r8, r2
  329754:	bdf0      	pop	{r4, r5, r6, r7, pc}
  329756:	46c0      	nop			(mov r8, r8)
  329758:	0000055c 	.word	0x0000055c
  32975c:	0034a484 	.word	0x0034a484
  329760:	dfffffff 	.word	0xdfffffff
  329764:	00000674 	.word	0x00000674
  329768:	000034a4 	.word	0x000034a4
