# Generated Code Do Not Modify
# package org.allbinary.log
class_name LOGGING
extends JObject

const jinterfaces_LOGGING = " "
const jclassname_LOGGING = "org.allbinary.log.LOGGING"
var name = null
static var logging = null
static func jget_logging():
    jclinit_LOGGING()
    return logging
static func jset_logging(value):
    jclinit_LOGGING()
    logging = value
    return value
static var GRAPHICSPAINT = null
static func jget_GRAPHICSPAINT():
    jclinit_LOGGING()
    return GRAPHICSPAINT
static func jset_GRAPHICSPAINT(value):
    jclinit_LOGGING()
    GRAPHICSPAINT = value
    return value
static var GRAPHICSCREATION = null
static func jget_GRAPHICSCREATION():
    jclinit_LOGGING()
    return GRAPHICSCREATION
static func jset_GRAPHICSCREATION(value):
    jclinit_LOGGING()
    GRAPHICSCREATION = value
    return value
static var GRAPHICSDELETION = null
static func jget_GRAPHICSDELETION():
    jclinit_LOGGING()
    return GRAPHICSDELETION
static func jset_GRAPHICSDELETION(value):
    jclinit_LOGGING()
    GRAPHICSDELETION = value
    return value
static var LOADINGERROR = null
static func jget_LOADINGERROR():
    jclinit_LOGGING()
    return LOADINGERROR
static func jset_LOADINGERROR(value):
    jclinit_LOGGING()
    LOADINGERROR = value
    return value
static var MENUEVENT = null
static func jget_MENUEVENT():
    jclinit_LOGGING()
    return MENUEVENT
static func jset_MENUEVENT(value):
    jclinit_LOGGING()
    MENUEVENT = value
    return value
static var MOUSEEVENT = null
static func jget_MOUSEEVENT():
    jclinit_LOGGING()
    return MOUSEEVENT
static func jset_MOUSEEVENT(value):
    jclinit_LOGGING()
    MOUSEEVENT = value
    return value
static var KEYEVENT = null
static func jget_KEYEVENT():
    jclinit_LOGGING()
    return KEYEVENT
static func jset_KEYEVENT(value):
    jclinit_LOGGING()
    KEYEVENT = value
    return value
static var ACTIONEVENT = null
static func jget_ACTIONEVENT():
    jclinit_LOGGING()
    return ACTIONEVENT
static func jset_ACTIONEVENT(value):
    jclinit_LOGGING()
    ACTIONEVENT = value
    return value
static var ADJUSTMENTEVENT = null
static func jget_ADJUSTMENTEVENT():
    jclinit_LOGGING()
    return ADJUSTMENTEVENT
static func jset_ADJUSTMENTEVENT(value):
    jclinit_LOGGING()
    ADJUSTMENTEVENT = value
    return value
static var COMPONENTEVENT = null
static func jget_COMPONENTEVENT():
    jclinit_LOGGING()
    return COMPONENTEVENT
static func jset_COMPONENTEVENT(value):
    jclinit_LOGGING()
    COMPONENTEVENT = value
    return value
static var CONTAINEREVENT = null
static func jget_CONTAINEREVENT():
    jclinit_LOGGING()
    return CONTAINEREVENT
static func jset_CONTAINEREVENT(value):
    jclinit_LOGGING()
    CONTAINEREVENT = value
    return value
static var FOCUSEVENT = null
static func jget_FOCUSEVENT():
    jclinit_LOGGING()
    return FOCUSEVENT
static func jset_FOCUSEVENT(value):
    jclinit_LOGGING()
    FOCUSEVENT = value
    return value
static var HIERARCHYEVENT = null
static func jget_HIERARCHYEVENT():
    jclinit_LOGGING()
    return HIERARCHYEVENT
static func jset_HIERARCHYEVENT(value):
    jclinit_LOGGING()
    HIERARCHYEVENT = value
    return value
static var INPUTEVENT = null
static func jget_INPUTEVENT():
    jclinit_LOGGING()
    return INPUTEVENT
