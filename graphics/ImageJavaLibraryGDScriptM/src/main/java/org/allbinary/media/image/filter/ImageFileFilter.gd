# Generated Code Do Not Modify
# package org.allbinary.media.image.filter
class_name ImageFileFilter
extends FileFilter

const jinterfaces_ImageFileFilter = " "
const jclassname_ImageFileFilter = "org.allbinary.media.image.filter.ImageFileFilter"

func jfields_ImageFileFilter():
    return self

func jinit_ImageFileFilter_0():
    super.jinit_FileFilter_0()
    self.jfields_ImageFileFilter()
    return self

func accept_1(f):
    if f.isDirectory_0():
        return true
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var s = f.getName_0()
    if JThrowable.any_pending and JThrowable.pending != null: return false
    var i = J.s_lastIndexOf_1(s, 46)
    if JThrowable.any_pending and JThrowable.pending != null: return false
    if ((i > 0) and (i < (((int(J.s_length_0(s) - 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000))):
        var ext = J.s_toLowerCase_0(J.s_substring_1(s, (((int(i + 1) + 0x80000000) & 0xFFFFFFFF) - 0x80000000)))
        if JThrowable.any_pending and JThrowable.pending != null: return false
        if (J.s_equals_1(ext, "jpg") or J.s_equals_1(ext, "jpeg")):
            return true
        if JThrowable.any_pending and JThrowable.pending != null: return false
    if JThrowable.any_pending and JThrowable.pending != null: return false
    return false

func getDescription_0():
    return "Accepts .jpg and .jpeg files"

