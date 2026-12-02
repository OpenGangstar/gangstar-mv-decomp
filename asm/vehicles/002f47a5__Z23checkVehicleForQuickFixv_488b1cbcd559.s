/* _Z23checkVehicleForQuickFixv
 * checkVehicleForQuickFix()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 46997
 * Address: 0x002f47a5  Size: 0x38
 * Instruction mode: Thumb
 * Gameplay area: vehicles
 * Component: unassigned
 * Attribution evidence: symbol scope:checkVehicleForQuickFix; source-marker subsystem differs:scripting
 * Source file candidate: ScriptCommands.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 46997
 * Status: analysis listing
 */

002f47a4 <_Z23checkVehicleForQuickFixv>:
  2f47a4:	b510      	push	{r4, lr}
  2f47a6:	4b0b      	ldr	r3, [pc, #44]	(2f47d4 <_Z23checkVehicleForQuickFixv+0x30>)
  2f47a8:	4a0b      	ldr	r2, [pc, #44]	(2f47d8 <_Z23checkVehicleForQuickFixv+0x34>)
  2f47aa:	447b      	add	r3, pc
  2f47ac:	589b      	ldr	r3, [r3, r2]
  2f47ae:	681a      	ldr	r2, [r3, #0]
  2f47b0:	23e1      	movs	r3, #225
  2f47b2:	00db      	lsls	r3, r3, #3
  2f47b4:	58d4      	ldr	r4, [r2, r3]
  2f47b6:	2c00      	cmp	r4, #0
  2f47b8:	d00a      	beq.n	2f47d0 <_Z23checkVehicleForQuickFixv+0x2c>
  2f47ba:	6822      	ldr	r2, [r4, #0]
  2f47bc:	2384      	movs	r3, #132
  2f47be:	1c20      	adds	r0, r4, #0
  2f47c0:	58d3      	ldr	r3, [r2, r3]
  2f47c2:	4798      	blx	r3
  2f47c4:	2809      	cmp	r0, #9
  2f47c6:	dc03      	bgt.n	2f47d0 <_Z23checkVehicleForQuickFixv+0x2c>
  2f47c8:	1c20      	adds	r0, r4, #0
  2f47ca:	2101      	movs	r1, #1
  2f47cc:	f059 fdc8 	bl	34e360 <_ZN7Vehicle6repairEb>
  2f47d0:	bd10      	pop	{r4, pc}
  2f47d2:	46c0      	nop			(mov r8, r8)
  2f47d4:	0037f3da 	.word	0x0037f3da
  2f47d8:	00002844 	.word	0x00002844
