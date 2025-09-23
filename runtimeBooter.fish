#!/usr/bin/env fish 


#args: run_runtimes(directory dir)

set dir $argv[1] 
cd $dir
#-d - exists && is a directory
if not test -d $dir 
    echo "$dir is not an applicable directory"
    return 1
end

for project in (ls $dir)
    set path "$dir/$project"

    if test -d $path
        echo "Checking project-runtime: $project"
        #nextup n args that copies if local or clones repository (sep branch) 
        if test -f "$path/main.py"; or test -f "$path/app.py"
            echo "adding Python3 runtime in: $proj"
            python3 "$path/main.py" 
        else if test -f "$path/index.html"
            set port (python3 -c "import socket; s=socket.socket(); s.bind(('',0)); print(s.getsockname()[1]); s.close()")
            echo "Adding static website runtime in: $project on port $port"
            python3 -m http.server $port --directory "$path" &
        else if test -f "$path/index.js"
            echo "Running Node: $proj"
            node "$path/index.js" &

        else if test -f "$path/package.json"
            echo "Running NPM project: $proj"
            cd $path
            npm install >/dev/null
            npm run dev &
            cd -

        else if test -f "$path/Makefile"
            echo "Running C-project: $proj"
            cd $path
            make run &
            cd -

        else if count (ls $path/*.csproj ^/dev/null) >/dev/null
            echo "Running .NET project: $proj"
            cd $path
            dotnet run &
            cd -
        else
            echo "No known runtime for $proj"
        end
    end
end

#future directions: sep http and non http runtimes (like gen js/py projects), job (or mulit-task) management, chrome function taht opens each http runtime in a tab...see md file for more

