# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name CollidableVehicleBehavior
extends CollidableDestroyableDamageableBehavior

const jinterfaces_CollidableVehicleBehavior = " "
const jclassname_CollidableVehicleBehavior = "org.allbinary.game.layer.CollidableVehicleBehavior"
var totalImpactVelocity = 0
var halfImpactVelocityX_pCollidableVehicleBehavior = 0
var halfImpactVelocityY_pCollidableVehicleBehavior = 0

func jfields_CollidableVehicleBehavior():
    return self

func jinit_CollidableVehicleBehavior_1(collidable):
    super.jinit_CollidableDestroyableDamageableBehavior_1(collidable)
    self.jfields_CollidableVehicleBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func collide_2(ownerLayer, collidableInterfaceCompositeInterface):
    var collisionTypeFactory = CollisionTypeFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var collisionType = collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(ownerLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(collisionType, collisionTypeFactory.PICKUP):
        var collidableDestroyableDamageableLayer = (ownerLayer)
        collidableDestroyableDamageableLayer.getPickupBehavior_0().doPickupLayer_1(collidableInterfaceCompositeInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    elif J.jsame(collisionType, collisionTypeFactory.COLLISION):
        super.collide_2(ownerLayer, collidableInterfaceCompositeInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        collideVehicle_2(ownerLayer, collidableInterfaceCompositeInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func collideInterface_2(ownerLayer, collidableInterfaceCompositeInterface):
    ForcedLogUtil.log_2("Don't Use Interface Version It Is Slower", self)
    if JThrowable.any_pending and JThrowable.pending != null: return

func collideVehicle_2(ownerLayer, vehiclePropertiesCompositeInterface):
    var ownerVehicleLayerInterface = (ownerLayer)
    var ownerVehicleProperties = ownerVehicleLayerInterface.getVehicleProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var vehicleProperties = vehiclePropertiesCompositeInterface.getVehicleProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var impactVelocityX = (ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0() - vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().getUnscaled_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var impactVelocityY = (ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0() - vehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().getUnscaled_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (impactVelocityX != 0):
        self.halfImpactVelocityX_pCollidableVehicleBehavior = ((impactVelocityX >> (1 & 63)))
        ownerVehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(self.halfImpactVelocityX_pCollidableVehicleBehavior)
        if JThrowable.any_pending and JThrowable.pending != null: return
        vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(self.halfImpactVelocityX_pCollidableVehicleBehavior)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (impactVelocityY != 0):
        self.halfImpactVelocityY_pCollidableVehicleBehavior = ((impactVelocityY >> (1 & 63)))
        ownerVehicleProperties.getVelocityProperties_0().getVelocityYBasicDecimalP_0().addlong_1(self.halfImpactVelocityY_pCollidableVehicleBehavior)
        if JThrowable.any_pending and JThrowable.pending != null: return
        vehicleProperties.getVelocityProperties_0().getVelocityXBasicDecimalP_0().addlong_1(self.halfImpactVelocityY_pCollidableVehicleBehavior)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        pass
    if JThrowable.any_pending and JThrowable.pending != null: return
    collideFriction_1(ownerVehicleLayerInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    collideFriction_1(vehiclePropertiesCompositeInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return
    self.totalImpactVelocity = (impactVelocityX + impactVelocityY)

func collideFriction_1(vehiclePropertiesCompositeInterface):
    var vehicleFrictionProperties = vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVehicleFrictionProperties_0().friction_2(vehiclePropertiesCompositeInterface.getVehicleProperties_0().getVelocityProperties_0(), vehicleFrictionProperties.getCrashFrictionNominator_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

