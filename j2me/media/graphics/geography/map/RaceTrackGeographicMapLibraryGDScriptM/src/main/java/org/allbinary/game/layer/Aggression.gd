# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name Aggression
extends JObject

const jinterfaces_Aggression = " "
const jclassname_Aggression = "org.allbinary.game.layer.Aggression"
var ram = null
var projectile = null
var drops = null

func jfields_Aggression():
    self.ram = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    self.projectile = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    self.drops = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    return self

func jinit_Aggression_3(ram, projectile, drops):
    super.jinit_JObject_0()
    self.jfields_Aggression()
    setRam_1(ram)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setProjectile_1(projectile)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDrops_1(drops)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getRam_0():
    return self.ram

func setRam_1(ram):
    self.ram = ram

func getProjectile_0():
    return self.projectile

func setProjectile_1(projectile):
    self.projectile = projectile

func getDrops_0():
    return self.drops

func setDrops_1(drops):
    self.drops = drops

