# Generated Code Do Not Modify
# package org.allbinary.bundle.logic.system.loader
class_name CryptServiceFactory
extends JObject

const jinterfaces_CryptServiceFactory = " ServiceFactory "
const jclassname_CryptServiceFactory = "org.allbinary.bundle.logic.system.loader.CryptServiceFactory"
var logUtil = null
var commonStrings = null
var cryptService = null

func jfields_CryptServiceFactory():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    self.cryptService = CryptService.new().jinit_CryptService_0()
    return self

func jinit_CryptServiceFactory_0():
    super.jinit_JObject_0()
    self.jfields_CryptServiceFactory()
    pass
    return self

func getService_2(bundle, registration):
    self.logUtil.putF_3(self.commonStrings.START, self, "getService")
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return self.cryptService

func ungetService_3(bundle, registration, service):
    pass

