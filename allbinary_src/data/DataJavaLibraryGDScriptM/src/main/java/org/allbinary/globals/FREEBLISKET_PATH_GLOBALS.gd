# Generated Code Do Not Modify
# package org.allbinary.globals
class_name FREEBLISKET_PATH_GLOBALS
extends JObject

const jinterfaces_FREEBLISKET_PATH_GLOBALS = " "
const jclassname_FREEBLISKET_PATH_GLOBALS = "org.allbinary.globals.FREEBLISKET_PATH_GLOBALS"
var INSTALLPATH = null
var XSLPATH = null
var TEMPLATEPATH = null
var STYLEPATH = null
var THEMEPATH = null
var DBINITPATH = null
var LINEDATAPATH = null
var CONFIGURATIONPATH = null
var USERCONFIGURATIONPATH = null
var CONTEXTCONFIGURATIONPATH = null
var LICENSEERRORPAGE = "LicensingError.jsp"
var ERRORPAGE = "Error.jsp"
static var instance = null
static func jget_instance():
    jclinit_FREEBLISKET_PATH_GLOBALS()
    return instance
static func jset_instance(value):
    jclinit_FREEBLISKET_PATH_GLOBALS()
    instance = value
    return value

static var jclinitstate_FREEBLISKET_PATH_GLOBALS = false
static func jclinit_FREEBLISKET_PATH_GLOBALS():
    if jclinitstate_FREEBLISKET_PATH_GLOBALS:
        return
    jclinitstate_FREEBLISKET_PATH_GLOBALS = true
    instance = FREEBLISKET_PATH_GLOBALS.new().jinit_FREEBLISKET_PATH_GLOBALS_0()

func jfields_FREEBLISKET_PATH_GLOBALS():
    self.TEMPLATEPATH = (J.jstrs("template") + J.jstrs(AbPathData.getInstance_0().SEPARATOR))
    self.STYLEPATH = (J.jstrs((J.jstrs(self.TEMPLATEPATH) + J.jstrs("style"))) + J.jstrs(AbPathData.getInstance_0().SEPARATOR))
    self.THEMEPATH = (J.jstrs((J.jstrs(self.STYLEPATH) + J.jstrs("theme"))) + J.jstrs(AbPathData.getInstance_0().SEPARATOR))
    self.DBINITPATH = (J.jstrs((J.jstrs(PATH_GLOBALS.getInstance_0().INIT_PATH) + J.jstrs("db"))) + J.jstrs(AbPathData.getInstance_0().SEPARATOR))
    self.LINEDATAPATH = (J.jstrs((J.jstrs(PATH_GLOBALS.getInstance_0().INIT_PATH) + J.jstrs("lineData"))) + J.jstrs(AbPathData.getInstance_0().SEPARATOR))
    return self

static func getInstance_0():
    jclinit_FREEBLISKET_PATH_GLOBALS()
    return FREEBLISKET_PATH_GLOBALS.instance

func jinit_FREEBLISKET_PATH_GLOBALS_0():
    jclinit_FREEBLISKET_PATH_GLOBALS()
    super.jinit_JObject_0()
    self.jfields_FREEBLISKET_PATH_GLOBALS()
    var stringBuffer = StringMaker.new().jinit_StringMaker_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("install")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.INSTALLPATH = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(PATH_GLOBALS.getInstance_0().INIT_PATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("views")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.XSLPATH = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.XSLPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("configuration")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.CONFIGURATIONPATH = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.CONFIGURATIONPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("user")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.USERCONFIGURATIONPATH = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(self.CONFIGURATIONPATH)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1("context")
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.append_1(AbPathData.getInstance_0().SEPARATOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.CONTEXTCONFIGURATIONPATH = J.d_toString_0(stringBuffer)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    stringBuffer.delete_2(0, stringBuffer.length_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

