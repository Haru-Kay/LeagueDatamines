@echo off

start /b /wait ruby bincompile.rb 1
start /b /wait ritobin-tools -L warning  -H "Data/hashes/lol" convert -i "bins" -o "temp" -t json -r

start /b /wait ruby stringtable.rb
start /b /wait ruby alpha.rb
start /b /wait ruby cleanup.rb
start /b /wait ruby keyword.rb
pause