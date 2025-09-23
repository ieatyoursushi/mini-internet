#!/usr/bin/env fish

set base_dir (realpath .)/generatedTestRuntimes

# rm -> mk
if test -d "$base_dir"
    rm -rf "$base_dir"
end
mkdir -p "$base_dir"
cd "$base_dir" || exit 1

function generate_html_runtime
    set dir_name $argv[1]
    mkdir "$dir_name"
    cd "$dir_name"
    echo "<h1>Test Runtime: $dir_name</h1>" > index.html
    cd ..
end
#needs a continuous loop to continue running --- 
function generate_node_runtime
    set dir_name $argv[1]
    mkdir "$dir_name"
    cd "$dir_name"
    echo "console.log('Test Runtime: $dir_name');" > index.js
    echo '{"name": "'$dir_name'", "version": "1.0.0", "main": "index.js"}' > package.json
    cd ..
end

function generate_python_runtime
    set dir_name $argv[1]
    mkdir "$dir_name"
    cd "$dir_name"
    echo "print('Test Runtime: $dir_name')" > app.py
    cd ..
end

for i in (seq 1 10)
    generate_html_runtime "python http $i"
    generate_node_runtime "node $i"
    generate_python_runtime "python $i"
end
# generate_node_runtime "testNodeRuntime"
# generate_python_runtime "testPythonRuntime"

echo "Generated runtimes in $base_dir"
ls -l "$base_dir"

cd ..

