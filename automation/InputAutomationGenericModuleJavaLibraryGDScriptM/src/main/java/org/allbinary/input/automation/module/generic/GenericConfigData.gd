# Generated Code Do Not Modify
# package org.allbinary.input.automation.module.generic
class_name GenericConfigData
extends JObject

const jinterfaces_GenericConfigData = " "
const jclassname_GenericConfigData = "org.allbinary.input.automation.module.generic.GenericConfigData"
static var RELATIVE_PATH = "./"
static func jget_RELATIVE_PATH():
    jclinit_GenericConfigData()
    return RELATIVE_PATH
static func jset_RELATIVE_PATH(value):
    jclinit_GenericConfigData()
    RELATIVE_PATH = value
    return value
static var CONFIG_PATH = "modules/configs/"
static func jget_CONFIG_PATH():
    jclinit_GenericConfigData()
    return CONFIG_PATH
static func jset_CONFIG_PATH(value):
    jclinit_GenericConfigData()
    CONFIG_PATH = value
    return value
static var MODULE_RELATIVE_PATH = null
static func jget_MODULE_RELATIVE_PATH():
    jclinit_GenericConfigData()
    return MODULE_RELATIVE_PATH
static func jset_MODULE_RELATIVE_PATH(value):
    jclinit_GenericConfigData()
    MODULE_RELATIVE_PATH = value
    return value
static var GAME_MODULE_RELATIVE_PATH = null
static func jget_GAME_MODULE_RELATIVE_PATH():
    jclinit_GenericConfigData()
    return GAME_MODULE_RELATIVE_PATH
static func jset_GAME_MODULE_RELATIVE_PATH(value):
    jclinit_GenericConfigData()
    GAME_MODULE_RELATIVE_PATH = value
    return value
static var MMO_GAME_MODULE_RELATIVE_PATH = null
static func jget_MMO_GAME_MODULE_RELATIVE_PATH():
    jclinit_GenericConfigData()
    return MMO_GAME_MODULE_RELATIVE_PATH
static func jset_MMO_GAME_MODULE_RELATIVE_PATH(value):
    jclinit_GenericConfigData()
    MMO_GAME_MODULE_RELATIVE_PATH = value
    return value
static var FREE_MMO_GAME_MODULE_RELATIVE_PATH = "free/"
static func jget_FREE_MMO_GAME_MODULE_RELATIVE_PATH():
    jclinit_GenericConfigData()
    return FREE_MMO_GAME_MODULE_RELATIVE_PATH
static func jset_FREE_MMO_GAME_MODULE_RELATIVE_PATH(value):
    jclinit_GenericConfigData()
    FREE_MMO_GAME_MODULE_RELATIVE_PATH = value
    return value

static var jclinitstate_GenericConfigData = false
static func jclinit_GenericConfigData():
    if jclinitstate_GenericConfigData:
        return
    jclinitstate_GenericConfigData = true
    MODULE_RELATIVE_PATH = (J.jstr((GenericConfigData.RELATIVE_PATH + GenericConfigData.CONFIG_PATH)) + J.jstrs("allbinary/input/automation/module/"))
    GAME_MODULE_RELATIVE_PATH = (J.jstr(GenericConfigData.MODULE_RELATIVE_PATH) + J.jstrs("game/"))
    MMO_GAME_MODULE_RELATIVE_PATH = (J.jstr(GenericConfigData.GAME_MODULE_RELATIVE_PATH) + J.jstrs("mmog/"))

func jfields_GenericConfigData():
    return self

func jinit_GenericConfigData_0():
    jclinit_GenericConfigData()
    super.jinit_JObject_0()
    self.jfields_GenericConfigData()
    pass
    return self

