# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.admin.configuration
class_name AdminConfiguration
extends JObject

const jinterfaces_AdminConfiguration = " AdminConfigurationInterface "
const jclassname_AdminConfiguration = "org.allbinary.business.user.modules.admin.configuration.AdminConfiguration"
var logUtil = null
var commonStrings = null
var contextConfigurationInterface = null

func jfields_AdminConfiguration():
    self.logUtil = LogUtil.getInstance_0()
    self.commonStrings = CommonStrings.getInstance_0()
    return self

func jinit_AdminConfiguration_0():
    super.jinit_JObject_0()
    self.jfields_AdminConfiguration()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.contextConfigurationInterface = ContextConfigurationInterfaceFactory.getInstance_0().getInstance_1(AdminConfigurationData.CONTEXTNAME)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AdminConfiguration_1_HttpServletRequest(request):
    super.jinit_JObject_0()
    self.jfields_AdminConfiguration()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_1(RequestParams.new().jinit_RequestParams_1(request).toHashMap_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_AdminConfiguration_1_HashMap(storeHashMap):
    super.jinit_JObject_0()
    self.jfields_AdminConfiguration()
    self.logUtil.putF_3(self.commonStrings.START, self, self.commonStrings.CONSTRUCTOR)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    getFormData_1(storeHashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getFormData_1(storeHashMap):
    self.logUtil.putF_3(self.commonStrings.START, self, "getFormData")
    if JThrowable.any_pending and JThrowable.pending != null: return
    setContextConfigurationInterface_1(ContextConfiguration.new().jinit_ContextConfiguration_1(storeHashMap))
    if JThrowable.any_pending and JThrowable.pending != null: return

func write_0():
    var contextConfigurationDomDocumentMapping = ContextConfigurationDomDocumentMapping.new().jinit_ContextConfigurationDomDocumentMapping_1(getContextConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return
    var cryptFileWriter = CryptFileWriter.new().jinit_CryptFileWriter_2(ContextConfigurationData.getInstance_0().UNCRYPTED_EXTENSION, ContextConfigurationData.getInstance_0().ENCRYPTED_EXTENSION)
    if JThrowable.any_pending and JThrowable.pending != null: return
    cryptFileWriter.write_2(ContextConfigurationPathUtil.getAbPath_1(AdminConfigurationData.CONTEXTNAME), contextConfigurationDomDocumentMapping.toXmlDoc_0())
    if JThrowable.any_pending and JThrowable.pending != null: return

func getContextConfigurationInterface_0():
    return self.contextConfigurationInterface

func setContextConfigurationInterface_1(contextConfigurationInterface):
    self.contextConfigurationInterface = contextConfigurationInterface

