# Generated Code Do Not Modify
# package org.allbinary.logic.communication.http.file.upload
class_name AbFileUpload
extends FileUpload

const jinterfaces_AbFileUpload = " "
const jclassname_AbFileUpload = "org.allbinary.logic.communication.http.file.upload.AbFileUpload"

func jfields_AbFileUpload():
    return self

func jinit_AbFileUpload_1(fileItemFactory):
    super.jinit_FileUpload_1(fileItemFactory)
    self.jfields_AbFileUpload()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getItemIterator_1(request):
    return super.getItemIterator_1(ServletRequestContext.new().jinit_ServletRequestContext_1(request))

