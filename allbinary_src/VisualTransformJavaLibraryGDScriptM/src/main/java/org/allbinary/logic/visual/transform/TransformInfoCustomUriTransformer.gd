# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
class_name TransformInfoCustomUriTransformer
extends BasicTransformer

const jinterfaces_TransformInfoCustomUriTransformer = " "
const jclassname_TransformInfoCustomUriTransformer = "org.allbinary.logic.visual.transform.TransformInfoCustomUriTransformer"

func jfields_TransformInfoCustomUriTransformer():
    return self

func jinit_TransformInfoCustomUriTransformer_2(abeClientInformation, transformInfoInterface):
    super.jinit_BasicTransformer_2(abeClientInformation, transformInfoInterface)
    self.jfields_TransformInfoCustomUriTransformer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    var transformInfoObjectConfigInterface = TransformInfoObjectConfigAndManipulatorFactory.getInstance_0().getInstance_2(abeClientInformation, transformInfoInterface)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setURIResolver_1(CustomUriResolver.new().jinit_CustomUriResolver_2(transformInfoObjectConfigInterface.getImportUriPath_0(), getURIResolver_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

