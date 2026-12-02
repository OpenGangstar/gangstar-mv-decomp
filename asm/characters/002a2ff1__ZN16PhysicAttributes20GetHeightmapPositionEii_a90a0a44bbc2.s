/* _ZN16PhysicAttributes20GetHeightmapPositionEii
 * PhysicAttributes::GetHeightmapPosition(int, int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68721
 * Address: 0x002a2ff1  Size: 0x5c
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:PhysicAttributes
 * Source file candidate: PhysicAttributes.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68721
 * Status: analysis listing
 */

002a2ff0 <_ZN16PhysicAttributes20GetHeightmapPositionEii>:
  2a2ff0:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2a2ff2:	4b13      	ldr	r3, [pc, #76]	(2a3040 <_ZN16PhysicAttributes20GetHeightmapPositionEii+0x50>)
  2a2ff4:	1c04      	adds	r4, r0, #0
  2a2ff6:	4d13      	ldr	r5, [pc, #76]	(2a3044 <_ZN16PhysicAttributes20GetHeightmapPositionEii+0x54>)
  2a2ff8:	4813      	ldr	r0, [pc, #76]	(2a3048 <_ZN16PhysicAttributes20GetHeightmapPositionEii+0x58>)
  2a2ffa:	447b      	add	r3, pc
  2a2ffc:	0089      	lsls	r1, r1, #2
  2a2ffe:	5818      	ldr	r0, [r3, r0]
  2a3000:	595b      	ldr	r3, [r3, r5]
  2a3002:	0052      	lsls	r2, r2, #1
  2a3004:	681b      	ldr	r3, [r3, #0]
  2a3006:	58cb      	ldr	r3, [r1, r3]
  2a3008:	5ad3      	ldrh	r3, [r2, r3]
  2a300a:	005d      	lsls	r5, r3, #1
  2a300c:	18eb      	adds	r3, r5, r3
  2a300e:	6805      	ldr	r5, [r0, #0]
  2a3010:	005b      	lsls	r3, r3, #1
  2a3012:	18ed      	adds	r5, r5, r3
  2a3014:	2302      	movs	r3, #2
  2a3016:	5ee8      	ldrsh	r0, [r5, r3]
  2a3018:	0080      	lsls	r0, r0, #2
  2a301a:	f7db eeba 	blx	27ed90 <_stack+0x1fed90>
  2a301e:	1c06      	adds	r6, r0, #0
  2a3020:	2304      	movs	r3, #4
  2a3022:	5ee8      	ldrsh	r0, [r5, r3]
  2a3024:	f7db eeb4 	blx	27ed90 <_stack+0x1fed90>
  2a3028:	1c07      	adds	r7, r0, #0
  2a302a:	2300      	movs	r3, #0
  2a302c:	5ee8      	ldrsh	r0, [r5, r3]
  2a302e:	0080      	lsls	r0, r0, #2
  2a3030:	f7db eeae 	blx	27ed90 <_stack+0x1fed90>
  2a3034:	6066      	str	r6, [r4, #4]
  2a3036:	6020      	str	r0, [r4, #0]
  2a3038:	60a7      	str	r7, [r4, #8]
  2a303a:	1c20      	adds	r0, r4, #0
  2a303c:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2a303e:	46c0      	nop			(mov r8, r8)
  2a3040:	003d0b8a 	.word	0x003d0b8a
  2a3044:	000024c4 	.word	0x000024c4
  2a3048:	0000250c 	.word	0x0000250c
