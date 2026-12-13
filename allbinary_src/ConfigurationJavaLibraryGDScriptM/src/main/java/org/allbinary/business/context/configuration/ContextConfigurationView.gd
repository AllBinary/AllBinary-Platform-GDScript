# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
class_name ContextConfigurationView
extends JObject

const jinterfaces_ContextConfigurationView = " DomNodeInterface "
const jclassname_ContextConfigurationView = "org.allbinary.business.context.configuration.ContextConfigurationView"
var contextConfigurationInterface = null

func jfields_ContextConfigurationView():
    return self

func jinit_ContextConfigurationView_1_Node(node):
    super.jinit_JObject_0()
    self.jfields_ContextConfigurationView()
    var childNodeList = node.getChildNodes_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.contextConfigurationInterface = ContextConfiguration.new().jinit_ContextConfiguration_0()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var emailConfigurationNode = DomSearchHelper.getNode_2(EmailServerConfigurationData.NAME, childNodeList)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var emailServerConfigurationView = EmailServerConfigurationView.new().jinit_EmailServerConfigurationView_1(emailConfigurationNode)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    self.contextConfigurationInterface.setEmailServerConfigurationInterface_1(emailServerConfigurationView.getEmailConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_ContextConfigurationView_1_ContextConfigurationInterface(contextConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_ContextConfigurationView()
    self.contextConfigurationInterface = contextConfigurationInterface
    return self

func getContextConfigurationInterface_0():
    return self.contextConfigurationInterface

func toXmlNode_1(document):
    var node = document.createElement_1(ContextConfigurationData.getInstance_0().NAME)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var emailServerConfigurationView = EmailServerConfigurationView.new().jinit_EmailServerConfigurationView_1(getContextConfigurationInterface_0().getEmailServerConfigurationInterface_0())
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    node.appendChild_1(emailServerConfigurationView.toXmlNode_1(document))
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return node

