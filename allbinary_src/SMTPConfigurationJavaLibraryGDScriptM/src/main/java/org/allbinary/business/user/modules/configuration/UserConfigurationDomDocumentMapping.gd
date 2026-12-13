# Generated Code Do Not Modify
# package org.allbinary.business.user.modules.configuration
class_name UserConfigurationDomDocumentMapping
extends JObject

const jinterfaces_UserConfigurationDomDocumentMapping = " DomDocumentMappingInterface "
const jclassname_UserConfigurationDomDocumentMapping = "org.allbinary.business.user.modules.configuration.UserConfigurationDomDocumentMapping"
var userConfigurationInterface = null

func jfields_UserConfigurationDomDocumentMapping():
    return self

func jinit_UserConfigurationDomDocumentMapping_1(userConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_UserConfigurationDomDocumentMapping()
    self.userConfigurationInterface = userConfigurationInterface
    return self

func toXmlDoc_0():
    var document = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = UserConfigurationView.new().jinit_UserConfigurationView_1(self.userConfigurationInterface).toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    document.appendChild_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return document

func toDomDocumentString_0():
    return XmlDocumentHelper.toString_1(toXmlDoc_0())

