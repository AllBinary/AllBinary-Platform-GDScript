# Generated Code Do Not Modify
# package org.allbinary.business.context.configuration
class_name ContextConfigurationDomDocumentMapping
extends JObject

const jinterfaces_ContextConfigurationDomDocumentMapping = " DomDocumentMappingInterface "
const jclassname_ContextConfigurationDomDocumentMapping = "org.allbinary.business.context.configuration.ContextConfigurationDomDocumentMapping"
var contextConfigurationInterface = null

func jfields_ContextConfigurationDomDocumentMapping():
    return self

func jinit_ContextConfigurationDomDocumentMapping_1(contextConfigurationInterface):
    super.jinit_JObject_0()
    self.jfields_ContextConfigurationDomDocumentMapping()
    self.contextConfigurationInterface = contextConfigurationInterface
    return self

func toXmlDoc_0():
    var document = DomDocumentHelper.create_0()
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    var node = ContextConfigurationView.new().jinit_ContextConfigurationView_1(self.contextConfigurationInterface).toXmlNode_1(document)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    document.appendChild_1(node)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return document

func toDomDocumentString_0():
    return XmlDocumentHelper.toString_1(toXmlDoc_0())

