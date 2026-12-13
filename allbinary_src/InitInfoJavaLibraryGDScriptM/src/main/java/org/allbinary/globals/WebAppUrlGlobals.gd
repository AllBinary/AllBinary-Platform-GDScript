# Generated Code Do Not Modify
# package org.allbinary.globals
class_name WebAppUrlGlobals
extends UrlGlobalsInterface

const jinterfaces_WebAppUrlGlobals = " "
const jclassname_WebAppUrlGlobals = "org.allbinary.globals.WebAppUrlGlobals"
var path = null
var isWebappPathSet = false

func jfields_WebAppUrlGlobals():
    return self

func jinit_WebAppUrlGlobals_0():
    super.jinit_UrlGlobalsInterface_0()
    self.jfields_WebAppUrlGlobals()
    return self

func isTestingMode_0():
    return InitInfo.getInstance_0().isTesting_0()

func getWebappPath_0():
    return self.path

func setWebappPath_1(path):
    path = path
    self.isWebappPathSet = true

func getTestHtmlPath_0():
    return InitInfo.getInstance_0().getTestHtmlPath_0()

func getMainPath_0():
    var mainPath = InitInfo.getInstance_0().getMainPath_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    if (not StringValidationUtil.getInstance_0().isEmpty_1(mainPath)):
        return mainPath
    elif self.isWebappPathSet:
        return getWebappPath_0()
    else:
        JThrowable.jraise(Exception.new().jinit_Exception_1("Webapp Path is not set"))
        return J.jnil()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()

