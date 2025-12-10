# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is **Dr. Azzy's Homunculus/Mercenary AI** for Ragnarok Online (version 1.55), a Lua-based AI system that controls homunculus and mercenary behavior in the game. The AI runs within the Ragnarok Online client and provides sophisticated combat, movement, and tactical decision-making for player pets.

## Architecture

### Entry Points

- **AI.lua**: Main entry point for Homunculus AI. Loads all dependencies and initializes the system with version checking.
- **AI_M.lua**: Main entry point for Mercenary AI (not present in current directory listing).

### Core System Files

- **AI_main.lua**: Core AI loop and decision-making engine (~4000 lines). Contains the primary `AI()` function that processes game state and issues commands.
- **Const_.lua**: Global constants including:
  - V_* variables for GetV() API calls
  - Homunculus/Mercenary type IDs (LIF, AMISTR, FILIR, VANILMIRTH, EIRA, BAYERI, SERA, DIETER, ELEANOR)
  - Motion constants (MOTION_STAND, MOTION_ATTACK, etc.)
  - State machine states (IDLE_ST, FOLLOW_ST, CHASE_ST, ATTACK_ST, etc.)
  - Tactical constants (TACT_ATTACK_H, TACT_REACT_L, SKILL_ALWAYS, KITE_REACT, etc.)
  - Global state variables
- **AzzyUtil.lua**: Utility functions library (~2000+ lines) including distance calculations, skill selection, mob counting, targeting logic, and tactics management.
- **Defaults.lua**: Default configuration values (loaded before user configs).

### Configuration Files

Configuration files contain numeric flags and thresholds that control AI behavior:

- **H_Config.lua**: Homunculus-specific configuration (aggression, skill usage, movement bounds, kiting, buffs, etc.)
- **M_Config.lua**: Mercenary-specific configuration
- **H_Tactics.lua**: Monster-specific tactical overrides stored in `MyTact` table, indexed by monster ID
- **M_Tactics.lua**: Mercenary version of tactics
- **H_PVP_Tact.lua**: PVP-specific tactics for homunculus
- **M_PVP_Tact.lua**: PVP-specific tactics for mercenary

### Extension Files

- **H_Extra.lua**: User-defined extensions for homunculus AI
- **M_Extra.lua**: User-defined extensions for mercenary AI
- **A_Friends.lua**: Friend/ally/enemy list management

### Supporting Files

- **H_SkillList.lua**: Homunculus skill definitions and mappings
- **M_SkillList.lua**: Mercenary skill definitions and mappings
- **H_Avoid.lua**: Avoidance behavior for specific situations
- **Stubs.lua**: Placeholder functions for compatibility
- **twRO.lua**: Taiwan RO server-specific modifications

### Data Directory

- **data/**: Runtime data storage
  - `H_<owner_id>.txt`: Per-account status files
  - `H_<owner_id>Timeouts.lua`: Per-account timeout persistence
  - `test.txt`: Write permissions test file

### External Tools

- **AzzyAIConfig.exe**: GUI configuration editor for modifying config files

## File Dependencies

The load order (from AI.lua) is critical:

1. Const_.lua (constants and globals)
2. H_SkillList.lua or M_SkillList.lua (skill definitions)
3. Defaults.lua (default config values)
4. AzzyUtil.lua (utility functions)
5. Stubs.lua (compatibility layer)
6. A_Friends.lua (friend management)
7. H_Config.lua or M_Config.lua (user configuration)
8. H_Tactics.lua or M_Tactics.lua (monster tactics)
9. AI_main.lua (core engine)
10. H_PVP_Tact.lua or M_PVP_Tact.lua (PVP tactics)
11. H_Avoid.lua (avoidance)
12. H_Extra.lua or M_Extra.lua (user extensions)

## Key Concepts

### State Machine

The AI uses a state machine with states defined in Const_.lua:
- IDLE_ST, FOLLOW_ST, CHASE_ST, ATTACK_ST (basic states)
- MOVE_CMD_ST, ATTACK_OBJECT_CMD_ST, SKILL_OBJECT_CMD_ST (command states)
- IDLEWALK_ST, REST_ST, TANKCHASE_ST, PROVOKE_ST (advanced states)

### Tactics System

Monster behavior is controlled via tactics entries in `MyTact` table:
- Each entry is a 13-element array: `{basic_tactic, skill_mode, kite_mode, cast_react, pushback, debuff, skill_class, rescue, sp_reserve, snipe, ks_mode, weight, chase_mode}`
- Tactics control aggression level, skill usage, kiting behavior, and special reactions

### Combat Modes

- **Attack modes**: TACT_ATTACK_L/M/H (low/medium/high aggression)
- **React modes**: TACT_REACT_L/M/H (defend when attacked)
- **Snipe modes**: TACT_SNIPE_L/M/H (skill-once tactics)
- **Special modes**: TACT_TANK, TACT_IGNORE

### Skill Classification

- CLASS_OLD: Original homunculus skills
- CLASS_S: Homunculus S skills
- CLASS_MOB: Area-of-effect skills
- CLASS_COMBO_*: Combo attack skills
- CLASS_GRAPPLE: Grappler skills (Eleanor)

## Version Management

All core files must maintain version synchronization:
- AI.lua checks that AzzyUtil.lua, Const_.lua, and AI_main.lua versions match "1.55"
- Version mismatches generate errors logged to AAIStartH.txt (though file writes are currently commented out)

## Configuration Guidelines

When modifying configuration:

1. Use **AzzyAIConfig.exe** GUI tool when possible for safety
2. Configuration flags are mostly binary (0/1) or numeric thresholds
3. Negative values in some configs (e.g., `ChaseSPPauseSP = -60`) represent percentages
4. `LastSavedDate` fields track when configs were last modified
5. The `OldHomunType` variable stores the previous homunculus type for evolution detection

## Testing and Validation

- The AI performs startup validation in `doInit()` function (AI_main.lua)
- Skill availability is checked at startup and invalid options are disabled
- Data folder write permissions are tested on initialization
- Timeouts are loaded from data/ directory for persistence across sessions

## Common Development Tasks

There are no build, test, or compilation commands - this is a Lua script that runs directly in the Ragnarok Online client.

### Making Configuration Changes

Edit configuration files directly or use AzzyAIConfig.exe. Key files:
- H_Config.lua or M_Config.lua for behavior settings
- H_Tactics.lua or M_Tactics.lua for monster-specific tactics

### Adding Custom Behavior

Extend functionality through H_Extra.lua or M_Extra.lua without modifying core files.

### Debugging

- Use `TraceAI()` function calls to log debug information
- Check data/ directory for timeout and status files
- Original design included AAIStartH.txt logging (currently disabled in code)

## Important Notes

- This AI is designed for official Ragnarok Online servers only
- Permission granted to distribute in unmodified form
- Extensions should be made through *_Extra.lua files
- The codebase uses Lua 5.1 features and RO client-specific API calls
- GetV(), Move(), Attack(), SkillObject(), SkillGround() are RO client API functions
