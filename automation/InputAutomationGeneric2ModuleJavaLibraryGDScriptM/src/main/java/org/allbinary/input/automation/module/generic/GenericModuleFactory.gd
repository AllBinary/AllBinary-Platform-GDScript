# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
class_name GenericModuleFactory
extends AbstractInputAutomationFactory

const jinterfaces_GenericModuleFactory = " "
const jclassname_GenericModuleFactory = "org.allbinary.input.automation.module.generic.GenericModuleFactory"
static var NAME = null
static func jget_NAME():
    jclinit_GenericModuleFactory()
    return NAME
static func jset_NAME(value):
    jclinit_GenericModuleFactory()
    NAME = value
    return value

static var jclinitstate_GenericModuleFactory = false
static func jclinit_GenericModuleFactory():
    if jclinitstate_GenericModuleFactory:
        return
    jclinitstate_GenericModuleFactory = true
    NAME = (J.jstrs("Generic") + J.jstr(InputAutomationModuleData.MODULE_NAME_END))

func jfields_GenericModuleFactory():
    return self

func jinit_GenericModuleFactory_0():
    jclinit_GenericModuleFactory()
    super.jinit_AbstractInputAutomationFactory_2(GenericModuleFactory.NAME, GenericModuleConfigurationJPanel.new().jinit_GenericModuleConfigurationJPanel_0())
    self.jfields_GenericModuleFactory()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getInstance_0():
    var genericProfile = (getConfigurationJPanel_0()).getSelectedGenericProfile_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var inputAutomationActionInterface = GenericInputAutomationAction.new().jinit_GenericInputAutomationAction_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return GenericInputAutomationWorker.new().jinit_GenericInputAutomationWorker_4(inputAutomationActionInterface, genericProfile, NoMotionRectangleConstraints.new().jinit_NoMotionRectangleConstraints_0(), NoImageComparatorConstraints.new().jinit_NoImageComparatorConstraints_0())

