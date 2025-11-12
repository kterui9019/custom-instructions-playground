---
description: Generate comprehensive requirements for a specification
allowed-tools: Bash, Read, WebSearch, WebFetch, mcp__serena, mcp__figma, mcp__context7
argument-hint: <user-story>
---
# Deep Planning Command

ultrathink

`/deep-planning` transforms Claude into a meticulous architect who investigates codebase, asks clarifying questions, and creates a comprehensive implementation plan before writing a single line of code.

When you use `/deep-planning`, Claude follows a three-step process that mirrors how senior developers approach complex features: thorough investigation, discussion & clarification of requirements, detailed planning, and structured task creation with progress tracking.

## The Three-Step Process

### Step 1: Investigation

Claude becomes a detective, exploring codebase to understand its structure, patterns, and constraints. He examines source files, analyzes import patterns, discovers class hierarchies, and identifies technical debt markers. No commentary, no narration - just focused research.

During this phase, Claude runs commands like:

* Finding all class and function definitions across codebase
* Analyzing import patterns to understand dependencies
* Discovering project structure and file organization
* Identifying TODOs and technical debt

### Step 2: Discussion and Questions

Once Claude understands codebase, he asks targeted questions that will shape the implementation. These aren't generic questions - they're specific to project and the feature you're building.

Questions might cover:

* Clarifying ambiguous requirements
* Choosing between equally valid implementation approaches
* Confirming assumptions about system behavior
* Understanding preferences for technical decisions

### Step 3: Implementation Plan Document

Claude creates a structured markdown document (`implementation_plan.md`) that serves as user's implementation blueprint. To create the document, Claude execute @plan-writer with following contents. This isn't a vague outline - it's a detailed specification with exact file paths, function signatures, and implementation order.
<important>
This implementation plan document is written by Japanese.
</important>

The plan includes eight comprehensive sections:

* **Overview**: The goal and high-level approach
* **Types**: Complete type definitions and data structures
* **Files**: Exact files to create, modify, or delete
* **Functions**: New and modified functions with signatures
* **Classes**: Class modifications and inheritance details
* **Dependencies**: Package requirements and versions
* **Testing**: Validation strategies and test requirements
* **Implementation Order**: Step-by-step execution sequence

## Example Workflow

Here's how I use `/deep-planning` for a real feature:

<Steps>
  <Step title="Initiate Planning">
    I type `/deep-planning implement a caching layer for API responses`
  </Step>

  <Step title="Silent Investigation">
    Claude explores my codebase, examining:

    * Current API structure and endpoints
    * Existing data flow patterns
    * Database queries and performance bottlenecks
    * Configuration and environment setup
  </Step>

  <Step title="Targeted Discussion">
    Claude asks me:

    * "Should we use Redis or in-memory caching?"
    * "What's the acceptable cache staleness for user data?"
    * "Do you need cache invalidation webhooks?"
  </Step>

  <Step title="Plan Creation">
    Claude generates `implementation_plan.md` with:

    * Cache service class specifications
    * Redis connection configuration
    * Modified API endpoints with caching logic
    * Cache key generation strategies
    * TTL configurations for different data types
  </Step>
</Steps>

## Best Practices

### When to Use Deep Planning

Use `/deep-planning` for:

* Features touching multiple parts of codebase
* Architectural changes requiring careful coordination
* Complex integrations with external services
* Refactoring efforts that need systematic execution
* Any feature where you'd normally spend time whiteboarding
