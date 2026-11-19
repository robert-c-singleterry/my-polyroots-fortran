#!/bin/csh
#
echo "Compiler Version:"
if ( ${FPM_FC} == "flang-new" ) then
    flang --version
else
    ${FPM_FC} --version
endif
if ( ${FPM_FC} == 'lfortran' ) then
    setenv save_fflags "${FPM_FFLAGS}"
    setenv FPM_FFLAGS "${FPM_FFLAGS} --legacy-array-sections "
endif
echo
#
fpm build
#
if ( ${FPM_FC} == 'lfortran' ) then
    setenv FPM_FFLAGS "${save_fflags}"
endif
