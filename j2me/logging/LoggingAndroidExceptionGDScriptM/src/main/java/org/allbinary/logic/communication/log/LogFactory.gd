# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name LogFactory
extends JObject

const jinterfaces_LogFactory = " "
const jclassname_LogFactory = "org.allbinary.logic.communication.log.LogFactory"

func jfields_LogFactory():
    return self

func jinit_LogFactory_0():
    super.jinit_JObject_0()
    self.jfields_LogFactory()
    return self

static func getInstance_4(specialMessage, anyType, functionName, exception):
    return Log.new().jinit_Log_4(specialMessage, anyType, functionName, exception)

static func getInstanceF_3(specialMessage, anyType, functionName):
    return J.jnil()

static func getInstanceSE_4(specialMessage, className, functionName, exception):
    return LogFactory.getInstance_4(specialMessage, className, functionName, exception)

