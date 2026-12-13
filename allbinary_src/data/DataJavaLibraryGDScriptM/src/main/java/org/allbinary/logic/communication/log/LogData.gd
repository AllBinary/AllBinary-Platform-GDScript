# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name LogData
extends JObject

const jinterfaces_LogData = " "
const jclassname_LogData = "org.allbinary.logic.communication.log.LogData"
var MAX = 5000000
var extension = "log"
var backupFileExt = null
var ALLBINARY = "allbinary"
var NAME = "LOG_NAME"
var DESCRIPTION = "LOG_DESCRIPTION"

func jfields_LogData():
    self.backupFileExt = (J.jstrs((J.jstrs((J.jstrs(AbPathData.getInstance_0().EXTENSION_SEP) + J.jstrs("bak"))) + J.jstrs(AbPathData.getInstance_0().EXTENSION_SEP))) + J.jstrs("txt"))
    return self

func jinit_LogData_0():
    super.jinit_JObject_0()
    self.jfields_LogData()
    return self

