@echo off
chcp 65001 > nul

set lastcommit=2026-10-05 07:26:00 -0300
set author=Rômulo F. Douro

set now=%date:~6,4%-%date:~3,2%-%date:~0,2% %time:~0,2%:%time:~3,2%
echo.%now%

:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: mensagem inicial
:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: @ECHO Estamos no drive %cd:~0,2%
:: @ECHO Em %~dp0

:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: variáveis com url para download dos programas complementares
:::::::::::::::::::::::::::::::::::::::::::::::::::::
set downvscode=https://vscode.download.prss.microsoft.com/dbazure/download/stable/07f806f999227108933c2e30515b26eecc1fda74/VSCode-win32-x64-1.140.0.zip
set arqvscode=VSCode-win32-x64-1.140.0.zip
set nomevscode=vscode

set downnetbeans=https://dlcdn.apache.org/netbeans/netbeans/27/netbeans-27-bin.zip
set arqnetbeans=netbeans-27-bin.zip
set nomenetbeans=netbeans

set downandroidstudio=https://edgedl.me.gvt1.com/android/studio/ide-zips/2025.2.3.9/android-studio-2025.2.3.9-windows.zip
set arqandroidstudio=android-studio-2025.2.3.9-windows.zip
set downcommandlinetools=https://dl.google.com/android/repository/commandlinetools-win-14742923_latest.zip
set arqcommandlinetools=commandlinetools-win-14742923_latest.zip
set downplatformtools=https://dl.google.com/android/repository/platform-tools-latest-windows.zip
set arqplatformtools=platform-tools-latest-windows.zip
set downflutter=https://storage.googleapis.com/flutter_infra_release/releases/stable/windows/flutter_windows_3.38.9-stable.zip
set arqflutter=flutter_windows_3.38.9-stable.zip

set downnode=https://nodejs.org/dist/v24.18.0/node-v24.18.0-win-x64.zip
set arqnode=node-v24.18.0-win-x64.zip
set nomenode=node-v24.18.0-win-x64

:: visite https://jdk.java.net/archive/ para mais versões
:: set downjdk=https://download.java.net/java/GA/jdk21.0.2/f2283984656d49d69e91c558476027ac/13/GPL/openjdk-21.0.2_windows-x64_bin.zip
:: set arqjdk=openjdk-21.0.2_windows-x64_bin.zip
:: set nomejdk=jdk-21.0.2
:: agora usando M$ 
:: https://learn.microsoft.com/pt-br/java/openjdk/download
set downjdk=https://aka.ms/download-jdk/microsoft-jdk-21.0.13.1-windows-x64.zip
set arqjdk=microsoft-jdk-21.0.13.1-windows-x64.zip
set nomejdk=jdk-21.0.13.1+2

set downgradle=https://services.gradle.org/distributions/gradle-8.12-bin.zip
set arqgradle=gradle-8.12-bin.zip
set nomegradle=gradle-8.12

set downmaven=https://dlcdn.apache.org/maven/maven-3/3.9.16/binaries/apache-maven-3.9.16-bin.zip
set arqmaven=apache-maven-3.9.16-bin.zip
set nomemaven=apache-maven-3.9.16

set downmysql=https://dev.mysql.com/get/Downloads/MySQL-8.0/mysql-8.0.39-winx64.zip
set arqmysql=mysql-8.0.39-winx64.zip
set nomemysql=mysql-8.0.39-winx64

set downmariadb=https://dlm.mariadb.com/3829199/MariaDB/mariadb-11.4.2/winx64-packages/mariadb-11.4.2-winx64.zip
set arqmariadb=mariadb-11.4.2-winx64.zip
set nomemariadb=mariadb-11.4.2-winx64

set downgit=https://github.com/git-for-windows/git/releases/download/v2.41.0.windows.3/PortableGit-2.41.0.3-64-bit.7z.exe
set arqgit=PortableGit-2.41.0.3-64-bit.7z.exe

set downpython=https://www.python.org/ftp/python/3.13.0/python-3.13.0-amd64.exe
set arqpython=python-3.13.0-amd64.exe
set nomepython=python
set downgetpip=https://bootstrap.pypa.io/get-pip.py

::set downdbeaver=https://dbeaver.io/files/dbeaver-ce-latest-win32.win32.x86_64.zip
set downdbeaver=https://dbeaver.io/files/dbeaver-ce-latest-windows-x86_64.zip
::set arqdbeaver=dbeaver-ce-latest-win32.win32.x86_64.zip
set arqdbeaver=dbeaver-ce-26.3.0-windows-x86_64.zip
::set nomedbeaver=dbeaver-ce-latest-win32.win32.x86_64
set nomedbeaver=dbeaver


set downyed=https://www.yworks.com/resources/yed/demo/yEd-3.23.2.zip
set arqyed=yEd-3.23.2.zip
set nomeyed=yEd-3.23.2

set downneo4j=https://neo4j.com/artifact.php?name=neo4j-community-5.17.0-windows.zip
set arqneo4j=neo4j-community-5.17.0-windows.zip
set nomeneo4j=neo4j-community-5.17.0

