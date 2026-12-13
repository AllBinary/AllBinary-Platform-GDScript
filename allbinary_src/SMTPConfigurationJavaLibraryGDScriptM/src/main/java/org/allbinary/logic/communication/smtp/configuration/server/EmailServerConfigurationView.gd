# Generated Code Do Not Modify
# package org.allbinary.logic.communication.smtp.configuration.server
class_name EmailServerConfigurationView
extends JObject

const jinterfaces_EmailServerConfigurationView = " DomNodeInterface "
const jclassname_EmailServerConfigurationView = "org.allbinary.logic.communication.smtp.configuration.server.EmailServerConfigurationView"
var emailServerConfigurationInterface = null

func jfields_EmailServerConfigurationView():
    return self

func jinit_EmailServerConfigurationView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_EmailServerConfigurationView()
    var childNodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var server = DomNodeHelper.getTextNodeValue_2(EmailServerConfigurationData.SERVER, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var accountName = DomNodeHelper.getTextNodeValue_2(EmailServerConfigurationData.ACCOUNT, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var password = DomNodeHelper.getTextNodeValue_2(EmailServerConfigurationData.PASSWORD, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.emailServerConfigurationInterface = EmailServerConfiguration.new().jinit_EmailServerConfiguration_3(accountName, password, server)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_EmailServerConfigurationView_1_EmailServerConfigurationInterface(emailServerConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_EmailServerConfigurationView()
    self.emailServerConfigurationInterface = emailServerConfigurationInterface
    return self

func getEmailConfigurationInterface_0():
    return self.emailServerConfigurationInterface

func toXmlNode_1(document):
    var emailConfigurationMapping = EmailServerConfigurationMapping.new().jinit_EmailServerConfigurationMapping_1(self.emailServerConfigurationInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var hashMap = emailConfigurationMapping.toHashMap_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ModDomHelper.createNodeWithValueNodes_3(document, EmailServerConfigurationData.NAME, hashMap)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

