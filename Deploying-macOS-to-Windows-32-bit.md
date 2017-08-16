The easiest way to deploy from macOS to Windows 32-bit is by using docker image.

1. Make sure you already installed `docker` on your system.
2. Pull docker image for Windows 32-bit, for dynamic linking you can use :

   ```
   docker pull therecipe/qt:windows_32_shared
   ```

   or if you want to use static linking :

   ```
   docker pull therecipe/qt:windows_32_static
   ```

3. Deploy your app :

   ```
   qtdeploy -docker build windows_32_shared
   ```

   or to deploy with static linking :

   ```
   qtdeploy -docker build windows_32_static
   ```

Once the deployment finished, you can start your application by running the executable file that located in folder `deploy/windows` at your project's root directory.