set downmongodb=https://fastdl.mongodb.org/windows/mongodb-windows-x86_64-8.2.5-signed.msi
set arqmongodb=mongodb-windows-x86_64-8.2.5-signed.msi

set downmongosh=https://downloads.mongodb.com/compass/mongosh-2.6.0-win32-x64.zip
set arqmongosh=mongosh-2.6.0-win32-x64.zip
set nomemongosh=mongosh-2.6.0-win32-x64

set downputty=https://the.earth.li/~sgtatham/putty/latest/w64/putty.exe

set downpostgres=https://get.enterprisedb.com/postgresql/postgresql-15.7-2-windows-x64-binaries.zip
set arqpostgres=postgresql-15.7-2-windows-x64-binaries.zip

set downnotepad=http://download.notepad-plus-plus.org/repository/8.x/8.6.9/npp.8.6.9.portable.x64.zip
set arqnotepad=npp.8.6.9.portable.x64.zip

set downpostman=https://dl.pstmn.io/download/latest/win64
set arqpostman=postman.exe
set downinsomnia=https://updates.insomnia.rest/downloads/windows/latest?app=com.insomnia.app&source=website
set arqinsomnia=insomnia.exe

set downnetcore=https://builds.dotnet.microsoft.com/dotnet/Sdk/10.0.301/dotnet-sdk-10.0.301-win-x64.zip
set arqnetcore=dotnet-sdk-10.0.301-win-x64.zip
set downaspnetcore=https://builds.dotnet.microsoft.com/dotnet/aspnetcore/Runtime/10.0.9/aspnetcore-runtime-10.0.9-win-x64.zip
set arqaspnetcore=aspnetcore-runtime-10.0.9-win-x64.zip

:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: variaveis de ambiente para o windows
:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: [CORRIGIDO] removido o % extra no final de DEVAPP_HOME
set DEVAPP_HOME=%~dp0
set ANDROID_STUDIO_HOME=%~dp0android\android-studio
set ANDROID_HOME=%~dp0android\sdk
set ANDROID_SDK_ROOT=%~dp0android\sdk
set FLUTTER_HOME=%~dp0flutter
set JAVA_HOME=%~dp0jdk
set MAVEN_HOME=%~dp0maven
set NODE_HOME=%~dp0node
set VSCODE_HOME=%~dp0vscode
set NETBEANS_HOME=%~dp0netbeans
set DBEAVER_HOME=%~dp0dbeaver
set MARIADB_HOME=%~dp0mariadb
set MYSQL_HOME=%~dp0mysql
set WGET_HOME=%~dp0wget
set SEVENZIP_HOME=%~dp0sevenzip
set NOTEPAD_HOME=%~dp0notepad
set GIT_HOME=%~dp0git
set PYTHON_HOME=%~dp0python
set NEO4J_HOME=%~dp0neo4j
set MONGODB_HOME=%~dp0mongodb
set MONGOSH_HOME=%~dp0mongosh
set PUTTY_HOME=%~dp0putty
set POSTGRES_HOME=%~dp0pgsql
set GRADLE_HOME=%~dp0gradle

set DOTNET_HOME=%~dp0dotnet
set DOTNET_ROOT=%~dp0dotnet

SET PGDATA=%POSTGRES_HOME%\data
SET PGDATABASE=postgres
SET PGUSER=postgres
SET PGPORT=5439
SET PGLOCALEDIR=%POSTGRES_HOME%\share\locale

SET SCRIPTSDIR=%~dp0scripts

:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: altera o path do windows adicionando os novos diretórios
:::::::::::::::::::::::::::::::::::::::::::::::::::::
set PathAUX=%DEVAPP_HOME%;%JAVA_HOME%\bin;%MAVEN_HOME%\bin;%NODE_HOME%;%ANDROID_HOME%\platform-tools;%ANDROID_HOME%\emulator;%ANDROID_HOME%\tools;%VSCODE_HOME%;%WGET_HOME%;%SEVENZIP_HOME%;%NOTEPAD_HOME%;%GIT_HOME%\bin;%PYTHON_HOME%;%PYTHON_HOME%\Scripts;%NEO4J_HOME%;%MONGODB_HOME%\MongoDB\Server\8.2\bin;%MONGODB_HOME%\System64;%MONGOSH_HOME%;%PUTTY_HOME%
set PathAUX=%PathAUX%;%ANDROID_HOME%\cmdline-tools\latest\bin;%ANDROID_HOME%\platform-tools
set PathAUX=%PathAUX%;%POSTGRES_HOME%\bin
set PathAUX=%PathAUX%;%FLUTTER_HOME%\bin
set PathAUX=%PathAUX%;%GRADLE_HOME%\bin
set PathAUX=%PathAUX%;%DOTNET_HOME%\;%DOTNET_ROOT%\
set PathAUX=%PathAUX%;%SCRIPTSDIR%\
:: [CORRIGIDO] uso de aspas em set para evitar problemas com espaços
set "Path=%PathAUX%;%Path%"
::::::::::::::::::::::::::::::::::::::::::::::::::::

