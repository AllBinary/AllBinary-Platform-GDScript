# Generated Code Do Not Modify
# package org.allbinary.logic.communication.log
class_name ExceptionFactory
extends JObject

const jinterfaces_ExceptionFactory = " "
const jclassname_ExceptionFactory = "org.allbinary.logic.communication.log.ExceptionFactory"

func jfields_ExceptionFactory():
    return self

func jinit_ExceptionFactory_0():
    super.jinit_JObject_0()
    self.jfields_ExceptionFactory()
    return self

static func createThrowable_1(message):
    return Throwable.new().jinit_Throwable_1(message)

