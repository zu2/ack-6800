from build.ab import simplerule
from build.c import cppfile

description = cppfile(
    name="preprocessed",
    srcs=["./descr"],
    deps=["modules/src/em_data"],
)

simplerule(
    name="descr",
    ins=[
        description,
        "util/ego/descr/schemachecker.py",
        "modules/src/em_data+em_mnem_h",
    ],
    outs=["=mc6800.descr"],
    commands=[
        "$(PYTHON) $[ins[1]] $[ins[0]] $[ins[2]]",
        "cp $[ins[0]] $[outs]",
    ],
    label="DESCR",
)
