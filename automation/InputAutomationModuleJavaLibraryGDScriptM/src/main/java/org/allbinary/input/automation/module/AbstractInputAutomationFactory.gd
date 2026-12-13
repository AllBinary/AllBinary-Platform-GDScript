# Generated Code Do Not Modify
# package org.allbinary.input.automation.module
class_name AbstractInputAutomationFactory
extends InputAutomationModuleFactoryInterface

const jinterfaces_AbstractInputAutomationFactory = " "
const jclassname_AbstractInputAutomationFactory = "org.allbinary.input.automation.module.AbstractInputAutomationFactory"
var name = null
var jPanel = null
var helpSet = null

func jfields_AbstractInputAutomationFactory():
    return self

func jinit_AbstractInputAutomationFactory_3(name, jPanel, helpSet):
    super.jinit_InputAutomationModuleFactoryInterface_0()
    self.jfields_AbstractInputAutomationFactory()
    self.name = name
    self.jPanel = jPanel
    self.helpSet = helpSet
    return self

func jinit_AbstractInputAutomationFactory_2(name, jPanel):
    super.jinit_InputAutomationModuleFactoryInterface_0()
    self.jfields_AbstractInputAutomationFactory()
    self.name = name
    self.jPanel = jPanel
    var url = getClass_0().getResource_1("/help/Help.hs")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.helpSet = JavaHelpUtil.getInstance_0().getHelpSet_1(url)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getName_0():
    return self.name

func getConfigurationJPanel_0():
    return self.jPanel

func getHelpSet_0():
    return self.helpSet

