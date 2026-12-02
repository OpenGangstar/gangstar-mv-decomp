/* _ZN10HelicopterD1Ev
 * Helicopter::~Helicopter()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 65469
 * Address: 0x00340969  Size: 0x28
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:Helicopter
 * Source file candidate: Helicopter.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 65469
 * Status: analysis listing
 */

00340968 <_ZN10HelicopterD1Ev>:
  340968:	b510      	push	{r4, lr}
  34096a:	4b07      	ldr	r3, [pc, #28]	(340988 <_ZN10HelicopterD1Ev+0x20>)
  34096c:	4a07      	ldr	r2, [pc, #28]	(34098c <_ZN10HelicopterD1Ev+0x24>)
  34096e:	1c04      	adds	r4, r0, #0
  340970:	447b      	add	r3, pc
  340972:	589a      	ldr	r2, [r3, r2]
  340974:	1c13      	adds	r3, r2, #0
  340976:	32a9      	adds	r2, #169
  340978:	3308      	adds	r3, #8
  34097a:	32ff      	adds	r2, #255
  34097c:	6003      	str	r3, [r0, #0]
  34097e:	62c2      	str	r2, [r0, #44]
  340980:	f00c fc4e 	bl	34d220 <_ZN7VehicleD2Ev>
  340984:	1c20      	adds	r0, r4, #0
  340986:	bd10      	pop	{r4, pc}
  340988:	00333214 	.word	0x00333214
  34098c:	00000878 	.word	0x00000878
