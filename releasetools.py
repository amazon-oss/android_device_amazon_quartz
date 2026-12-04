#
# SPDX-FileCopyrightText: The LineageOS Project
# SPDX-License-Identifier: Apache-2.0
#

import common


def AddImage(info, basename, dest):
    data = info.input_zip.read('IMAGES/' + basename)
    common.ZipWriteStr(info.output_zip, basename, data)
    info.script.AppendExtra('package_extract_file("%s", "%s");' % (basename, dest))


def FullOTA_InstallEnd(info):
    AddImage(info, 'vbmeta.img', '/dev/block/platform/soc/11230000.mmc/by-name/vbmeta')