:TOP
cls
color 1F
ECHO -------------------------------------------------------
ECHO     DEVAPP - Prof. Rômulo (rfdouro@gmail.com)
ECHO.    Versão: %lastcommit%
ECHO     Autor:  %author%
ECHO.
ECHO     %now%
ECHO -------------------------------------------------------
ECHO.
ECHO --^>  SEMPRE EXECUTE OS PROGRAMAS AQUI ("start.bat") ^<--
ECHO.
ECHO -------------------------------------------------------
ECHO --- OPCOES --------------------------------------------
ECHO ( 0 ) SAIR
ECHO -----------------------------------------------------
ECHO ( 1 ) PROGRAMAÇÃO E BANCO DE DADOS
ECHO ( 2 ) INSTALAÇÕES
ECHO ( 3 ) AUXILIARES
ECHO ::::::::::::::::::::::::::::::::::::::::::::::::::::::::
SET /P UserInput=Escolha uma opcao:
ECHO.
cls
ECHO Opcao escolhida = %UserInput%
ECHO.
SET /A Evaluated=UserInput
if %Evaluated% EQU %UserInput% (
    IF %UserInput% EQU 0 ( GOTO :EOF )
    IF %UserInput% EQU 1 ( GOTO :Executar )
    IF %UserInput% EQU 2 ( GOTO :Instalar )
    IF %UserInput% EQU 3 ( GOTO :Auxiliares )
) ELSE (
    ECHO Non-Integer
)
GOTO :TOP

:Executar
color E0
ECHO --- OPÇÕES DE EXECUÇÃO (ordem alfabética) -------------
ECHO ( 0 ) Voltar
ECHO -----------------------------------------------------
ECHO ( 1 ) ANDROID STUDIO
ECHO ( 2 ) DBEAVER
ECHO ( 3 ) INSOMNIA
ECHO ( 4 ) MARIADB
ECHO ( 5 ) MONGODB
ECHO ( 6 ) MONGOSH
ECHO ( 7 ) MYSQL
ECHO ( 8 ) NEO4J
ECHO ( 9 ) NETBEANS
ECHO (10 ) NOTEPAD++
ECHO (11 ) POSTGRES
ECHO (12 ) POSTMAN
ECHO (13 ) PUTTY
ECHO (14 ) VSCODE
ECHO :::::::::::::::::::::::::::::::::::::::::::::::::::::
SET /P UserInput=Escolha uma opcao:
ECHO.
cls
ECHO Opcao escolhida = %UserInput%
ECHO.
SET /A Evaluated=UserInput
if %Evaluated% EQU %UserInput% (
    IF %UserInput% EQU 0 ( GOTO :TOP )
    IF %UserInput% EQU 1 ( GOTO :ExecANDROIDSTUDIO )
    IF %UserInput% EQU 2 ( GOTO :ExecDBEAVER )
    IF %UserInput% EQU 3 ( GOTO :ExecINSOMNIA )
    IF %UserInput% EQU 4 ( GOTO :ExecMARIADB )
    IF %UserInput% EQU 5 ( GOTO :ExecMONGODB )
    IF %UserInput% EQU 6 ( GOTO :ExecMONGOSH )
    IF %UserInput% EQU 7 ( GOTO :ExecMYSQL )
    IF %UserInput% EQU 8 ( GOTO :ExecNEO4J )
    IF %UserInput% EQU 9 ( GOTO :ExecNETBEANS )
    IF %UserInput% EQU 10 ( GOTO :ExecNOTEPAD )
    IF %UserInput% EQU 11 ( GOTO :ExecPOSTGRES )
    IF %UserInput% EQU 12 ( GOTO :ExecPOSTMAN )
    IF %UserInput% EQU 13 ( GOTO :ExecPUTTY )
    IF %UserInput% EQU 14 ( GOTO :ExecVSCODE )
) ELSE (
    ECHO Non-Integer
)
GOTO :TOP

