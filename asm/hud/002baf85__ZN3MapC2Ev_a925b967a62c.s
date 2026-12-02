/* _ZN3MapC2Ev
 * Map::Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 57837
 * Address: 0x002baf85  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 57837
 * Status: analysis listing
 */

002baf84 <_ZN3MapC2Ev>:
  2baf84:	b530      	push	{r4, r5, lr}
  2baf86:	2100      	movs	r1, #0
  2baf88:	2200      	movs	r2, #0
  2baf8a:	60c1      	str	r1, [r0, #12]
  2baf8c:	6101      	str	r1, [r0, #16]
  2baf8e:	62c1      	str	r1, [r0, #44]
  2baf90:	6301      	str	r1, [r0, #48]
  2baf92:	6341      	str	r1, [r0, #52]
  2baf94:	6381      	str	r1, [r0, #56]
  2baf96:	63c1      	str	r1, [r0, #60]
  2baf98:	6401      	str	r1, [r0, #64]
  2baf9a:	2150      	movs	r1, #80
  2baf9c:	5242      	strh	r2, [r0, r1]
  2baf9e:	4b21      	ldr	r3, [pc, #132]	(2bb024 <_ZN3MapC2Ev+0xa0>)
  2bafa0:	2152      	movs	r1, #82
  2bafa2:	5242      	strh	r2, [r0, r1]
  2bafa4:	6002      	str	r2, [r0, #0]
  2bafa6:	6142      	str	r2, [r0, #20]
  2bafa8:	6182      	str	r2, [r0, #24]
  2bafaa:	61c2      	str	r2, [r0, #28]
  2bafac:	6202      	str	r2, [r0, #32]
  2bafae:	6242      	str	r2, [r0, #36]
  2bafb0:	6282      	str	r2, [r0, #40]
  2bafb2:	64c2      	str	r2, [r0, #76]
  2bafb4:	4a1c      	ldr	r2, [pc, #112]	(2bb028 <_ZN3MapC2Ev+0xa4>)
  2bafb6:	447b      	add	r3, pc
  2bafb8:	b083      	sub	sp, #12
  2bafba:	589b      	ldr	r3, [r3, r2]
  2bafbc:	1c04      	adds	r4, r0, #0
  2bafbe:	ad01      	add	r5, sp, #4
  2bafc0:	6018      	str	r0, [r3, #0]
  2bafc2:	f7c7 fa21 	bl	282408 <_ZN11Application11GetInstanceEv>
  2bafc6:	4b19      	ldr	r3, [pc, #100]	(2bb02c <_ZN3MapC2Ev+0xa8>)
  2bafc8:	58c3      	ldr	r3, [r0, r3]
  2bafca:	1c28      	adds	r0, r5, #0
  2bafcc:	691a      	ldr	r2, [r3, #16]
  2bafce:	23dc      	movs	r3, #220
  2bafd0:	58d1      	ldr	r1, [r2, r3]
  2bafd2:	2207      	movs	r2, #7
  2bafd4:	f185 f8f8 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  2bafd8:	9b01      	ldr	r3, [sp, #4]
  2bafda:	2200      	movs	r2, #0
  2bafdc:	9300      	str	r3, [sp, #0]
  2bafde:	2b00      	cmp	r3, #0
  2bafe0:	d003      	beq.n	2bafea <_ZN3MapC2Ev+0x66>
  2bafe2:	681a      	ldr	r2, [r3, #0]
  2bafe4:	3201      	adds	r2, #1
  2bafe6:	601a      	str	r2, [r3, #0]
  2bafe8:	9a00      	ldr	r2, [sp, #0]
  2bafea:	6ce3      	ldr	r3, [r4, #76]
  2bafec:	4668      	mov	r0, sp
  2bafee:	64e2      	str	r2, [r4, #76]
  2baff0:	9300      	str	r3, [sp, #0]
  2baff2:	f7c8 fde7 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2baff6:	1c28      	adds	r0, r5, #0
  2baff8:	f7c8 fde4 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2baffc:	6ce3      	ldr	r3, [r4, #76]
  2baffe:	2103      	movs	r1, #3
  2bb000:	2200      	movs	r2, #0
  2bb002:	6858      	ldr	r0, [r3, #4]
  2bb004:	f17e f988 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2bb008:	2350      	movs	r3, #80
  2bb00a:	52e0      	strh	r0, [r4, r3]
  2bb00c:	6ce3      	ldr	r3, [r4, #76]
  2bb00e:	2102      	movs	r1, #2
  2bb010:	2200      	movs	r2, #0
  2bb012:	6858      	ldr	r0, [r3, #4]
  2bb014:	f17e f980 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2bb018:	2352      	movs	r3, #82
  2bb01a:	b003      	add	sp, #12
  2bb01c:	52e0      	strh	r0, [r4, r3]
  2bb01e:	1c20      	adds	r0, r4, #0
  2bb020:	bd30      	pop	{r4, r5, pc}
  2bb022:	46c0      	nop			(mov r8, r8)
  2bb024:	003b8bce 	.word	0x003b8bce
  2bb028:	00000a4c 	.word	0x00000a4c
  2bb02c:	000179bc 	.word	0x000179bc
