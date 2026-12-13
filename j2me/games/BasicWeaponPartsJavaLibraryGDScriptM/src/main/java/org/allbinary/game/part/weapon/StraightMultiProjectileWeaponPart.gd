# Generated Code Do Not Modify
# package org.allbinary.game.part.weapon
class_name StraightMultiProjectileWeaponPart
extends BasicWeaponPart

const jinterfaces_StraightMultiProjectileWeaponPart = " "
const jclassname_StraightMultiProjectileWeaponPart = "org.allbinary.game.part.weapon.StraightMultiProjectileWeaponPart"
var weaponLayerCircularStaticPool = null
var total = 0
var noDecimalTrigTable = null

func jfields_StraightMultiProjectileWeaponPart():
    self.noDecimalTrigTable = NoDecimalTrigTable.getInstance_0()
    return self

static func createStraightMultiProjectileWeaponPart_2(animationInterface, weaponLayerCircularStaticPool):
    return StraightMultiProjectileWeaponPart.new().jinit_StraightMultiProjectileWeaponPart_7(animationInterface, AllBinaryLayer.jget_NULL_ALLBINARY_LAYER(), weaponLayerCircularStaticPool, 2, WeaponProperties.jget_NULL_WEAPON_PROPERTIES(), NoScoreable.getInstance_0(), RelativeRelationship.jget_NULL_RELATIVE_RELATIONSHIP())

func jinit_StraightMultiProjectileWeaponPart_7(animationInterface, sourceLayerInterface, weaponLayerCircularStaticPool, total, weaponProperties, scoreableInterface, relativeRelationship):
    super.jinit_BasicWeaponPart_5(animationInterface, sourceLayerInterface, weaponProperties, scoreableInterface, relativeRelationship)
    self.jfields_StraightMultiProjectileWeaponPart()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.total = total
    self.weaponLayerCircularStaticPool = weaponLayerCircularStaticPool
    return self

func processScore_5(allbinaryLayerManager, angle, otherAngle, weaponProperties, scoreableInterface):
    var sourceLayerInterface = getOwnerLayerInterface_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var reducedWidth = (J.jdiv((((int(sourceLayerInterface.getWidth_0() * 8) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 10))
    if JThrowable.any_pending and JThrowable.pending != null: return
    var halfWidth = ((reducedWidth >> (1 & 31)))
    var x = self.relativeRelationship.getX_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var y = self.relativeRelationship.getY_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var sine = 0
    var beamX = 0
    var cosine = 0
    var beamY = 0
    var weaponLayer = null
    var increment = J.jdiv(reducedWidth, ((((int(self.total - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
    var next = (((int(-halfWidth) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
    if true:
        var index = 0
        while (index < self.total):
            sine = ((next * self.noDecimalTrigTable.sin_1(J.jd2i(angle))))
            if JThrowable.any_pending and JThrowable.pending != null: return
            beamX = J.jd2i((J.jdiv(sine, self.noDecimalTrigTable.SCALE)))
            cosine = ((next * self.noDecimalTrigTable.cos_1(J.jd2i(angle))))
            if JThrowable.any_pending and JThrowable.pending != null: return
            beamY = (((int(-J.jd2i((J.jdiv(cosine, self.noDecimalTrigTable.SCALE)))) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            weaponLayer = self.weaponLayerCircularStaticPool.getInstanceWeaponLayer_8(sourceLayerInterface, (((int(x + beamX) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), (((int(y + beamY) + 0x80000000) & 0xFFFFFFFF) - 0x80000000), 0, J.jd2i(angle), J.jd2i(otherAngle), weaponProperties, scoreableInterface)
            if JThrowable.any_pending and JThrowable.pending != null: return
            allbinaryLayerManager.append_1(weaponLayer)
            if JThrowable.any_pending and JThrowable.pending != null: return
            next = (((int(next + increment) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)
            index = J.jint(index + 1)
    if JThrowable.any_pending and JThrowable.pending != null: return

