/* _ZN3MapC1Ev
 * Map::Map()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 64854
 * Address: 0x002baed9  Size: 0xac
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:Map
 * Source file candidate: Map.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 64854
 * Status: analysis listing
 */

002baed8 <_ZN3MapC1Ev>:
  2baed8:	b530      	push	{r4, r5, lr}
  2baeda:	2100      	movs	r1, #0
  2baedc:	2200      	movs	r2, #0
  2baede:	60c1      	str	r1, [r0, #12]
  2baee0:	6101      	str	r1, [r0, #16]
  2baee2:	62c1      	str	r1, [r0, #44]
  2baee4:	6301      	str	r1, [r0, #48]
  2baee6:	6341      	str	r1, [r0, #52]
  2baee8:	6381      	str	r1, [r0, #56]
  2baeea:	63c1      	str	r1, [r0, #60]
  2baeec:	6401      	str	r1, [r0, #64]
  2baeee:	2150      	movs	r1, #80
  2baef0:	5242      	strh	r2, [r0, r1]
  2baef2:	4b21      	ldr	r3, [pc, #132]	(2baf78 <_ZN3MapC1Ev+0xa0>)
  2baef4:	2152      	movs	r1, #82
  2baef6:	5242      	strh	r2, [r0, r1]
  2baef8:	6002      	str	r2, [r0, #0]
  2baefa:	6142      	str	r2, [r0, #20]
  2baefc:	6182      	str	r2, [r0, #24]
  2baefe:	61c2      	str	r2, [r0, #28]
  2baf00:	6202      	str	r2, [r0, #32]
  2baf02:	6242      	str	r2, [r0, #36]
  2baf04:	6282      	str	r2, [r0, #40]
  2baf06:	64c2      	str	r2, [r0, #76]
  2baf08:	4a1c      	ldr	r2, [pc, #112]	(2baf7c <_ZN3MapC1Ev+0xa4>)
  2baf0a:	447b      	add	r3, pc
  2baf0c:	b083      	sub	sp, #12
  2baf0e:	589b      	ldr	r3, [r3, r2]
  2baf10:	1c04      	adds	r4, r0, #0
  2baf12:	ad01      	add	r5, sp, #4
  2baf14:	6018      	str	r0, [r3, #0]
  2baf16:	f7c7 fa77 	bl	282408 <_ZN11Application11GetInstanceEv>
  2baf1a:	4b19      	ldr	r3, [pc, #100]	(2baf80 <_ZN3MapC1Ev+0xa8>)
  2baf1c:	58c3      	ldr	r3, [r0, r3]
  2baf1e:	1c28      	adds	r0, r5, #0
  2baf20:	691a      	ldr	r2, [r3, #16]
  2baf22:	23dc      	movs	r3, #220
  2baf24:	58d1      	ldr	r1, [r2, r3]
  2baf26:	2207      	movs	r2, #7
  2baf28:	f185 f94e 	bl	4401c8 <_ZN6glitch5video24CMaterialRendererManager22createMaterialInstanceENS0_15E_MATERIAL_TYPEE>
  2baf2c:	9b01      	ldr	r3, [sp, #4]
  2baf2e:	2200      	movs	r2, #0
  2baf30:	9300      	str	r3, [sp, #0]
  2baf32:	2b00      	cmp	r3, #0
  2baf34:	d003      	beq.n	2baf3e <_ZN3MapC1Ev+0x66>
  2baf36:	681a      	ldr	r2, [r3, #0]
  2baf38:	3201      	adds	r2, #1
  2baf3a:	601a      	str	r2, [r3, #0]
  2baf3c:	9a00      	ldr	r2, [sp, #0]
  2baf3e:	6ce3      	ldr	r3, [r4, #76]
  2baf40:	4668      	mov	r0, sp
  2baf42:	64e2      	str	r2, [r4, #76]
  2baf44:	9300      	str	r3, [sp, #0]
  2baf46:	f7c8 fe3d 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2baf4a:	1c28      	adds	r0, r5, #0
  2baf4c:	f7c8 fe3a 	bl	283bc4 <_ZN5boost13intrusive_ptrIN6glitch5video9CMaterialEED1Ev>
  2baf50:	6ce3      	ldr	r3, [r4, #76]
  2baf52:	2103      	movs	r1, #3
  2baf54:	2200      	movs	r2, #0
  2baf56:	6858      	ldr	r0, [r3, #4]
  2baf58:	f17e f9de 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2baf5c:	2350      	movs	r3, #80
  2baf5e:	52e0      	strh	r0, [r4, r3]
  2baf60:	6ce3      	ldr	r3, [r4, #76]
  2baf62:	2102      	movs	r1, #2
  2baf64:	2200      	movs	r2, #0
  2baf66:	6858      	ldr	r0, [r3, #4]
  2baf68:	f17e f9d6 	bl	439318 <_ZNK6glitch5video17CMaterialRenderer14getParameterIDENS0_23E_SHADER_PARAMETER_TYPEEt>
  2baf6c:	2352      	movs	r3, #82
  2baf6e:	b003      	add	sp, #12
  2baf70:	52e0      	strh	r0, [r4, r3]
  2baf72:	1c20      	adds	r0, r4, #0
  2baf74:	bd30      	pop	{r4, r5, pc}
  2baf76:	46c0      	nop			(mov r8, r8)
  2baf78:	003b8c7a 	.word	0x003b8c7a
  2baf7c:	00000a4c 	.word	0x00000a4c
  2baf80:	000179bc 	.word	0x000179bc
