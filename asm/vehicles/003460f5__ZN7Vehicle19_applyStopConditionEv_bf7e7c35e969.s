/* _ZN7Vehicle19_applyStopConditionEv
 * Vehicle::_applyStopCondition()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 70980
 * Address: 0x003460f5  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Vehicle
 * Source file candidate: Vehicle.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 70980
 * Status: analysis listing
 */

003460f4 <_ZN7Vehicle19_applyStopConditionEv>:
  3460f4:	b510      	push	{r4, lr}
  3460f6:	4b0c      	ldr	r3, [pc, #48]	(346128 <_ZN7Vehicle19_applyStopConditionEv+0x34>)
  3460f8:	1c04      	adds	r4, r0, #0
  3460fa:	5cc3      	ldrb	r3, [r0, r3]
  3460fc:	07da      	lsls	r2, r3, #31
  3460fe:	d40c      	bmi.n	34611a <_ZN7Vehicle19_applyStopConditionEv+0x26>
  346100:	23f5      	movs	r3, #245
  346102:	009b      	lsls	r3, r3, #2
  346104:	21fc      	movs	r1, #252
  346106:	58c0      	ldr	r0, [r0, r3]
  346108:	0589      	lsls	r1, r1, #22
  34610a:	f738 ee60 	blx	27edcc <_stack+0x1fedcc>
  34610e:	2800      	cmp	r0, #0
  346110:	d003      	beq.n	34611a <_ZN7Vehicle19_applyStopConditionEv+0x26>
  346112:	4b06      	ldr	r3, [pc, #24]	(34612c <_ZN7Vehicle19_applyStopConditionEv+0x38>)
  346114:	5ce3      	ldrb	r3, [r4, r3]
  346116:	2b00      	cmp	r3, #0
  346118:	d100      	bne.n	34611c <_ZN7Vehicle19_applyStopConditionEv+0x28>
  34611a:	bd10      	pop	{r4, pc}
  34611c:	6822      	ldr	r2, [r4, #0]
  34611e:	23a4      	movs	r3, #164
  346120:	1c20      	adds	r0, r4, #0
  346122:	58d3      	ldr	r3, [r2, r3]
  346124:	4798      	blx	r3
  346126:	e7f8      	b.n	34611a <_ZN7Vehicle19_applyStopConditionEv+0x26>
  346128:	00000225 	.word	0x00000225
  34612c:	000001a9 	.word	0x000001a9
