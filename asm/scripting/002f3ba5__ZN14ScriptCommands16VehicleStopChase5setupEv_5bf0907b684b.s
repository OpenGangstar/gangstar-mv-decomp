/* _ZN14ScriptCommands16VehicleStopChase5setupEv
 * ScriptCommands::VehicleStopChase::setup()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 63905
 * Address: 0x002f3ba5  Size: 0x24
 * Instruction mode: Thumb
 * Gameplay area: scripting
 * Component: unassigned
 * Attribution evidence: symbol scope:ScriptCommands
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 63905
 * Status: analysis listing
 */

002f3ba4 <_ZN14ScriptCommands16VehicleStopChase5setupEv>:
  2f3ba4:	b510      	push	{r4, lr}
  2f3ba6:	1c03      	adds	r3, r0, #0
  2f3ba8:	6959      	ldr	r1, [r3, #20]
  2f3baa:	6840      	ldr	r0, [r0, #4]
  2f3bac:	f7f4 f964 	bl	2e7e78 <_ZNK6Script10findObjectEPKc>
  2f3bb0:	23a0      	movs	r3, #160
  2f3bb2:	009b      	lsls	r3, r3, #2
  2f3bb4:	58c2      	ldr	r2, [r0, r3]
  2f3bb6:	2a00      	cmp	r2, #0
  2f3bb8:	d003      	beq.n	2f3bc2 <_ZN14ScriptCommands16VehicleStopChase5setupEv+0x1e>
  2f3bba:	238a      	movs	r3, #138
  2f3bbc:	00db      	lsls	r3, r3, #3
  2f3bbe:	2100      	movs	r1, #0
  2f3bc0:	54d1      	strb	r1, [r2, r3]
  2f3bc2:	f052 ff6b 	bl	346a9c <_ZN7Vehicle9stopChaseEv>
  2f3bc6:	bd10      	pop	{r4, pc}
