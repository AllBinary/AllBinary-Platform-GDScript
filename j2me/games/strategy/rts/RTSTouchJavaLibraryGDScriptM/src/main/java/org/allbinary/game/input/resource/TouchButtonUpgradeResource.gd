# Generated Code Do Not Modify
# package org.allbinary.game.input.resource
class_name TouchButtonUpgradeResource
extends TouchButtonResource

const jinterfaces_TouchButtonUpgradeResource = " "
const jclassname_TouchButtonUpgradeResource = "org.allbinary.game.input.resource.TouchButtonUpgradeResource"
static var instance = null
static func jget_instance():
    jclinit_TouchButtonUpgradeResource()
    return instance
static func jset_instance(value):
    jclinit_TouchButtonUpgradeResource()
    instance = value
    return value

static var jclinitstate_TouchButtonUpgradeResource = false
static func jclinit_TouchButtonUpgradeResource():
    if jclinitstate_TouchButtonUpgradeResource:
        return
    jclinitstate_TouchButtonUpgradeResource = true
    instance = TouchButtonUpgradeResource.new().jinit_TouchButtonUpgradeResource_0()

func jfields_TouchButtonUpgradeResource():
    return self

static func getInstance_0():
    jclinit_TouchButtonUpgradeResource()
    return TouchButtonUpgradeResource.instance

func jinit_TouchButtonUpgradeResource_0():
    jclinit_TouchButtonUpgradeResource()
    super.jinit_TouchButtonResource_2("/touch_button_upgrade_64_by_64.png", "/touch_button_upgrade_hint_64_by_64.png")
    self.jfields_TouchButtonUpgradeResource()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

