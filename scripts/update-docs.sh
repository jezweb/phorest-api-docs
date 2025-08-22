#!/bin/bash
# Update Phorest API documentation from latest OpenAPI specification

set -e

echo "🔄 Updating Phorest API Documentation..."

# Download latest OpenAPI spec
echo "📥 Downloading latest OpenAPI specification..."
curl -o openapi.json https://platform.phorest.com/third-party-api-server/v3/api-docs

# Convert to markdown
echo "📝 Converting OpenAPI to Markdown..."
npx widdershins \
  --language_tabs 'shell:Shell' 'javascript:JavaScript' 'python:Python' \
  --outfile api-reference/phorest-api.md \
  openapi.json

# Split into sections
echo "✂️  Splitting documentation into sections..."
python3 scripts/split-docs.py

# Check file count
section_count=$(ls -1 api-reference/sections/*.md | wc -l)
echo "📊 Created $section_count documentation sections"

# Get file sizes
api_size=$(du -h api-reference/phorest-api.md | cut -f1)
spec_size=$(du -h openapi.json | cut -f1)

echo "📏 Documentation sizes:"
echo "  - OpenAPI spec: $spec_size"
echo "  - Markdown docs: $api_size" 
echo "  - Split sections: $section_count files"

echo "✅ Documentation update complete!"
echo ""
echo "🚀 Next steps:"
echo "  1. Review the updated documentation"
echo "  2. Commit changes: git add -A && git commit -m 'Update API docs'"
echo "  3. Push to GitHub: git push"