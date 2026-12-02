/* _ZN9Character4hideEv
 * Character::hide()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60561
 * Address: 0x00319005  Size: 0x74
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:Character
 * Source file candidate: Character.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60561
 * Status: analysis listing
 */

00319004 <_ZN9Character4hideEv>:
  319004:	b570      	push	{r4, r5, r6, lr}
  319006:	4d1a      	ldr	r5, [pc, #104]	(319070 <_ZN9Character4hideEv+0x6c>)
  319008:	1c04      	adds	r4, r0, #0
  31900a:	447d      	add	r5, pc
  31900c:	f775 fba0 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319010:	2800      	cmp	r0, #0
  319012:	d103      	bne.n	31901c <_ZN9Character4hideEv+0x18>
  319014:	88a3      	ldrh	r3, [r4, #4]
  319016:	2202      	movs	r2, #2
  319018:	4393      	bics	r3, r2
  31901a:	80a3      	strh	r3, [r4, #4]
  31901c:	6920      	ldr	r0, [r4, #16]
  31901e:	2800      	cmp	r0, #0
  319020:	d003      	beq.n	31902a <_ZN9Character4hideEv+0x26>
  319022:	6803      	ldr	r3, [r0, #0]
  319024:	2100      	movs	r1, #0
  319026:	6c9b      	ldr	r3, [r3, #72]
  319028:	4798      	blx	r3
  31902a:	1c20      	adds	r0, r4, #0
  31902c:	f7f3 fa10 	bl	30c450 <_ZNK9Character8isPlayerEv>
  319030:	2800      	cmp	r0, #0
  319032:	d000      	beq.n	319036 <_ZN9Character4hideEv+0x32>
  319034:	bd70      	pop	{r4, r5, r6, pc}
  319036:	f00a fae5 	bl	323604 <_ZN4Lock11getInstanceEv>
  31903a:	6843      	ldr	r3, [r0, #4]
  31903c:	429c      	cmp	r4, r3
  31903e:	d011      	beq.n	319064 <_ZN9Character4hideEv+0x60>
  319040:	1c20      	adds	r0, r4, #0
  319042:	f775 fb85 	bl	28e750 <_ZNK9Character12isInAVehicleEv>
  319046:	2800      	cmp	r0, #0
  319048:	d1f4      	bne.n	319034 <_ZN9Character4hideEv+0x30>
  31904a:	6a20      	ldr	r0, [r4, #32]
  31904c:	1c21      	adds	r1, r4, #0
  31904e:	6803      	ldr	r3, [r0, #0]
  319050:	68db      	ldr	r3, [r3, #12]
  319052:	4798      	blx	r3
  319054:	4b07      	ldr	r3, [pc, #28]	(319074 <_ZN9Character4hideEv+0x70>)
  319056:	1c21      	adds	r1, r4, #0
  319058:	2202      	movs	r2, #2
  31905a:	58eb      	ldr	r3, [r5, r3]
  31905c:	6818      	ldr	r0, [r3, #0]
  31905e:	f784 fd17 	bl	29da90 <_ZN17GameObjectManager3AddEP11LevelObjecti>
  319062:	e7e7      	b.n	319034 <_ZN9Character4hideEv+0x30>
  319064:	f00a face 	bl	323604 <_ZN4Lock11getInstanceEv>
  319068:	2100      	movs	r1, #0
  31906a:	f00a f867 	bl	32313c <_ZN4Lock9setTargetEP11LevelObject>
  31906e:	e7e7      	b.n	319040 <_ZN9Character4hideEv+0x3c>
  319070:	0035ab7a 	.word	0x0035ab7a
  319074:	000021ac 	.word	0x000021ac
