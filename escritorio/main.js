const {app,BrowserWindow,ipcMain,Menu}=require('electron');
const path=require('path');
app.commandLine.appendSwitch('autoplay-policy','no-user-gesture-required');
Menu.setApplicationMenu(null);
function crear(){
  const w=new BrowserWindow({width:1280,height:720,fullscreen:true,backgroundColor:'#000000',title:'Gnomicidio',
    icon:path.join(__dirname,'app','icono.png'),autoHideMenuBar:true,
    webPreferences:{preload:path.join(__dirname,'preload.js'),contextIsolation:true,nodeIntegration:false,backgroundThrottling:false}});
  w.loadFile(path.join(__dirname,'app','index.html'));
  // F11 alterna pantalla completa
  w.webContents.on('before-input-event',(e,i)=>{if(i.type==='keyDown'&&i.key==='F11'){w.setFullScreen(!w.isFullScreen());e.preventDefault();}});
  w.webContents.setWindowOpenHandler(()=>({action:'deny'}));
}
ipcMain.on('salir',()=>app.quit());
app.whenReady().then(crear);
app.on('window-all-closed',()=>app.quit());
