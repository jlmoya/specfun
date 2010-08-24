// This file is released into the public domain
// This help file was generated using helpupdate at 2010/8/24 - 16:26:25
demopath = get_absolute_file_path("specfun.dem.gateway.sce");
subdemolist = [
"specfun_lambertw", "specfun_lambertw.sce"; ..
"specfun_gammainc", "specfun_gammainc.sce"; ..
];
subdemolist(:,2) = demopath + subdemolist(:,2)
