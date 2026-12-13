# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name CollidableRTSBehavior
extends CollidableDestroyableDamageableBehavior

const jinterfaces_CollidableRTSBehavior = " "
const jclassname_CollidableRTSBehavior = "org.allbinary.game.layer.CollidableRTSBehavior"

func jfields_CollidableRTSBehavior():
    return self

func jinit_CollidableRTSBehavior_1(collidable):
    super.jinit_CollidableDestroyableDamageableBehavior_1(collidable)
    self.jfields_CollidableRTSBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isCollision_2(ownerLayer, collidableInterfaceCompositeInterface):
    var collisionTypeFactory = CollisionTypeFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var collisionType = collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(ownerLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if J.jsame(collisionType, collisionTypeFactory.PICKUP):
        pass
    elif J.jsame(collisionType, collisionTypeFactory.COLLISION):
        return super.isCollision_2(ownerLayer, collidableInterfaceCompositeInterface)
    else:
        if ((((collidableInterfaceCompositeInterface.getX2_0() <= ownerLayer.getXP_0()) or (collidableInterfaceCompositeInterface.getY2_0() <= ownerLayer.getYP_0())) or (collidableInterfaceCompositeInterface.getYP_0() >= ownerLayer.getY2_0())) or (collidableInterfaceCompositeInterface.getXP_0() >= ownerLayer.getX2_0())):
            return false
        else:
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func collide_2(ownerLayer, collidableInterfaceCompositeInterface):
    var collisionTypeFactory = CollisionTypeFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var collisionType = collidableInterfaceCompositeInterface.getCollidableInferface_0().getCollisionTypeWith_1(ownerLayer)
    if JThrowable.any_pending and JThrowable.pending != null: return
    if J.jsame(collisionType, collisionTypeFactory.PICKUP):
        pass
    elif J.jsame(collisionType, collisionTypeFactory.COLLISION):
        super.collide_2(ownerLayer, collidableInterfaceCompositeInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    else:
        collideNone_2(ownerLayer, collidableInterfaceCompositeInterface)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return

func collideNone_2(ownerLayer, collidableInterface):
    pass

