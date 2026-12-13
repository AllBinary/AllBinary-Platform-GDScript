# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform.info.objectConfig
class_name OverrideStoreTransformInfoObjectConfig
extends GenericStoreTransformInfoObjectConfig

const jinterfaces_OverrideStoreTransformInfoObjectConfig = " "
const jclassname_OverrideStoreTransformInfoObjectConfig = "org.allbinary.logic.visual.transform.info.objectConfig.OverrideStoreTransformInfoObjectConfig"

func jfields_OverrideStoreTransformInfoObjectConfig():
    return self

func jinit_OverrideStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface):
    super.jinit_GenericStoreTransformInfoObjectConfig_2(abeClientInformation, transformInfoInterface)
    self.jfields_OverrideStoreTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_OverrideStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document):
    super.jinit_GenericStoreTransformInfoObjectConfig_3(abeClientInformation, transformInfoInterface, document)
    self.jfields_OverrideStoreTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func jinit_OverrideStoreTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type):
    super.jinit_GenericStoreTransformInfoObjectConfig_4(abeClientInformation, transformInfoInterface, name, type)
    self.jfields_OverrideStoreTransformInfoObjectConfig()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setDocument_1(generate_1(toXmlDoc_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func generate_1(objectConfigDocument):
    var newObjectConfigDocument = super.generate_1(objectConfigDocument)
    if JThrowable.any_pending and JThrowable.pending != null: return J.jnil()
    return newObjectConfigDocument

