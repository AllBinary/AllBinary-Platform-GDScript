# Generated Code Do Not Modify
# package org.allbinary.game.layer.waypoint
class_name CollidableWaypointBehavior
extends CollidableRTSBehavior

const jinterfaces_CollidableWaypointBehavior = " "
const jclassname_CollidableWaypointBehavior = "org.allbinary.game.layer.waypoint.CollidableWaypointBehavior"

func jfields_CollidableWaypointBehavior():
    return self

func jinit_CollidableWaypointBehavior_1(collidable):
    super.jinit_CollidableRTSBehavior_1(collidable)
    self.jfields_CollidableWaypointBehavior()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func isCollision_2(ownerLayer, collisionLayer):
    return false

func collide_2(ownerLayer, collisionLayer):
    pass

func isCollisionInterface_2(ownerLayer, collidableInterface):
    return false

func collideInterface_2(ownerLayer, collidableInterface):
    pass

