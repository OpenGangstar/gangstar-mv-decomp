/* _ZN11CHudManagerC1Ev
 * CHudManager::CHudManager()
 * Annotated retail objdump listing for analysis.
 * Symbol index: 67057
 * Address: 0x002b6aa5  Size: 0xbc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 67057
 * Status: analysis listing
 */

002b6aa4 <_ZN11CHudManagerC1Ev>:
  2b6aa4:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
  2b6aa6:	4b2a      	ldr	r3, [pc, #168]	(2b6b50 <_ZN11CHudManagerC1Ev+0xac>)
  2b6aa8:	4a2a      	ldr	r2, [pc, #168]	(2b6b54 <_ZN11CHudManagerC1Ev+0xb0>)
  2b6aaa:	4e2b      	ldr	r6, [pc, #172]	(2b6b58 <_ZN11CHudManagerC1Ev+0xb4>)
  2b6aac:	447b      	add	r3, pc
  2b6aae:	589a      	ldr	r2, [r3, r2]
  2b6ab0:	2500      	movs	r5, #0
  2b6ab2:	199e      	adds	r6, r3, r6
  2b6ab4:	3208      	adds	r2, #8
  2b6ab6:	1c04      	adds	r4, r0, #0
  2b6ab8:	6045      	str	r5, [r0, #4]
  2b6aba:	6002      	str	r2, [r0, #0]
  2b6abc:	1c31      	adds	r1, r6, #0
  2b6abe:	223d      	movs	r2, #61
  2b6ac0:	2018      	movs	r0, #24
  2b6ac2:	2301      	movs	r3, #1
  2b6ac4:	f7ca fd2c 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6ac8:	1c21      	adds	r1, r4, #0
  2b6aca:	1c07      	adds	r7, r0, #0
  2b6acc:	f001 f83c 	bl	2b7b48 <_ZN11CWalkingHudC1EP11CHudManager>
  2b6ad0:	60a7      	str	r7, [r4, #8]
  2b6ad2:	1c31      	adds	r1, r6, #0
  2b6ad4:	223e      	movs	r2, #62
  2b6ad6:	2301      	movs	r3, #1
  2b6ad8:	2018      	movs	r0, #24
  2b6ada:	f7ca fd21 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6ade:	1c21      	adds	r1, r4, #0
  2b6ae0:	1c07      	adds	r7, r0, #0
  2b6ae2:	f7fe f87d 	bl	2b4be0 <_ZN11CDrivingHudC1EP11CHudManager>
  2b6ae6:	60e7      	str	r7, [r4, #12]
  2b6ae8:	1c31      	adds	r1, r6, #0
  2b6aea:	223f      	movs	r2, #63
  2b6aec:	2301      	movs	r3, #1
  2b6aee:	2018      	movs	r0, #24
  2b6af0:	f7ca fd16 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6af4:	1c21      	adds	r1, r4, #0
  2b6af6:	1c07      	adds	r7, r0, #0
  2b6af8:	f7fe fb82 	bl	2b5200 <_ZN10CFlyingHudC1EP11CHudManager>
  2b6afc:	6127      	str	r7, [r4, #16]
  2b6afe:	1c31      	adds	r1, r6, #0
  2b6b00:	2240      	movs	r2, #64
  2b6b02:	2301      	movs	r3, #1
  2b6b04:	2018      	movs	r0, #24
  2b6b06:	f7ca fd0b 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6b0a:	1c21      	adds	r1, r4, #0
  2b6b0c:	1c07      	adds	r7, r0, #0
  2b6b0e:	f001 fa87 	bl	2b8020 <_ZN10CSniperHudC1EP11CHudManager>
  2b6b12:	6167      	str	r7, [r4, #20]
  2b6b14:	1c31      	adds	r1, r6, #0
  2b6b16:	2241      	movs	r2, #65
  2b6b18:	2301      	movs	r3, #1
  2b6b1a:	2018      	movs	r0, #24
  2b6b1c:	f7ca fd00 	bl	281520 <_Z11CustomAllocjPKcii>
  2b6b20:	1c21      	adds	r1, r4, #0
  2b6b22:	1c06      	adds	r6, r0, #0
  2b6b24:	f7fd fee0 	bl	2b48e8 <_ZN10CCameraHudC1EP11CHudManager>
  2b6b28:	2380      	movs	r3, #128
  2b6b2a:	041b      	lsls	r3, r3, #16
  2b6b2c:	61e3      	str	r3, [r4, #28]
  2b6b2e:	4b0b      	ldr	r3, [pc, #44]	(2b6b5c <_ZN11CHudManagerC1Ev+0xb8>)
  2b6b30:	61a6      	str	r6, [r4, #24]
  2b6b32:	1c20      	adds	r0, r4, #0
  2b6b34:	6223      	str	r3, [r4, #32]
  2b6b36:	23d4      	movs	r3, #212
  2b6b38:	50e5      	str	r5, [r4, r3]
  2b6b3a:	23d8      	movs	r3, #216
  2b6b3c:	50e5      	str	r5, [r4, r3]
  2b6b3e:	23dc      	movs	r3, #220
  2b6b40:	50e5      	str	r5, [r4, r3]
  2b6b42:	23e0      	movs	r3, #224
  2b6b44:	50e5      	str	r5, [r4, r3]
  2b6b46:	23e4      	movs	r3, #228
  2b6b48:	50e5      	str	r5, [r4, r3]
  2b6b4a:	23e8      	movs	r3, #232
  2b6b4c:	54e5      	strb	r5, [r4, r3]
  2b6b4e:	bdf8      	pop	{r3, r4, r5, r6, r7, pc}
  2b6b50:	003bd0d8 	.word	0x003bd0d8
  2b6b54:	0000109c 	.word	0x0000109c
  2b6b58:	fff45d3c 	.word	0xfff45d3c
  2b6b5c:	0000c004 	.word	0x0000c004
