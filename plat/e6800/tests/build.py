from build.ab import export
from build.ack import ackcprogram
from build.utils import test
from tests.plat.build import plat_testsuite

standard = plat_testsuite(
    name="standard_tests",
    plat="e6800",
    method="plat/e6800/tests/test-wrapper.sh",
    sets=["core", "bugs", "m2"],
)

ncg = test(
    name="ncg_test",
    ins=[
        "tests/plat/testdriver.sh",
        "plat/e6800/tests/test-wrapper.sh",
        "util/build+testrunner",
        ackcprogram(
            name="ncg_bin",
            srcs=["./ncg,e,-O0,.e"],
            lang="e",
            plat="e6800",
            cflags=["-O0"],
            deps=[".+lib"],
        ),
    ],
    commands=["$[ins[0]] $[ins[1]] $[ins[3]] 15 $[ins[2]]"],
)

export(name="tests", deps=[standard, ncg])