:Instalar
color A0
ECHO --- OPÇÕES DE INSTALAÇÃO (ordem alfabética) ------------
ECHO ( 0 ) Voltar
ECHO -----------------------------------------------------
ECHO ( 1 ) ANDROID STUDIO **Use SDK Android em DEVAPP\android\sdk**
ECHO ( 2 ) DBEAVER
ECHO ( 3 ) FLUTTER SDK
ECHO ( 4 ) GIT
ECHO ( 5 ) GRADLE
ECHO ( 6 ) JDK + MAVEN
ECHO ( 7 ) MARIADB
ECHO ( 8 ) MONGODB
ECHO ( 9 ) MONGOSH
ECHO (10 ) MYSQL
ECHO (11 ) NEO4J
ECHO (12 ) NETBEANS
ECHO (13 ) NETCORE
ECHO (14 ) NODE + GIT
ECHO (15 ) NOTEPAD++
ECHO (16 ) POSTGRES
ECHO (17 ) PUTTY
ECHO (18 ) PYTHON
ECHO (19 ) SDK ANDROID CLI BÁSICO
ECHO (20 ) VSCODE + CONFIGURAÇÕES
ECHO (21 ) GERENCIAR EXTENSÕES VSCODE (por categorias)
ECHO :::::::::::::::::::::::::::::::::::::::::::::::::::::
SET /P UserInput=Escolha uma opcao:
ECHO.
cls
ECHO Opcao escolhida = %UserInput%
ECHO.
SET /A Evaluated=UserInput
if %Evaluated% EQU %UserInput% (
    IF %UserInput% EQU 0 ( GOTO :TOP )
    IF %UserInput% EQU 1 ( GOTO :BaixaANDROID )
    IF %UserInput% EQU 2 ( GOTO :BaixaDBEAVER )
    IF %UserInput% EQU 3 ( GOTO :BaixaFlutter )
    IF %UserInput% EQU 4 ( GOTO :BaixaGIT )
    IF %UserInput% EQU 5 ( GOTO :BaixaGradle )
    IF %UserInput% EQU 6 ( GOTO :BaixaJDK )
    IF %UserInput% EQU 7 ( GOTO :BaixaMARIADB )
    IF %UserInput% EQU 8 ( GOTO :BaixaMongoDB )
    IF %UserInput% EQU 9 ( GOTO :BaixaMongoSH )
    IF %UserInput% EQU 10 ( GOTO :BaixaMYSQL )
    IF %UserInput% EQU 11 ( GOTO :BaixaNEO4J )
    IF %UserInput% EQU 12 ( GOTO :BaixaNETBEANS )
    IF %UserInput% EQU 13 ( GOTO :BaixaNetCore )
    IF %UserInput% EQU 14 ( GOTO :BaixaNode )
    IF %UserInput% EQU 15 ( GOTO :BaixaNOTEPAD )
    IF %UserInput% EQU 16 ( GOTO :BaixaPOSTGRES )
    IF %UserInput% EQU 17 ( GOTO :BaixaPUTTY )
    IF %UserInput% EQU 18 ( GOTO :BaixaPYTHON )
    IF %UserInput% EQU 19 ( GOTO :BaixaSDKANDROID )
    IF %UserInput% EQU 20 ( GOTO :BaixaVSCODE )
    IF %UserInput% EQU 21 ( GOTO :GerenciarExtensoes )
) ELSE (
    ECHO Non-Integer
)
GOTO :TOP

:Auxiliares
color B0
ECHO --- OPÇÕES AUXILIARES (ordem alfabética) --------------
ECHO ( 0 ) Voltar
ECHO -----------------------------------------------------
ECHO ( 1 ) CMD
ECHO ( 2 ) CREATELY
ECHO ( 3 ) DB DIAGRAM
ECHO ( 4 ) DRAW.IO
ECHO ( 5 ) EXCALIDRAW
ECHO ( 6 ) MERMAID
ECHO ( 7 ) SMART DRAW
ECHO ( 8 ) VISUAL PARADIGM ONLINE
ECHO ( 9 ) YED ONLINE
ECHO :::::::::::::::::::::::::::::::::::::::::::::::::::::
SET /P UserInput=Escolha uma opcao:
ECHO.
cls
ECHO Opcao escolhida = %UserInput%
ECHO.
SET /A Evaluated=UserInput
if %Evaluated% EQU %UserInput% (
    IF %UserInput% EQU 0 ( GOTO :TOP )
    IF %UserInput% EQU 1 ( GOTO :AbreCMD )
    IF %UserInput% EQU 2 ( GOTO :AbreCreately )
    IF %UserInput% EQU 3 ( GOTO :AbreDBDiagram )
    IF %UserInput% EQU 4 ( GOTO :AbreDrawIO )
    IF %UserInput% EQU 5 ( GOTO :AbreExcalidraw )
    IF %UserInput% EQU 6 ( GOTO :AbreMermaid )
    IF %UserInput% EQU 7 ( GOTO :AbreSmartDraw )
    IF %UserInput% EQU 8 ( GOTO :AbreVisualParadigm )
    IF %UserInput% EQU 9 ( GOTO :AbreYed )
) ELSE (
    ECHO Non-Integer
)
GOTO :TOP

:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: seção de execuções
:::::::::::::::::::::::::::::::::::::::::::::::::::::

:AbreCMD
start "CMD" cmd /c "start"
GOTO :TOP

:AbreCreately
start https://app.creately.com/d/start/dashboard
GOTO :TOP

:AbreDBDiagram
start https://dbdiagram.io/home
GOTO :TOP

:AbreDrawIO
start https://app.diagrams.net/
GOTO :TOP

:AbreExcalidraw
start https://excalidraw.com/
GOTO :TOP

:AbreMermaid
start https://www.mermaidchart.com/play
GOTO :TOP

:AbreSmartDraw
start https://www.smartdraw.com/entity-relationship-diagram/er-diagram-tool.htm
GOTO :TOP

:AbreVisualParadigm
start https://online.visual-paradigm.com/pt/diagrams/solutions/free-visual-paradigm-online/
GOTO :TOP

:AbreYed
start https://www.yworks.com/yed-live/
GOTO :TOP

