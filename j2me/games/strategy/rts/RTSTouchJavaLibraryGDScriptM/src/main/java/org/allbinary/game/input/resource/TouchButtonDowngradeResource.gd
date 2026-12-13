# Generated Code Do Not Modify
# package org.allbinary.game.input.resource
class_name TouchButtonDowngradeResource
extends TouchButtonResource

const jinterfaces_TouchButtonDowngradeResource = " "
const jclassname_TouchButtonDowngradeResource = "org.allbinary.game.input.resource.TouchButtonDowngradeResource"
static var instance = null
static func jget_instance():
    jclinit_TouchButtonDowngradeResource()
    return instance
static func jset_instance(value):
    jclinit_TouchButtonDowngradeResource()
    instance = value
    return value

static var jclinitstate_TouchButtonDowngradeResource = false
static func jclinit_TouchButtonDowngradeResource():
    if jclinitstate_TouchButtonDowngradeResource:
        return
    jclinitstate_TouchButtonDowngradeResource = true
    instance = TouchButtonDowngradeResource.new().jinit_TouchButtonDowngradeResource_0()

func jfields_TouchButtonDowngradeResource():
    return self

static func getInstance_0():
    jclinit_TouchButtonDowngradeResource()
    return TouchButtonDowngradeResource.instance

func jinit_TouchButtonDowngradeResource_0():
    jclinit_TouchButtonDowngradeResource()
    super.jinit_TouchButtonResource_2("/touch_button_downgrade_64_by_64.png", "/touch_button_downgrade_hint_64_by_64.png")
    self.jfields_TouchButtonDowngradeResource()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

