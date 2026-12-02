/* _ZN20AnimatorTreeSelector19enableInterpolationEb
 * AnimatorTreeSelector::enableInterpolation(bool)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 68838
 * Address: 0x00332c59  Size: 0xa0
 * Instruction mode: Thumb
 * Gameplay area: characters
 * Component: unassigned
 * Attribution evidence: symbol scope:AnimatorTreeSelector
 * Source file candidate: AnimatorTree.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 68838
 * Status: analysis listing
 */

00332c58 <_ZN20AnimatorTreeSelector19enableInterpolationEb>:
  332c58:	2301      	movs	r3, #1
  332c5a:	4059      	eors	r1, r3
  332c5c:	6843      	ldr	r3, [r0, #4]
  332c5e:	0609      	lsls	r1, r1, #24
  332c60:	0e09      	lsrs	r1, r1, #24
  332c62:	685b      	ldr	r3, [r3, #4]
  332c64:	68da      	ldr	r2, [r3, #12]
  332c66:	428a      	cmp	r2, r1
  332c68:	d045      	beq.n	332cf6 <_ZN20AnimatorTreeSelector19enableInterpolationEb+0x9e>
  332c6a:	60d9      	str	r1, [r3, #12]
  332c6c:	68c3      	ldr	r3, [r0, #12]
  332c6e:	2b00      	cmp	r3, #0
  332c70:	d005      	beq.n	332c7e <_ZN20AnimatorTreeSelector19enableInterpolationEb+0x26>
  332c72:	68da      	ldr	r2, [r3, #12]
  332c74:	60d1      	str	r1, [r2, #12]
  332c76:	695a      	ldr	r2, [r3, #20]
  332c78:	60d1      	str	r1, [r2, #12]
  332c7a:	685b      	ldr	r3, [r3, #4]
  332c7c:	60d9      	str	r1, [r3, #12]
  332c7e:	6883      	ldr	r3, [r0, #8]
  332c80:	2b00      	cmp	r3, #0
  332c82:	d005      	beq.n	332c90 <_ZN20AnimatorTreeSelector19enableInterpolationEb+0x38>
  332c84:	68da      	ldr	r2, [r3, #12]
  332c86:	60d1      	str	r1, [r2, #12]
  332c88:	695a      	ldr	r2, [r3, #20]
  332c8a:	60d1      	str	r1, [r2, #12]
  332c8c:	685b      	ldr	r3, [r3, #4]
  332c8e:	60d9      	str	r1, [r3, #12]
  332c90:	6903      	ldr	r3, [r0, #16]
  332c92:	2b00      	cmp	r3, #0
  332c94:	d009      	beq.n	332caa <_ZN20AnimatorTreeSelector19enableInterpolationEb+0x52>
  332c96:	695a      	ldr	r2, [r3, #20]
  332c98:	60d1      	str	r1, [r2, #12]
  332c9a:	69da      	ldr	r2, [r3, #28]
  332c9c:	60d1      	str	r1, [r2, #12]
  332c9e:	68da      	ldr	r2, [r3, #12]
  332ca0:	60d1      	str	r1, [r2, #12]
  332ca2:	6a5a      	ldr	r2, [r3, #36]
  332ca4:	60d1      	str	r1, [r2, #12]
  332ca6:	685b      	ldr	r3, [r3, #4]
  332ca8:	60d9      	str	r1, [r3, #12]
  332caa:	6943      	ldr	r3, [r0, #20]
  332cac:	2b00      	cmp	r3, #0
  332cae:	d00d      	beq.n	332ccc <_ZN20AnimatorTreeSelector19enableInterpolationEb+0x74>
  332cb0:	68da      	ldr	r2, [r3, #12]
  332cb2:	60d1      	str	r1, [r2, #12]
  332cb4:	6a5a      	ldr	r2, [r3, #36]
  332cb6:	60d1      	str	r1, [r2, #12]
  332cb8:	6ada      	ldr	r2, [r3, #44]
  332cba:	60d1      	str	r1, [r2, #12]
  332cbc:	69da      	ldr	r2, [r3, #28]
  332cbe:	60d1      	str	r1, [r2, #12]
  332cc0:	6b5a      	ldr	r2, [r3, #52]
  332cc2:	60d1      	str	r1, [r2, #12]
  332cc4:	695a      	ldr	r2, [r3, #20]
  332cc6:	60d1      	str	r1, [r2, #12]
  332cc8:	685b      	ldr	r3, [r3, #4]
  332cca:	60d9      	str	r1, [r3, #12]
  332ccc:	6983      	ldr	r3, [r0, #24]
  332cce:	2b00      	cmp	r3, #0
  332cd0:	d011      	beq.n	332cf6 <_ZN20AnimatorTreeSelector19enableInterpolationEb+0x9e>
  332cd2:	695a      	ldr	r2, [r3, #20]
  332cd4:	60d1      	str	r1, [r2, #12]
  332cd6:	6ada      	ldr	r2, [r3, #44]
  332cd8:	60d1      	str	r1, [r2, #12]
  332cda:	6b5a      	ldr	r2, [r3, #52]
  332cdc:	60d1      	str	r1, [r2, #12]
  332cde:	6a5a      	ldr	r2, [r3, #36]
  332ce0:	60d1      	str	r1, [r2, #12]
  332ce2:	6bda      	ldr	r2, [r3, #60]
  332ce4:	60d1      	str	r1, [r2, #12]
  332ce6:	69da      	ldr	r2, [r3, #28]
  332ce8:	60d1      	str	r1, [r2, #12]
  332cea:	68da      	ldr	r2, [r3, #12]
  332cec:	60d1      	str	r1, [r2, #12]
  332cee:	6c5a      	ldr	r2, [r3, #68]
  332cf0:	60d1      	str	r1, [r2, #12]
  332cf2:	685b      	ldr	r3, [r3, #4]
  332cf4:	60d9      	str	r1, [r3, #12]
  332cf6:	4770      	bx	lr
