# Generated Code Do Not Modify
# package org.allbinary.logic.visual.transform
class_name ContextTransformer
extends BasicTransformer

const jinterfaces_ContextTransformer = " "
const jclassname_ContextTransformer = "org.allbinary.logic.visual.transform.ContextTransformer"

func jfields_ContextTransformer():
    return self

func jinit_ContextTransformer_2(abeClientInformation, transformInfoInterface):
    super.jinit_BasicTransformer_2(abeClientInformation, transformInfoInterface)
    self.jfields_ContextTransformer()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setURIResolver_1(ContextUriResolver.new().jinit_ContextUriResolver_1(getURIResolver_0()))
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

