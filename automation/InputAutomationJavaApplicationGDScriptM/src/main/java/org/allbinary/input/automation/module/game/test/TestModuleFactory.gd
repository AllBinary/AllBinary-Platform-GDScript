# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.game.test
class_name TestModuleFactory
extends AbstractInputAutomationFactory

const jinterfaces_TestModuleFactory = " "
const jclassname_TestModuleFactory = "org.allbinary.input.automation.module.game.test.TestModuleFactory"
var blankModuleConfigurationJPanel = null
static var NAME = null
static func jget_NAME():
    jclinit_TestModuleFactory()
    return NAME
static func jset_NAME(value):
    jclinit_TestModuleFactory()
    NAME = value
    return value

static var jclinitstate_TestModuleFactory = false
static func jclinit_TestModuleFactory():
    if jclinitstate_TestModuleFactory:
        return
    jclinitstate_TestModuleFactory = true
    NAME = (J.jstrs("Test New Game") + J.jstr(InputAutomationModuleData.MODULE_NAME_END))

func jfields_TestModuleFactory():
    return self

func jinit_TestModuleFactory_0():
    jclinit_TestModuleFactory()
    super.jinit_AbstractInputAutomationFactory_2(TestModuleFactory.NAME, BlankModuleConfigurationJPanel.new().jinit_BlankModuleConfigurationJPanel_0())
    self.jfields_TestModuleFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return TestModuleFactory.NAME

func getConfigurationJPanel_0():
    return self.blankModuleConfigurationJPanel

func getInstance_0():
    return J.jnil()

