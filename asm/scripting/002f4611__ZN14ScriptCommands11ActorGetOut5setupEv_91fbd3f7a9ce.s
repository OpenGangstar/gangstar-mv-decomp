/* _ZN14ScriptCommands11ActorGetOut5setupEv
 * ScriptCommands::ActorGetOut::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46483
 * Address: 0x002f4611  Size: 0x70
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46483
 * Status: analysis listing
 */

002f4610 <_ZN14ScriptCommands11ActorGetOut5setupEv>:
  2f4610:	b570      	push	{r4, r5, r6, lr}
  2f4612:	1c06      	adds	r6, r0, #0
  2f4614:	69b1      	ldr	r1, [r6, #24]
  2f4616:	6840      	ldr	r0, [r0, #4]
  2f4618:	f7f3 fc2e 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f461c:	6802      	ldr	r2, [r0, #0]
  2f461e:	4d16      	ldr	r5, [pc, #88]	(2f4678 <_ZN14ScriptCommands11ActorGetOut5setupEv+0x68>)
  2f4620:	2386      	movs	r3, #134
  2f4622:	005b      	lsls	r3, r3, #1
  2f4624:	58d3      	ldr	r3, [r2, r3]
  2f4626:	447d      	add	r5, pc
  2f4628:	1c04      	adds	r4, r0, #0
  2f462a:	4798      	blx	r3
  2f462c:	2800      	cmp	r0, #0
  2f462e:	d012      	beq.n	2f4656 <_ZN14ScriptCommands11ActorGetOut5setupEv+0x46>
  2f4630:	7c33      	ldrb	r3, [r6, #16]
  2f4632:	2b00      	cmp	r3, #0
  2f4634:	d110      	bne.n	2f4658 <_ZN14ScriptCommands11ActorGetOut5setupEv+0x48>
  2f4636:	23ce      	movs	r3, #206
  2f4638:	00db      	lsls	r3, r3, #3
  2f463a:	2202      	movs	r2, #2
  2f463c:	50e2      	str	r2, [r4, r3]
  2f463e:	1c20      	adds	r0, r4, #0
  2f4640:	f017 ff16 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2f4644:	2800      	cmp	r0, #0
  2f4646:	d110      	bne.n	2f466a <_ZN14ScriptCommands11ActorGetOut5setupEv+0x5a>
  2f4648:	1c20      	adds	r0, r4, #0
  2f464a:	f019 fc63 	bl	30df14 <_ZN9Character11stopDrivingEv>
  2f464e:	1c20      	adds	r0, r4, #0
  2f4650:	2100      	movs	r1, #0
  2f4652:	f018 fb21 	bl	30cc98 <_ZN9Character16setTaggedVehicleEP7Vehicle>
  2f4656:	bd70      	pop	{r4, r5, r6, pc}
  2f4658:	23ce      	movs	r3, #206
  2f465a:	00db      	lsls	r3, r3, #3
  2f465c:	2201      	movs	r2, #1
  2f465e:	50e2      	str	r2, [r4, r3]
  2f4660:	1c20      	adds	r0, r4, #0
  2f4662:	f017 ff05 	bl	30c470 <_ZNK9Character15isCurrentPlayerEv>
  2f4666:	2800      	cmp	r0, #0
  2f4668:	d0ee      	beq.n	2f4648 <_ZN14ScriptCommands11ActorGetOut5setupEv+0x38>
  2f466a:	4b04      	ldr	r3, [pc, #16]	(2f467c <_ZN14ScriptCommands11ActorGetOut5setupEv+0x6c>)
  2f466c:	7c31      	ldrb	r1, [r6, #16]
  2f466e:	58eb      	ldr	r3, [r5, r3]
  2f4670:	6818      	ldr	r0, [r3, #0]
  2f4672:	f034 ff1b 	bl	3294ac <_ZN6Player11stopDrivingEb>
  2f4676:	e7ee      	b.n	2f4656 <_ZN14ScriptCommands11ActorGetOut5setupEv+0x46>
  2f4678:	0037f55e 	.word	0x0037f55e
  2f467c:	00002844 	.word	0x00002844
