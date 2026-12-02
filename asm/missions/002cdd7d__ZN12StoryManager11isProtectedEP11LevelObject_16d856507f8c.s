/* _ZN12StoryManager11isProtectedEP11LevelObject
 * StoryManager::isProtected(LevelObject*)
 * Annotated retail objdump listing for analysis.
 * Symbol index: 60756
 * Address: 0x002cdd7d  Size: 0x1e
 * Instruction mode: Thumb
 * Gameplay area: missions
 * Component: unassigned
 * Attribution evidence: symbol scope:StoryManager
 * Source file candidate: StoryManager.cpp
 * Section: .text
 * Local source marker: unassigned
 * Alias local source evidence: []
 * Alias symbol indices: 60756
 * Status: analysis listing
 */

002cdd7c <_ZN12StoryManager11isProtectedEP11LevelObject>:
  2cdd7c:	6a43      	ldr	r3, [r0, #36]
  2cdd7e:	6a80      	ldr	r0, [r0, #40]
  2cdd80:	4283      	cmp	r3, r0
  2cdd82:	d103      	bne.n	2cdd8c <_ZN12StoryManager11isProtectedEP11LevelObject+0x10>
  2cdd84:	e007      	b.n	2cdd96 <_ZN12StoryManager11isProtectedEP11LevelObject+0x1a>
  2cdd86:	3308      	adds	r3, #8
  2cdd88:	4283      	cmp	r3, r0
  2cdd8a:	d004      	beq.n	2cdd96 <_ZN12StoryManager11isProtectedEP11LevelObject+0x1a>
  2cdd8c:	681a      	ldr	r2, [r3, #0]
  2cdd8e:	428a      	cmp	r2, r1
  2cdd90:	d1f9      	bne.n	2cdd86 <_ZN12StoryManager11isProtectedEP11LevelObject+0xa>
  2cdd92:	2001      	movs	r0, #1
  2cdd94:	e000      	b.n	2cdd98 <_ZN12StoryManager11isProtectedEP11LevelObject+0x1c>
  2cdd96:	2000      	movs	r0, #0
  2cdd98:	4770      	bx	lr
