// This file is released into the public domain
// This help file was generated using helpupdate at 2010/9/16 - 15:17:3
demopath = get_absolute_file_path("specfun.dem.gateway.sce");
subdemolist = [
"specfun_log1p", "specfun_log1p.sce"; ..
"specfun_lambertw", "specfun_lambertw.sce"; ..
"specfun_gammainc", "specfun_gammainc.sce"; ..
];
subdemolist(:,2) = demopath + subdemolist(:,2)
