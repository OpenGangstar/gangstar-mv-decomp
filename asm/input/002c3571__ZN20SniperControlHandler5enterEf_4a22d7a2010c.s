/* _ZN20SniperControlHandler5enterEf
 * SniperControlHandler::enter(float)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 62842
 * Address: 0x002c3571  Size: 0x40
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:SniperControlHandler
 * Source file candidate: SniperControlHandler.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 62842
 * Status: analysis listing
 */

002c3570 <_ZN20SniperControlHandler5enterEf>:
  2c3570:	b530      	push	{r4, r5, lr}
  2c3572:	1c04      	adds	r4, r0, #0
  2c3574:	6840      	ldr	r0, [r0, #4]
  2c3576:	23be      	movs	r3, #190
  2c3578:	1c0d      	adds	r5, r1, #0
  2c357a:	6802      	ldr	r2, [r0, #0]
  2c357c:	2100      	movs	r1, #0
  2c357e:	005b      	lsls	r3, r3, #1
  2c3580:	58d3      	ldr	r3, [r2, r3]
  2c3582:	b083      	sub	sp, #12
  2c3584:	1c0a      	adds	r2, r1, #0
  2c3586:	4798      	blx	r3
  2c3588:	f7be ff3e 	bl	282408 <_ZN11Application11GetInstanceEv>
  2c358c:	4b07      	ldr	r3, [pc, #28]	(2c35ac <_ZN20SniperControlHandler5enterEf+0x3c>)
  2c358e:	58c3      	ldr	r3, [r0, r3]
  2c3590:	7e9b      	ldrb	r3, [r3, #26]
  2c3592:	2b00      	cmp	r3, #0
  2c3594:	d008      	beq.n	2c35a8 <_ZN20SniperControlHandler5enterEf+0x38>
  2c3596:	f08d fc69 	bl	350e6c <_ZN13CameraManager11getInstanceEv>
  2c359a:	2300      	movs	r3, #0
  2c359c:	9300      	str	r3, [sp, #0]
  2c359e:	6862      	ldr	r2, [r4, #4]
  2c35a0:	2104      	movs	r1, #4
  2c35a2:	1c2b      	adds	r3, r5, #0
  2c35a4:	f08d fa00 	bl	3509a8 <_ZN13CameraManager9enterModeEiP11LevelObjectfi>
  2c35a8:	b003      	add	sp, #12
  2c35aa:	bd30      	pop	{r4, r5, pc}
  2c35ac:	000179e4 	.word	0x000179e4
