# Generated Code Do Not Modify
# package org.allbinary.android.view
class_name ViewWrapper
extends BaseViewWrapper

const jinterfaces_ViewWrapper = " "
const jclassname_ViewWrapper = "org.allbinary.android.view.ViewWrapper"
var view = null

func jfields_ViewWrapper():
    return self

func jinit_ViewWrapper_1(view):
    super.jinit_BaseViewWrapper_0()
    self.jfields_ViewWrapper()
    self.view = view
    return self

func invalidate_0():
    self.view.invalidate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

func postInvalidate_0():
    self.view.postInvalidate_0()
    if JThrowable.any_pending and JThrowable.pending != null: return

