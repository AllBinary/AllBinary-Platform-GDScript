# Generated Code Do Not Modify
# package org.allbinary.game.rts.technology
class_name UnitTechnologySingletonFactory
extends JObject

const jinterfaces_UnitTechnologySingletonFactory = " "
const jclassname_UnitTechnologySingletonFactory = "org.allbinary.game.rts.technology.UnitTechnologySingletonFactory"
var damage_pUnitTechnologySingletonFactory = 0
var health_pUnitTechnologySingletonFactory = 0
var reload_pUnitTechnologySingletonFactory = 0
var repair_pUnitTechnologySingletonFactory = 0
var speed_pUnitTechnologySingletonFactory = 0
static var instance = null
static func jget_instance():
    jclinit_UnitTechnologySingletonFactory()
    return instance
static func jset_instance(value):
    jclinit_UnitTechnologySingletonFactory()
    instance = value
    return value

static var jclinitstate_UnitTechnologySingletonFactory = false
static func jclinit_UnitTechnologySingletonFactory():
    if jclinitstate_UnitTechnologySingletonFactory:
        return
    jclinitstate_UnitTechnologySingletonFactory = true
    instance = UnitTechnologySingletonFactory.new().jinit_UnitTechnologySingletonFactory_0()

func jfields_UnitTechnologySingletonFactory():
    return self

static func getInstance_0():
    jclinit_UnitTechnologySingletonFactory()
    return UnitTechnologySingletonFactory.instance

func jinit_UnitTechnologySingletonFactory_0():
    jclinit_UnitTechnologySingletonFactory()
    super.jinit_JObject_0()
    self.jfields_UnitTechnologySingletonFactory()
    pass
    return self

func init_0():
    setDamage_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setHealth_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setReload_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setRepair_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return
    setSpeed_1(0)
    if JThrowable.any_pending and JThrowable.pending != null: return

func getDamage_0():
    return self.damage_pUnitTechnologySingletonFactory

func setDamage_1(damage):
    self.damage_pUnitTechnologySingletonFactory = damage

func getHealth_0():
    return self.health_pUnitTechnologySingletonFactory

func setHealth_1(health):
    self.health_pUnitTechnologySingletonFactory = health

func getReload_0():
    return self.reload_pUnitTechnologySingletonFactory

func setReload_1(reload):
    self.reload_pUnitTechnologySingletonFactory = reload

func getRepair_0():
    return self.repair_pUnitTechnologySingletonFactory

func setRepair_1(repair):
    self.repair_pUnitTechnologySingletonFactory = repair

func getSpeed_0():
    return self.speed_pUnitTechnologySingletonFactory

func setSpeed_1(speed):
    self.speed_pUnitTechnologySingletonFactory = speed

