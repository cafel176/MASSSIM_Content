rem Re-link libraries

mklink /j %~dp0..\__ExternalActors__ %~dp0.WorldPartition\__ExternalActors__
mklink /j %~dp0..\__ExternalObjects__ %~dp0.WorldPartition\__ExternalObjects__

pause