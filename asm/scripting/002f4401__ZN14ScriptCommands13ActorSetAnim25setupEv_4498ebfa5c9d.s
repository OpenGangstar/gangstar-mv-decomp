/* _ZN14ScriptCommands13ActorSetAnim25setupEv
 * ScriptCommands::ActorSetAnim2::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 48022
 * Address: 0x002f4401  Size: 0x52
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 48022
 * Status: analysis listing
 */

002f4400 <_ZN14ScriptCommands13ActorSetAnim25setupEv>:
  2f4400:	b5f0      	push	{r4, r5, r6, r7, lr}
  2f4402:	4647      	mov	r7, r8
  2f4404:	b480      	push	{r7}
  2f4406:	1c04      	adds	r4, r0, #0
  2f4408:	b084      	sub	sp, #16
  2f440a:	69e1      	ldr	r1, [r4, #28]
  2f440c:	6840      	ldr	r0, [r0, #4]
  2f440e:	f7f3 fd33 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f4412:	6802      	ldr	r2, [r0, #0]
  2f4414:	1c05      	adds	r5, r0, #0
  2f4416:	20fe      	movs	r0, #254
  2f4418:	0580      	lsls	r0, r0, #22
  2f441a:	4680      	mov	r8, r0
  2f441c:	2607      	movs	r6, #7
  2f441e:	277d      	movs	r7, #125
  2f4420:	2000      	movs	r0, #0
  2f4422:	23c4      	movs	r3, #196
  2f4424:	9600      	str	r6, [sp, #0]
  2f4426:	9701      	str	r7, [sp, #4]
  2f4428:	9002      	str	r0, [sp, #8]
  2f442a:	005b      	lsls	r3, r3, #1
  2f442c:	58d3      	ldr	r3, [r2, r3]
  2f442e:	6921      	ldr	r1, [r4, #16]
  2f4430:	4642      	mov	r2, r8
  2f4432:	469c      	mov	ip, r3
  2f4434:	1c28      	adds	r0, r5, #0
  2f4436:	2300      	movs	r3, #0
  2f4438:	47e0      	blx	ip
  2f443a:	1c28      	adds	r0, r5, #0
  2f443c:	4642      	mov	r2, r8
  2f443e:	6961      	ldr	r1, [r4, #20]
  2f4440:	2300      	movs	r3, #0
  2f4442:	9600      	str	r6, [sp, #0]
  2f4444:	9701      	str	r7, [sp, #4]
  2f4446:	f01a fff5 	bl	30f434 <_ZN9Character17setNextAnimation2Eifbii>
  2f444a:	b004      	add	sp, #16
  2f444c:	bc04      	pop	{r2}
  2f444e:	4690      	mov	r8, r2
  2f4450:	bdf0      	pop	{r4, r5, r6, r7, pc}