:ExecANDROIDSTUDIO
IF EXIST "%ANDROID_STUDIO_HOME%\bin\studio64.exe" (
    start "" "%ANDROID_STUDIO_HOME%\bin\studio64.exe"
) ELSE (
    color 4F
    ECHO ANDROID STUDIO NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:ExecDBEAVER
IF EXIST "%DBEAVER_HOME%\dbeaver.exe" (
    start "" "%DBEAVER_HOME%\dbeaver.exe"
) ELSE (
    color 4F
    ECHO DBEAVER NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:ExecINSOMNIA
IF EXIST "%DEVAPP_HOME%insomnia.exe" (
    start "" "%DEVAPP_HOME%insomnia.exe"
) ELSE (
    color 4F
    ECHO INSOMNIA NAO INSTALADO.
    ECHO CLIQUE PARA PROSSEGUIR COM A INSTALACAO
    ECHO ......................................
    PAUSE
    GOTO :BaixaINSOMNIA
)
GOTO :TOP

:ExecMARIADB
IF EXIST "%MARIADB_HOME%\bin\mysql_install_db.exe" (
    start "Mariadb" cmd /c "ECHO ATENCAO & ECHO --------------------------------------- & ECHO Nao feche essa janela enquanto estiver usando o MariaDB & ECHO O MariaDB estara rodando na porta 3360 e a senha e SECRET & ECHO --------------------------------------- & pause & "%MARIADB_HOME%"\bin\mysql_install_db --password=SECRET & "%MARIADB_HOME%"\bin\mysqld --port=3360 --console"
) ELSE (
    color 4F
    ECHO MARIADB NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:ExecMONGODB
IF EXIST "%MONGODB_HOME%\MongoDB\Server\8.2\bin\mongod.exe" (
    cmd /c start "MongoDB" "%MONGODB_HOME%\MongoDB\Server\8.2\bin\mongod.exe" --dbpath "%MONGODB_HOME%\data"
) ELSE (
    color 4F
    ECHO MONGODB NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:ExecMONGOSH
IF EXIST "%MONGOSH_HOME%\bin\mongosh.exe" (
    cmd /c start "MongoSH" "%MONGOSH_HOME%\bin\mongosh.exe"
) ELSE (
    color 4F
    ECHO MONGOSH NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:ExecMYSQL
IF EXIST "%MYSQL_HOME%\bin\mysqld.exe" (
    start "MYSQL" cmd /c "ECHO ATENCAO & ECHO --------------------------------------- & ECHO Nao feche essa janela enquanto estiver usando o MySQL & ECHO O MySQL estara rodando na porta 3360 com usuario root sem senha & ECHO --------------------------------------- & pause & "%MYSQL_HOME%\bin\mysqld" --initialize-insecure & "%MYSQL_HOME%\bin\mysqld" --standalone --console --datadir="%MYSQL_HOME%\data" --port=3360"
) ELSE (
    color 4F
    ECHO MYSQL NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:ExecNEO4J
IF EXIST "%NEO4J_HOME%\bin\neo4j.bat" (
    start "NEO4J" "%NEO4J_HOME%\bin\neo4j.bat" console
) ELSE (
    color 4F
    ECHO NEO4J NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:ExecNETBEANS
IF EXIST "%NETBEANS_HOME%\bin\netbeans64.exe" (
    cmd /c start "" "%NETBEANS_HOME%\bin\netbeans64.exe" --jdkhome "%JAVA_HOME%"
) ELSE (
    color 4F
    ECHO NETBEANS NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:: [CORRIGIDO] usar caminho completo do notepad++
:ExecNOTEPAD
IF EXIST "%NOTEPAD_HOME%\notepad++.exe" (
    start "" "%NOTEPAD_HOME%\notepad++.exe"
) ELSE (
    color 4F
    ECHO NOTEPAD++ NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:ExecPOSTGRES
IF EXIST "%POSTGRES_HOME%\bin\initdb.exe" (
    ECHO Postgres existe
) ELSE (
    color 4F
    ECHO POSTGRES NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
    GOTO :TOP
)

IF EXIST "%POSTGRES_HOME%\data" (
    ECHO Postgres tem instancia.
) ELSE (
    ECHO Primeira execucao do postgres.
    "%POSTGRES_HOME%\bin\initdb" -U postgres -A trust
)
taskkill /F /IM "postgres.exe" >nul 2>&1
start "postgres" cmd /c "ECHO ATENCAO & ECHO --------------------------------------- & ECHO Nao feche essa janela enquanto estiver usando o postgres & ECHO O postgres estara rodando na porta %PGPORT% & ECHO --------------------------------------- & pause & "%POSTGRES_HOME%"\bin\pg_ctl -D "%POSTGRES_HOME%"\data -l "%POSTGRES_HOME%"\logfile start && ECHO para fechar o banco continue abaixo... && PAUSE && "%POSTGRES_HOME%"\bin\pg_ctl -D "%POSTGRES_HOME%"\data stop"
GOTO :TOP

:ExecPOSTMAN
IF EXIST "%DEVAPP_HOME%postman.exe" (
    start "" "%DEVAPP_HOME%postman.exe"
) ELSE (
    color 4F
    ECHO POSTMAN NAO INSTALADO.
    ECHO CLIQUE PARA PROSSEGUIR COM A INSTALACAO
    ECHO ......................................
    PAUSE
    GOTO :BaixaPOSTMAN
)
GOTO :TOP

:ExecPUTTY
IF EXIST "%PUTTY_HOME%\putty.exe" (
    cmd /c start "Putty" "%PUTTY_HOME%\putty.exe"
) ELSE (
    color 4F
    ECHO PUTTY NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:: [CORRIGIDO] limpeza do cache jdt_ws antes de abrir o VS Code
:ExecVSCODE
IF EXIST "%VSCODE_HOME%\code.exe" (
    if exist "%VSCODE_HOME%\userdir\workspaceStorage" (
        for /d %%D in ("%VSCODE_HOME%\userdir\workspaceStorage\*") do (
            if exist "%%D\redhat.java\jdt_ws" (
                echo Limpando cache Java LS: %%D\redhat.java\jdt_ws
                rmdir /s /q "%%D\redhat.java\jdt_ws" 2>nul
            )
        )
    )
    cmd /c start "" "%VSCODE_HOME%\code.exe" --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir"
) ELSE (
    color 4F
    ECHO VSCODE NAO INSTALADO - USE A OPCAO DE INSTALACAO
    ECHO ......................................
    PAUSE
)
GOTO :TOP

:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: seção de instalações
:::::::::::::::::::::::::::::::::::::::::::::::::::::

:ExecINSTVUE
start "Instala vue" cmd /c "npm i -g @vue/cli"
GOTO :TOP

:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: seção de downloads propriamente ditos
:::::::::::::::::::::::::::::::::::::::::::::::::::::

:BaixaANDROID
cd "%ANDROID_STUDIO_HOME%"
cd..
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downandroidstudio%
7za x %arqandroidstudio%
del %arqandroidstudio%
pause
GOTO :TOP

:BaixaDBEAVER
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downdbeaver%
7za x %arqdbeaver%
del /F %arqdbeaver%
pause
GOTO :TOP

:BaixaFlutter
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downflutter%
if exist flutter (
    rmdir /S /Q flutter
)
7za x %arqflutter%
del /F %arqflutter%
pause
GOTO :TOP

:BaixaGIT
cd %~dp0
if exist git (
    rmdir /S /Q git
)
mkdir git
cd "%GIT_HOME%"
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downgit%
7za x %arqgit%
del /F %arqgit%
pause
cd %~dp0
GOTO :TOP

:BaixaGradle
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downgradle%
if exist gradle (
    rmdir /S /Q gradle
)
7za x %arqgradle%
del /F %arqgradle%
ren %nomegradle% gradle
cd %~dp0
pause
GOTO :TOP

:BaixaJDK
cd %~dp0
if exist jdk (
    rmdir /S /Q jdk
)
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downjdk%
7za x %arqjdk%
del /F %arqjdk%
ren %nomejdk% jdk
cd %~dp0
GOTO :BaixaMaven

:BaixaMaven
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downmaven%
if exist maven (
    rmdir /S /Q maven
)
7za x %arqmaven%
del /F %arqmaven%
ren %nomemaven% maven
cd %~dp0
GOTO :TOP

:BaixaMARIADB
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downmariadb%
if exist mariadb (
    rmdir /S /Q mariadb
)
7za x %arqmariadb%
del /F %arqmariadb%
ren %nomemariadb% mariadb
GOTO :TOP

:BaixaMongoDB
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downmongodb% -O %arqmongodb%
if exist "%MONGODB_HOME%" (
    rmdir /S /Q "%MONGODB_HOME%"
)
mkdir "%MONGODB_HOME%" && mkdir "%MONGODB_HOME%\data"
msiexec /a "%arqmongodb%" /qb TARGETDIR="%MONGODB_HOME%" && del /F %arqmongodb%
pause
GOTO :TOP

:BaixaMongoSH
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downmongosh% -O %arqmongosh%
if exist "%MONGOSH_HOME%" (
    rmdir /S /Q "%MONGOSH_HOME%"
)
7za x %arqmongosh% && del /F %arqmongosh%
ren %nomemongosh% mongosh
pause
GOTO :TOP

:BaixaMYSQL
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downmysql%
if exist mysql (
    rmdir /S /Q mysql
)
7za x %arqmysql%
del /F %arqmysql%
ren %nomemysql% mysql
GOTO :TOP

:BaixaNEO4J
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downneo4j% -O %arqneo4j%
if exist "%NEO4J_HOME%" (
    rmdir /S /Q "%NEO4J_HOME%"
)
7za x %arqneo4j%
del /F %arqneo4j%
ren %nomeneo4j% neo4j
pause
GOTO :TOP

:BaixaNETBEANS
cd %~dp0
if exist "%NETBEANS_HOME%" (
    rmdir /q /s "%NETBEANS_HOME%"
)
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downnetbeans%
7za x %arqnetbeans%
del /F %arqnetbeans%
pause
GOTO :TOP

:BaixaNetCore
cd %~dp0
if exist "%DOTNET_HOME%" (
    rmdir /S /Q "%DOTNET_HOME%"
)
mkdir "%DOTNET_HOME%"
cd "%DOTNET_HOME%"
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downnetcore%
7za x %arqnetcore% && del /F %arqnetcore%
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downaspnetcore%
7za x %arqaspnetcore% && del /F %arqaspnetcore%
pause
GOTO :TOP

:BaixaNode
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downnode%
if exist node (
    rmdir /S /Q node
)
7za x %arqnode%
del /F %arqnode%
ren %nomenode% node
cd %~dp0
GOTO :BaixaGIT

:BaixaNOTEPAD
cd %~dp0
if exist "%NOTEPAD_HOME%" (
    rmdir /q /s "%NOTEPAD_HOME%"
)
wget --dns-servers=8.8.8.8,1.1.1.1 --auth-no-challenge %downnotepad%
7za x %arqnotepad% -onotepad
del /F %arqnotepad%
pause
GOTO :TOP

:BaixaPOSTGRES
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downpostgres%
if exist pgsql (
    rmdir /S /Q pgsql
)
7za x %arqpostgres%
del /F %arqpostgres%
GOTO :TOP

:BaixaPOSTMAN
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downpostman% -O %arqpostman%
pause
GOTO :TOP

:BaixaINSOMNIA
cd %~dp0
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downinsomnia% -O %arqinsomnia%
pause
GOTO :TOP

:BaixaPUTTY
cd %~dp0
if exist "%PUTTY_HOME%" (
    rmdir /S /Q "%PUTTY_HOME%"
)
mkdir "%PUTTY_HOME%"
cd "%PUTTY_HOME%"
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downputty%
pause
GOTO :TOP

:BaixaPYTHON
cd %~dp0
if exist "%PYTHON_HOME%" (
    rmdir /S /Q "%PYTHON_HOME%"
)
mkdir "%PYTHON_HOME%"
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downpython%
%arqpython% InstallAllUsers=0 Include_launcher=0 Include_test=0 DefaultJustForMeTargetDir="%PYTHON_HOME%" SimpleInstall=1 SimpleInstallDescription="Instala em %PYTHON_HOME%"
del /F %arqpython%
pause
GOTO :TOP

:BaixaSDKANDROID
cd %~dp0
if not exist "%ANDROID_HOME%" (
    mkdir "%ANDROID_HOME%"
)
cd "%ANDROID_HOME%"
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downcommandlinetools%
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downplatformtools%
7za x %arqcommandlinetools% -ocmdline-tools
cd cmdline-tools
ren cmdline-tools latest
cd..
del %arqcommandlinetools%*
7za x %arqplatformtools%
del %arqplatformtools%*
pause
GOTO :TOP

:BaixaVSCODE
cd %~dp0
if not exist "%VSCODE_HOME%" (
    mkdir "%VSCODE_HOME%"
)
cd "%VSCODE_HOME%"
wget --dns-servers=8.8.8.8,1.1.1.1 --no-check-certificate %downvscode%
7za x %arqvscode%
del /F %arqvscode%
mkdir userdir
cd userdir
mkdir User
cd %~dp0
:: [CORRIGIDO] verifica se settings.json existe antes de copiar
if exist "%~dp0settings.json" (
    copy "%~dp0settings.json" "%VSCODE_HOME%\userdir\User\settings.json" >nul
) ELSE (
    ECHO AVISO: settings.json nao encontrado em %~dp0
)
GOTO :TOP

:::::::::::::::::::::::::::::::::::::::::::::::::::::
:: Gerenciamento de extensões do VS Code por categorias
:::::::::::::::::::::::::::::::::::::::::::::::::::::

:GerenciarExtensoes
cls
color A0
ECHO --- GERENCIAR EXTENSÕES VSCODE ------------------------
ECHO ( 0 ) Voltar
ECHO -----------------------------------------------------
ECHO ( 1 ) JAVA / SPRING
ECHO ( 2 ) FRONTEND (HTML/CSS/JS/Vue/React)
ECHO ( 3 ) PYTHON
ECHO ( 4 ) .NET / C#
ECHO ( 5 ) FLUTTER / DART
ECHO ( 6 ) UTILITÁRIOS (Git, Markdown, etc.)
ECHO ( 7 ) TODAS AS EXTENSÕES (instalação completa)
ECHO :::::::::::::::::::::::::::::::::::::::::::::::::::::
SET /P UserInput=Escolha uma opcao:
ECHO.
cls
ECHO Opcao escolhida = %UserInput%
ECHO.
SET /A Evaluated=UserInput
if %Evaluated% EQU %UserInput% (
    IF %UserInput% EQU 0 ( GOTO :Instalar )
    IF %UserInput% EQU 1 ( GOTO :InstalarExtJava )
    IF %UserInput% EQU 2 ( GOTO :InstalarExtFront )
    IF %UserInput% EQU 3 ( GOTO :InstalarExtPython )
    IF %UserInput% EQU 4 ( GOTO :InstalarExtDotnet )
    IF %UserInput% EQU 5 ( GOTO :InstalarExtFlutter )
    IF %UserInput% EQU 6 ( GOTO :InstalarExtUtils )
    IF %UserInput% EQU 7 ( GOTO :InstalarExtTodas )
) ELSE (
    ECHO Non-Integer
)
GOTO :GerenciarExtensoes

:: [CORRIGIDO] Java/Spring: apenas os 2 packs + extras, sem duplicatas
:InstalarExtJava
ECHO Instalando extensões para Java/Spring...
cd "%VSCODE_HOME%\bin\"
call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vscjava.vscode-java-pack ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vmware.vscode-boot-dev-pack ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vscjava.vscode-gradle ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension gabrielbb.vscode-lombok ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension juhahinkula.thymeleaf ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension samuel-weinhardt.vscode-jsp-lang
pause
GOTO :GerenciarExtensoes

:InstalarExtFront
ECHO Instalando extensões para Frontend (HTML/CSS/JS/Vue/React)...
cd "%VSCODE_HOME%\bin\"
:: [CORRIGIDO] removido wscats.vue (redundante com Volar)
call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension esbenp.prettier-vscode ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension dbaeumer.vscode-eslint ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension formulahendry.auto-close-tag ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension formulahendry.auto-rename-tag ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension formulahendry.code-runner ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ritwickdey.liveserver ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension zignd.html-css-class-completion ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension mrmlnc.vscode-scss ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vue.volar ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension hollowtree.vue-snippets ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension dsznajder.es7-react-js-snippets ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension jakewilson.vscode-cdnjs
pause
GOTO :GerenciarExtensoes

:InstalarExtPython
ECHO Instalando extensões para Python...
cd "%VSCODE_HOME%\bin\"
call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ms-python.python ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ms-python.vscode-pylance
pause
GOTO :GerenciarExtensoes

:InstalarExtDotnet
ECHO Instalando extensões para .NET/C#...
cd "%VSCODE_HOME%\bin\"
call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ms-dotnettools.csharp ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ms-dotnettools.vscode-dotnet-runtime ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension jmrog.vscode-nuget-package-manager
pause
GOTO :GerenciarExtensoes

:InstalarExtFlutter
ECHO Instalando extensões para Flutter/Dart...
cd "%VSCODE_HOME%\bin\"
call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension dart-code.dart-code ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension dart-code.flutter ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension alexisvt.flutter-snippets ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension rexthedev.flutter-preview
pause
GOTO :GerenciarExtensoes

:InstalarExtUtils
ECHO Instalando extensões utilitárias...
cd "%VSCODE_HOME%\bin\"
call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension eamodio.gitlens ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension streetsidesoftware.code-spell-checker ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension aaron-bond.better-comments ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension yzhang.markdown-all-in-one ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension yzane.markdown-pdf ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension pkief.material-icon-theme ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vscode-icons-team.vscode-icons ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension editorconfig.editorconfig ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension christian-kohler.npm-intellisense ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension christian-kohler.path-intellisense ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension mechatroner.rainbow-csv ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension grogdunn.netbeans-keybindings ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension obrejla.netbeans-light-theme ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension marp-team.marp-vscode ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension kino6.markdown-studio-local ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension katsuyuzu.marp-to-editable-pptx
pause
GOTO :GerenciarExtensoes

:: [CORRIGIDO] "Todas" agora com Java/Spring sem duplicatas
:InstalarExtTodas
ECHO Instalando TODAS as extensões (pode demorar)...
cd "%VSCODE_HOME%\bin\"
call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vscjava.vscode-java-pack ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vmware.vscode-boot-dev-pack ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vscjava.vscode-gradle ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension gabrielbb.vscode-lombok ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension juhahinkula.thymeleaf ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension samuel-weinhardt.vscode-jsp-lang ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension esbenp.prettier-vscode ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension dbaeumer.vscode-eslint ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension formulahendry.auto-close-tag ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension formulahendry.auto-rename-tag ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension formulahendry.code-runner ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ritwickdey.liveserver ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension zignd.html-css-class-completion ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension mrmlnc.vscode-scss ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vue.volar ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension hollowtree.vue-snippets ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension dsznajder.es7-react-js-snippets ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ms-python.python ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ms-python.vscode-pylance ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ms-dotnettools.csharp ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension ms-dotnettools.vscode-dotnet-runtime ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension jmrog.vscode-nuget-package-manager ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension dart-code.dart-code ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension dart-code.flutter ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension alexisvt.flutter-snippets ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension rexthedev.flutter-preview ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension eamodio.gitlens ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension streetsidesoftware.code-spell-checker ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension aaron-bond.better-comments ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension yzhang.markdown-all-in-one ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension yzane.markdown-pdf ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension pkief.material-icon-theme ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension vscode-icons-team.vscode-icons ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension editorconfig.editorconfig ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension christian-kohler.npm-intellisense ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension christian-kohler.path-intellisense ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension mechatroner.rainbow-csv ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension grogdunn.netbeans-keybindings ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension obrejla.netbeans-light-theme ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension jakewilson.vscode-cdnjs ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension marp-team.marp-vscode ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension kino6.markdown-studio-local ^
&& call code --extensions-dir "%VSCODE_HOME%\extensions" --user-data-dir "%VSCODE_HOME%\userdir" --install-extension katsuyuzu.marp-to-editable-pptx
pause
GOTO :GerenciarExtensoes
