/* _ZNK7Vehicle9isStoppedEv
 * Vehicle::isStopped() const
 * Annotated retail objdump listing for analysis.
 * Symbol index: 66008
 * Address: 0x00346131  Size: 0x94
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 66008
 * Status: analysis listing
 */

00346130 <_ZNK7Vehicle9isStoppedEv>:
  346130:	b570      	push	{r4, r5, r6, lr}
  346132:	239a      	movs	r3, #154
  346134:	005b      	lsls	r3, r3, #1
  346136:	58c4      	ldr	r4, [r0, r3]
  346138:	4921      	ldr	r1, [pc, #132]	(3461c0 <_ZNK7Vehicle9isStoppedEv+0x90>)
  34613a:	1c05      	adds	r5, r0, #0
  34613c:	1c20      	adds	r0, r4, #0
  34613e:	f738 ef4e 	blx	27efdc <_stack+0x1fefdc>
  346142:	2100      	movs	r1, #0
  346144:	f738 ec1a 	blx	27e97c <_stack+0x1fe97c>
  346148:	2800      	cmp	r0, #0
  34614a:	d008      	beq.n	34615e <_ZNK7Vehicle9isStoppedEv+0x2e>
  34614c:	491c      	ldr	r1, [pc, #112]	(3461c0 <_ZNK7Vehicle9isStoppedEv+0x90>)
  34614e:	1c20      	adds	r0, r4, #0
  346150:	f738 eba8 	blx	27e8a4 <_stack+0x1fe8a4>
  346154:	2100      	movs	r1, #0
  346156:	f738 ee3a 	blx	27edcc <_stack+0x1fedcc>
  34615a:	2800      	cmp	r0, #0
  34615c:	d101      	bne.n	346162 <_ZNK7Vehicle9isStoppedEv+0x32>
  34615e:	2000      	movs	r0, #0
  346160:	bd70      	pop	{r4, r5, r6, pc}
  346162:	239c      	movs	r3, #156
  346164:	005b      	lsls	r3, r3, #1
  346166:	58ec      	ldr	r4, [r5, r3]
  346168:	4915      	ldr	r1, [pc, #84]	(3461c0 <_ZNK7Vehicle9isStoppedEv+0x90>)
  34616a:	1c20      	adds	r0, r4, #0
  34616c:	f738 ef36 	blx	27efdc <_stack+0x1fefdc>
  346170:	2100      	movs	r1, #0
  346172:	f738 ec04 	blx	27e97c <_stack+0x1fe97c>
  346176:	2800      	cmp	r0, #0
  346178:	d0f1      	beq.n	34615e <_ZNK7Vehicle9isStoppedEv+0x2e>
  34617a:	4911      	ldr	r1, [pc, #68]	(3461c0 <_ZNK7Vehicle9isStoppedEv+0x90>)
  34617c:	1c20      	adds	r0, r4, #0
  34617e:	f738 eb92 	blx	27e8a4 <_stack+0x1fe8a4>
  346182:	2100      	movs	r1, #0
  346184:	f738 ee22 	blx	27edcc <_stack+0x1fedcc>
  346188:	2800      	cmp	r0, #0
  34618a:	d0e8      	beq.n	34615e <_ZNK7Vehicle9isStoppedEv+0x2e>
  34618c:	239e      	movs	r3, #158
  34618e:	005b      	lsls	r3, r3, #1
  346190:	58ec      	ldr	r4, [r5, r3]
  346192:	490b      	ldr	r1, [pc, #44]	(3461c0 <_ZNK7Vehicle9isStoppedEv+0x90>)
  346194:	1c20      	adds	r0, r4, #0
  346196:	f738 ef22 	blx	27efdc <_stack+0x1fefdc>
  34619a:	2100      	movs	r1, #0
  34619c:	f738 ebee 	blx	27e97c <_stack+0x1fe97c>
  3461a0:	2800      	cmp	r0, #0
  3461a2:	d0dc      	beq.n	34615e <_ZNK7Vehicle9isStoppedEv+0x2e>
  3461a4:	4906      	ldr	r1, [pc, #24]	(3461c0 <_ZNK7Vehicle9isStoppedEv+0x90>)
  3461a6:	1c20      	adds	r0, r4, #0
  3461a8:	f738 eb7c 	blx	27e8a4 <_stack+0x1fe8a4>
  3461ac:	2100      	movs	r1, #0
  3461ae:	2500      	movs	r5, #0
  3461b0:	f738 ee0c 	blx	27edcc <_stack+0x1fedcc>
  3461b4:	2800      	cmp	r0, #0
  3461b6:	d000      	beq.n	3461ba <_ZNK7Vehicle9isStoppedEv+0x8a>
  3461b8:	2501      	movs	r5, #1
  3461ba:	062d      	lsls	r5, r5, #24
  3461bc:	0e28      	lsrs	r0, r5, #24
  3461be:	e7cf      	b.n	346160 <_ZNK7Vehicle9isStoppedEv+0x30>
  3461c0:	358637bd 	.word	0x358637bd
