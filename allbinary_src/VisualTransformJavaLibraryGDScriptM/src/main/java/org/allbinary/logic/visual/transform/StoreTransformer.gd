# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
class_name StoreTransformer
extends BasicTransformer

const jinterfaces_StoreTransformer = " "
const jclassname_StoreTransformer = "org.allbinary.logic.visual.transform.StoreTransformer"

func jfields_StoreTransformer():
    return self

func jinit_StoreTransformer_2(abeClientInformation, transformInfoInterface):
    super.jinit_BasicTransformer_2(abeClientInformation, transformInfoInterface)
    self.jfields_StoreTransformer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setURIResolver_1(StoreUriResolver.new().jinit_StoreUriResolver_2(getTransformInfoInterface_0(), getURIResolver_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

