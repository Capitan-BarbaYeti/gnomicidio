const ResEdit=require('resedit'),fs=require('fs');
const [exe,ico]=process.argv.slice(2);
const data=fs.readFileSync(exe);const e=ResEdit.NtExecutable.from(data,{ignoreCert:true});const r=ResEdit.NtExecutableResource.from(e);
const icon=ResEdit.Data.IconFile.from(fs.readFileSync(ico));
const groups=ResEdit.Resource.IconGroupEntry.fromEntries(r.entries);const id=groups.length?groups[0].id:1,lang=groups.length?groups[0].lang:1033;
ResEdit.Resource.IconGroupEntry.replaceIconsForResource(r.entries,id,lang,icon.icons.map(i=>i.data));
const vi=ResEdit.Resource.VersionInfo.fromEntries(r.entries)[0];if(vi){vi.setStringValues({lang:1033,codepage:1200},{ProductName:'Gnomicidio',FileDescription:'Gnomicidio',CompanyName:'CBY Studios',LegalCopyright:'CBY Studios'});vi.outputToResourceEntries(r.entries);}
r.outputResource(e);fs.writeFileSync(exe,Buffer.from(e.generate()));console.log('icono puesto');
