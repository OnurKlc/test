# TB Monorepo

A pnpm workspace monorepo with Next.js applications and shared UI components.

## Structure

```
tb-monorepo/
├── apps/
│   ├── extranet/          # Next.js app using shared UI components
│   └── unique/            # Next.js app using shared UI components
├── packages/
│   └── ui/                # Shared UI component library
├── package.json
└── pnpm-workspace.yaml
```

## Getting Started

### Prerequisites

- Node.js >= 18.0.0
- pnpm >= 8.0.0

### Installation

```bash
# Install all dependencies
pnpm install

# Build the UI package (required before running apps)
cd packages/ui
pnpm build
cd ../..
```

## Workspaces

### Apps

#### Extranet (`apps/extranet`)
Next.js application demonstrating the use of shared UI components.

```bash
# Development
cd apps/extranet
pnpm dev

# Build
pnpm build

# Start production server
pnpm start
```

#### Unique (`apps/unique`)
Next.js application demonstrating the use of shared UI components.

```bash
# Development
cd apps/unique
pnpm dev

# Build
pnpm build

# Start production server
pnpm start
```

### Packages

#### UI (`packages/ui`)
Shared component library built with:
- **Tailwind CSS** - Utility-first CSS framework
- **shadcn/ui** - Re-usable components built with Radix UI and Tailwind
- **Storybook** - Component documentation and development

**Components:**
- Button - Multiple variants (default, destructive, outline, secondary, ghost, link)
- Input - Text input with multiple types
- Select - Dropdown select with grouped options

```bash
# Build the package
cd packages/ui
pnpm build

# Watch mode for development
pnpm dev

# Run Storybook
pnpm storybook

# Build Storybook
pnpm build-storybook
```

## Available Scripts

From the root directory:

```bash
# Build UI package and run all apps in development mode (in parallel)
pnpm dev

# Run individual apps
pnpm dev:extranet
pnpm dev:unique

# Build UI package only
pnpm build:ui

# Build all (UI + apps)
pnpm build

# Lint all apps
pnpm lint

# Run Storybook
pnpm storybook

# Build Storybook
pnpm build-storybook
```

## Using Shared UI Components

The UI components are available to all apps in the workspace through the `@tb/ui` package:

```tsx
import { Button, Input, Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from "@tb/ui";

// Don't forget to import the styles
import "@tb/ui/styles.css";
```

## Tech Stack

- **Package Manager:** pnpm workspaces
- **Framework:** Next.js 15 with App Router
- **Styling:** Tailwind CSS v4
- **UI Components:** shadcn/ui (based on Radix UI)
- **Component Docs:** Storybook 8
- **Language:** TypeScript
- **Build Tool:** tsup (for UI package)

## Development

### Adding New Components

1. Create your component in `packages/ui/src/components/`
2. Export it from `packages/ui/src/index.ts`
3. Create a Storybook story in `packages/ui/src/stories/`
4. Run `pnpm dev` in the UI package to watch for changes

### Using Components in Apps

The workspace is configured to automatically link the `@tb/ui` package to the apps. Just import and use the components as shown above.

## Project Configuration

- **Workspace:** Defined in `pnpm-workspace.yaml`
- **TypeScript:** Each package has its own `tsconfig.json`
- **ESLint:** Configured for Next.js and Storybook
- **Tailwind:** v4 with CSS import syntax