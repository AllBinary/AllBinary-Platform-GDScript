# Generated Code Do Not Modify
# package org.allbinary.image.gui
class_name ImageIconUnique
extends ImageIcon

const jinterfaces_ImageIconUnique = " "
const jclassname_ImageIconUnique = "org.allbinary.image.gui.ImageIconUnique"
var id = 0

func jfields_ImageIconUnique():
    return self

func jinit_ImageIconUnique_2(bufferedImage, index):
    super.jinit_ImageIcon_1(bufferedImage)
    self.jfields_ImageIconUnique()
    if JThrowable.any_pending and JThrowable.pending != null: return self
    setId_1(index)
    if JThrowable.any_pending and JThrowable.pending != null: return self
    return self

func getId_0():
    return self.id

func setId_1(id):
    self.id = id

