/* _ZN11CHudManager5blinkEi
 * CHudManager::blink(int)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 53060
 * Address: 0x002b5c05  Size: 0xcc
 * Instruction mode: Thumb
 * Gameplay area: hud
 * Component: unassigned
 * Attribution evidence: symbol scope:CHudManager
 * Source file candidate: CHudManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 53060
 * Status: analysis listing
 */

002b5c04 <_ZN11CHudManager5blinkEi>:
  2b5c04:	b510      	push	{r4, lr}
  2b5c06:	4b30      	ldr	r3, [pc, #192]	(2b5cc8 <_ZN11CHudManager5blinkEi+0xc4>)
  2b5c08:	1c04      	adds	r4, r0, #0
  2b5c0a:	447b      	add	r3, pc
  2b5c0c:	2909      	cmp	r1, #9
  2b5c0e:	d80a      	bhi.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5c10:	4a2e      	ldr	r2, [pc, #184]	(2b5ccc <_ZN11CHudManager5blinkEi+0xc8>)
  2b5c12:	0089      	lsls	r1, r1, #2
  2b5c14:	189b      	adds	r3, r3, r2
  2b5c16:	585a      	ldr	r2, [r3, r1]
  2b5c18:	18d3      	adds	r3, r2, r3
  2b5c1a:	469f      	mov	pc, r3
  2b5c1c:	6fc0      	ldr	r0, [r0, #124]
  2b5c1e:	2101      	movs	r1, #1
  2b5c20:	2201      	movs	r2, #1
  2b5c22:	f004 fe89 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c26:	bd10      	pop	{r4, pc}
  2b5c28:	6f00      	ldr	r0, [r0, #112]
  2b5c2a:	2101      	movs	r1, #1
  2b5c2c:	2200      	movs	r2, #0
  2b5c2e:	f004 fe83 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c32:	e7f8      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5c34:	6a80      	ldr	r0, [r0, #40]
  2b5c36:	2101      	movs	r1, #1
  2b5c38:	2200      	movs	r2, #0
  2b5c3a:	f004 fe7d 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c3e:	e7f2      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5c40:	6d80      	ldr	r0, [r0, #88]
  2b5c42:	2101      	movs	r1, #1
  2b5c44:	2200      	movs	r2, #0
  2b5c46:	f004 fe77 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c4a:	6ae0      	ldr	r0, [r4, #44]
  2b5c4c:	2101      	movs	r1, #1
  2b5c4e:	2200      	movs	r2, #0
  2b5c50:	f004 fe72 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c54:	e7e7      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5c56:	6d40      	ldr	r0, [r0, #84]
  2b5c58:	2101      	movs	r1, #1
  2b5c5a:	2200      	movs	r2, #0
  2b5c5c:	f004 fe6c 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c60:	6ba0      	ldr	r0, [r4, #56]
  2b5c62:	2101      	movs	r1, #1
  2b5c64:	2200      	movs	r2, #0
  2b5c66:	f004 fe67 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c6a:	6c20      	ldr	r0, [r4, #64]
  2b5c6c:	2101      	movs	r1, #1
  2b5c6e:	2200      	movs	r2, #0
  2b5c70:	f004 fe62 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c74:	6be0      	ldr	r0, [r4, #60]
  2b5c76:	2101      	movs	r1, #1
  2b5c78:	2200      	movs	r2, #0
  2b5c7a:	f004 fe5d 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c7e:	6c60      	ldr	r0, [r4, #68]
  2b5c80:	2101      	movs	r1, #1
  2b5c82:	2200      	movs	r2, #0
  2b5c84:	f004 fe58 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c88:	e7cd      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5c8a:	6d00      	ldr	r0, [r0, #80]
  2b5c8c:	2101      	movs	r1, #1
  2b5c8e:	2200      	movs	r2, #0
  2b5c90:	f004 fe52 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5c94:	e7c7      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5c96:	6c80      	ldr	r0, [r0, #72]
  2b5c98:	2101      	movs	r1, #1
  2b5c9a:	2201      	movs	r2, #1
  2b5c9c:	f004 fe4c 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5ca0:	e7c1      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5ca2:	6cc0      	ldr	r0, [r0, #76]
  2b5ca4:	2101      	movs	r1, #1
  2b5ca6:	2201      	movs	r2, #1
  2b5ca8:	f004 fe46 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5cac:	e7bb      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5cae:	23d0      	movs	r3, #208
  2b5cb0:	58c0      	ldr	r0, [r0, r3]
  2b5cb2:	2101      	movs	r1, #1
  2b5cb4:	2200      	movs	r2, #0
  2b5cb6:	f004 fe3f 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5cba:	e7b4      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5cbc:	6ec0      	ldr	r0, [r0, #108]
  2b5cbe:	2101      	movs	r1, #1
  2b5cc0:	2200      	movs	r2, #0
  2b5cc2:	f004 fe39 	bl	2ba938 <_ZN10HudElement5blinkEbb>
  2b5cc6:	e7ae      	b.n	2b5c26 <_ZN11CHudManager5blinkEi+0x22>
  2b5cc8:	003bdf7a 	.word	0x003bdf7a
  2b5ccc:	fff45c24 	.word	0xfff45c24
