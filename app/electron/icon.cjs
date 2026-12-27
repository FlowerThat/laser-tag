// Ставит картинку игры на LaserTag.exe
const R=require('resedit'),fs=require('fs');const p=process.argv[2];
const exe=R.NtExecutable.from(fs.readFileSync(p),{ignoreCert:true}),res=R.NtExecutableResource.from(exe),ico=R.Data.IconFile.from(fs.readFileSync(process.argv[3]));
const g=R.Resource.IconGroupEntry.fromEntries(res.entries);console.log('групп',g.length);
for(const e of g)R.Resource.IconGroupEntry.replaceIconsForResource(res.entries,e.id,e.lang,ico.icons.map(i=>i.data));
res.outputResource(exe);fs.writeFileSync(p,Buffer.from(exe.generate()));console.log('ok');
