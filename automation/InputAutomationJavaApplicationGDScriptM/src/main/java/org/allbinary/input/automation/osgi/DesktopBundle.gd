# Generated Code Do Not Modify
# package org.allbinary.input.automation.osgi
class_name DesktopBundle
extends JObject

const jinterfaces_DesktopBundle = " "
const jclassname_DesktopBundle = "org.allbinary.input.automation.osgi.DesktopBundle"
var bundle = null
static var DESKTOP_SYMBOLIC_NAME = "org.knopflerfish.bundle.desktop"
static func jget_DESKTOP_SYMBOLIC_NAME():
    return DESKTOP_SYMBOLIC_NAME
static func jset_DESKTOP_SYMBOLIC_NAME(value):
    DESKTOP_SYMBOLIC_NAME = value
    return value

func jfields_DesktopBundle():
    return self

func jinit_DesktopBundle_0():
    super.jinit_JObject_0()
    self.jfields_DesktopBundle()
    var bundleContext = InputAutomationBundleActivator.getBundleContext_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    if (bundleContext != null):
        var bundleArray = bundleContext.getBundles_0()
        if JThrowable.any_pending and JThrowable.pending != null: return self
        if true:
            var index = 0
            while (index < J.jlen(bundleArray)):
                var bundle = bundleArray[index]
                var symbolicName = bundle.getSymbolicName_0()
                if JThrowable.any_pending and JThrowable.pending != null: return self
                if (J.s_compareTo_1(symbolicName, DesktopBundle.DESKTOP_SYMBOLIC_NAME) == 0):
                    self.bundle = bundle
                if JThrowable.any_pending and JThrowable.pending != null: return self
                index = J.jint(index + 1)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    else:
        var textJDialog = BasicTextJDialog.new().jinit_BasicTextJDialog_1("BundlContext is Null")
        if JThrowable.any_pending and JThrowable.pending != null: return self
        textJDialog.setVisible_1(true)
        if JThrowable.any_pending and JThrowable.pending != null: return self
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func start_0():
    self.bundle.start_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