static func jset_INPUTEVENT(value):
    jclinit_LOGGING()
    INPUTEVENT = value
    return value
static var INVOCATIONEVENT = null
static func jget_INVOCATIONEVENT():
    jclinit_LOGGING()
    return INVOCATIONEVENT
static func jset_INVOCATIONEVENT(value):
    jclinit_LOGGING()
    INVOCATIONEVENT = value
    return value
static var ITEMEVENT = null
static func jget_ITEMEVENT():
    jclinit_LOGGING()
    return ITEMEVENT
static func jset_ITEMEVENT(value):
    jclinit_LOGGING()
    ITEMEVENT = value
    return value
static var PAINTEVENT = null
static func jget_PAINTEVENT():
    jclinit_LOGGING()
    return PAINTEVENT
static func jset_PAINTEVENT(value):
    jclinit_LOGGING()
    PAINTEVENT = value
    return value
static var TEXTEVENT = null
static func jget_TEXTEVENT():
    jclinit_LOGGING()
    return TEXTEVENT
static func jset_TEXTEVENT(value):
    jclinit_LOGGING()
    TEXTEVENT = value
    return value
static var WINDOWEVENT = null
static func jget_WINDOWEVENT():
    jclinit_LOGGING()
    return WINDOWEVENT
static func jset_WINDOWEVENT(value):
    jclinit_LOGGING()
    WINDOWEVENT = value
    return value

static var jclinitstate_LOGGING = false
static func jclinit_LOGGING():
    if jclinitstate_LOGGING:
        return
    jclinitstate_LOGGING = true
    logging = BasicArrayListD.new().jinit_BasicArrayListD_0()
    GRAPHICSPAINT = LOGGING.new().jinit_LOGGING_1("Graphics Paint")
    GRAPHICSCREATION = LOGGING.new().jinit_LOGGING_1("Graphics Creation")
    GRAPHICSDELETION = LOGGING.new().jinit_LOGGING_1("Graphics Deletion")
    LOADINGERROR = LOGGING.new().jinit_LOGGING_1("Loading Error")
    MENUEVENT = LOGGING.new().jinit_LOGGING_1("Menu Action Event")
    MOUSEEVENT = LOGGING.new().jinit_LOGGING_1("Mouse Action Event")
    KEYEVENT = LOGGING.new().jinit_LOGGING_1("Keyboard Action Event")
    ACTIONEVENT = LOGGING.new().jinit_LOGGING_1("Action Event")
    ADJUSTMENTEVENT = LOGGING.new().jinit_LOGGING_1("Adjustment Action Event")
    COMPONENTEVENT = LOGGING.new().jinit_LOGGING_1("Component Action Event")
    CONTAINEREVENT = LOGGING.new().jinit_LOGGING_1("Container Action Event")
    FOCUSEVENT = LOGGING.new().jinit_LOGGING_1("Focus Action Event")
    HIERARCHYEVENT = LOGGING.new().jinit_LOGGING_1("Hierarchy Action Event")
    INPUTEVENT = LOGGING.new().jinit_LOGGING_1("Input Action Event")
    INVOCATIONEVENT = LOGGING.new().jinit_LOGGING_1("Invocation Action Event")
    ITEMEVENT = LOGGING.new().jinit_LOGGING_1("Item Action Event")
    PAINTEVENT = LOGGING.new().jinit_LOGGING_1("Paint Action Event")
    TEXTEVENT = LOGGING.new().jinit_LOGGING_1("Text Action Event")
    WINDOWEVENT = LOGGING.new().jinit_LOGGING_1("Window Action Event")

func jfields_LOGGING():
    return self

func jinit_LOGGING_1(value):
    jclinit_LOGGING()
    super.jinit_JObject_0()
    self.jfields_LOGGING()
    self.name = value
    LOGGING.logging.add_1(value)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

static func contains_1(logType):
    jclinit_LOGGING()
    return LOGGING.logging.contains_1(J.d_toString_0(logType))

func toString_0():
    return self.name

