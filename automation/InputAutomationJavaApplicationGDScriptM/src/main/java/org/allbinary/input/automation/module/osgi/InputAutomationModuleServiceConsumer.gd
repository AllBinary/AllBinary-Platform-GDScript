# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.osgi
class_name InputAutomationModuleServiceConsumer
extends InputAutomationServiceConsumer

const jinterfaces_InputAutomationModuleServiceConsumer = " "
const jclassname_InputAutomationModuleServiceConsumer = "org.allbinary.input.automation.module.osgi.InputAutomationModuleServiceConsumer"

func jfields_InputAutomationModuleServiceConsumer():
    return self

func jinit_InputAutomationModuleServiceConsumer_1(bundleContext):
    super.jinit_InputAutomationServiceConsumer_3(J.jclassof("InputAutomationModuleServiceInterface").getName_0(), bundleContext, InputAutomationModuleOSGIServiceVisitor.new().jinit_InputAutomationModuleOSGIServiceVisitor_0())
    self.jfields_InputAutomationModuleServiceConsumer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

