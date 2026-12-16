# Generated Code Do Not Modify
# package org.allbinary.game.layer
class_name Aggression
extends JObject

const jinterfaces_Aggression = " "
const jclassname_Aggression = "org.allbinary.game.layer.Aggression"
var ram_pAggression = null
var projectile_pAggression = null
var drops_pAggression = null

func jfields_Aggression():
    self.ram_pAggression = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    self.projectile_pAggression = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
    self.drops_pAggression = SmallIntegerSingletonFactory.getInstance_0().getAt_1(0)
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
    return self.ram_pAggression

func setRam_1(ram):
    self.ram_pAggression = ram

func getProjectile_0():
    return self.projectile_pAggression

func setProjectile_1(projectile):
    self.projectile_pAggression = projectile

func getDrops_0():
    return self.drops_pAggression

func setDrops_1(drops):
    self.drops_pAggression = drops

