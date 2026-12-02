/* _ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle
 * ScriptManager::getVehicleReturnStringID(Vehicle*) const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 50296
 * Address: 0x003072e5  Size: 0x44
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptManager
 * Source file candidate: ScriptManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 50296
 * Status: analysis listing
 */

003072e4 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle>:
  3072e4:	b510      	push	{r4, lr}
  3072e6:	1c08      	adds	r0, r1, #0
  3072e8:	1c0c      	adds	r4, r1, #0
  3072ea:	f797 f917 	bl	29e51c <_ZN17GameObjectManager6isBoatEP11LevelObject>
  3072ee:	2800      	cmp	r0, #0
  3072f0:	d001      	beq.n	3072f6 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x12>
  3072f2:	4809      	ldr	r0, [pc, #36]	(307318 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x34>)
  3072f4:	bd10      	pop	{r4, pc}
  3072f6:	1c20      	adds	r0, r4, #0
  3072f8:	f797 f904 	bl	29e504 <_ZN17GameObjectManager6isMotoEP11LevelObject>
  3072fc:	2800      	cmp	r0, #0
  3072fe:	d001      	beq.n	307304 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x20>
  307300:	4806      	ldr	r0, [pc, #24]	(30731c <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x38>)
  307302:	e7f7      	b.n	3072f4 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x10>
  307304:	1c20      	adds	r0, r4, #0
  307306:	f797 f8f1 	bl	29e4ec <_ZN17GameObjectManager12isHelicopterEP11LevelObject>
  30730a:	2800      	cmp	r0, #0
  30730c:	d101      	bne.n	307312 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x2e>
  30730e:	4804      	ldr	r0, [pc, #16]	(307320 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x3c>)
  307310:	e7f0      	b.n	3072f4 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x10>
  307312:	4804      	ldr	r0, [pc, #16]	(307324 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x40>)
  307314:	e7ee      	b.n	3072f4 <_ZNK13ScriptManager24getVehicleReturnStringIDEP7Vehicle+0x10>
  307316:	46c0      	nop			(mov r8, r8)
  307318:	00003068 	.word	0x00003068
  30731c:	0000306a 	.word	0x0000306a
  307320:	00003067 	.word	0x00003067
  307324:	00003069 	.word	0x00003069
