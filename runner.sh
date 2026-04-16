#!/usr/bin/fish

pandoc fish.md  --standalone --highlight-style=espresso \
     --metadata-file=configs/common.yaml \
    --template=configs/template.html  --toc \
    -o builds/fish.html -V css-path=styles/fish.css \
    --embed-resources   

echo "✅ HTML file successfully built."