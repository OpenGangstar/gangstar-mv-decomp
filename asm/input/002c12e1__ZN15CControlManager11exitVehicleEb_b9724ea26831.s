/* _ZN15CControlManager11exitVehicleEb
 * CControlManager::exitVehicle(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63785
 * Address: 0x002c12e1  Size: 0x3c
 * Instruction mode: Thumb
 * Gameplay area: input
 * Component: unassigned
 * Attribution evidence: symbol scope:CControlManager
 * Source file candidate: CControlManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63785
 * Status: analysis listing
 */

002c12e0 <_ZN15CControlManager11exitVehicleEb>:
  2c12e0:	b510      	push	{r4, lr}
  2c12e2:	4b0b      	ldr	r3, [pc, #44]	(2c1310 <_ZN15CControlManager11exitVehicleEb+0x30>)
  2c12e4:	4a0b      	ldr	r2, [pc, #44]	(2c1314 <_ZN15CControlManager11exitVehicleEb+0x34>)
  2c12e6:	7681      	strb	r1, [r0, #26]
  2c12e8:	447b      	add	r3, pc
  2c12ea:	589a      	ldr	r2, [r3, r2]
  2c12ec:	6811      	ldr	r1, [r2, #0]
  2c12ee:	4a0a      	ldr	r2, [pc, #40]	(2c1318 <_ZN15CControlManager11exitVehicleEb+0x38>)
  2c12f0:	589b      	ldr	r3, [r3, r2]
  2c12f2:	681a      	ldr	r2, [r3, #0]
  2c12f4:	1d13      	adds	r3, r2, #4
  2c12f6:	1e54      	subs	r4, r2, #1
  2c12f8:	41a2      	sbcs	r2, r4
  2c12fa:	4252      	negs	r2, r2
  2c12fc:	4013      	ands	r3, r2
  2c12fe:	229c      	movs	r2, #156
  2c1300:	588a      	ldr	r2, [r1, r2]
  2c1302:	2a00      	cmp	r2, #0
  2c1304:	d000      	beq.n	2c1308 <_ZN15CControlManager11exitVehicleEb+0x28>
  2c1306:	6653      	str	r3, [r2, #100]
  2c1308:	2100      	movs	r1, #0
  2c130a:	f7ff ffa1 	bl	2c1250 <_ZN15CControlManager5enterEi>
  2c130e:	bd10      	pop	{r4, pc}
  2c1310:	003b289c 	.word	0x003b289c
  2c1314:	000034a4 	.word	0x000034a4
  2c1318:	00002844 	.word	0x00002844
