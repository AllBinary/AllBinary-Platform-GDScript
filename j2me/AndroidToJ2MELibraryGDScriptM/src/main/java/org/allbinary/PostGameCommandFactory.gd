# Generated Code Do Not Modify
# package org.allbinary
class_name PostGameCommandFactory
extends JObject

const jinterfaces_PostGameCommandFactory = " "
const jclassname_PostGameCommandFactory = "org.allbinary.PostGameCommandFactory"
static var instance = null
static func jget_instance():
    jclinit_PostGameCommandFactory()
    return instance
static func jset_instance(value):
    jclinit_PostGameCommandFactory()
    instance = value
    return value

static var jclinitstate_PostGameCommandFactory = false
static func jclinit_PostGameCommandFactory():
    if jclinitstate_PostGameCommandFactory:
        return
    jclinitstate_PostGameCommandFactory = true
    instance = PostGameCommandFactory.new().jinit_PostGameCommandFactory_0()

func jfields_PostGameCommandFactory():
    return self

func jinit_PostGameCommandFactory_0():
    jclinit_PostGameCommandFactory()
    super.jinit_JObject_0()
    self.jfields_PostGameCommandFactory()
    return self

static func getInstance_0():
    jclinit_PostGameCommandFactory()
    return PostGameCommandFactory.instance

func addCommands_1(canvas):
    var operatingSystemInterface = OperatingSystemFactory.getInstance_0().getOperatingSystemInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    var gameCommandsFactory = GameCommandsFactory.getInstance_0()
    if JThrowable.any_pending and JThrowable.pending != null: return
    if (not operatingSystemInterface.isOverScan_0()):
        canvas.addCommand_1(gameCommandsFactory.TOGGLE_KEYBOARD)
        if JThrowable.any_pending and JThrowable.pending != null: return
    if JThrowable.any_pending and JThrowable.pending != null: return
    MultiPlayerGameFeatureFactory.getInstance_0().addCommands_1(canvas)
    if JThrowable.any_pending and JThrowable.pending != null: return

