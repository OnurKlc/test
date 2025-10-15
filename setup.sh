#!/bin/bash

echo "🚀 Setting up TB Monorepo..."

# Check if pnpm is installed
if ! command -v pnpm &> /dev/null
then
    echo "❌ pnpm is not installed. Please install pnpm first:"
    echo "   npm install -g pnpm"
    exit 1
fi

echo "📦 Installing dependencies..."
pnpm install

echo "🔨 Building UI package..."
cd packages/ui
pnpm build
cd ../..

echo "✅ Setup complete!"
echo ""
echo "You can now run:"
echo "  • pnpm dev           - Run all apps"
echo "  • pnpm storybook     - Run Storybook"
echo "  • cd apps/extranet && pnpm dev"
echo "  • cd apps/unique && pnpm dev"