# AzzyAI-RO - Homunculus & Mercenary AI para Ragnarok Online

[![Version](https://img.shields.io/badge/version-1.55-blue.svg)](https://github.com/SpenceKonde)
[![Lua](https://img.shields.io/badge/lua-5.1-purple.svg)](https://www.lua.org/)
[![Pre-Renewal](https://img.shields.io/badge/Pre--Renewal-Compatible-green.svg)](#)
[![Arcadia RO](https://img.shields.io/badge/Arcadia%20RO-Optimized-blue.svg)](#)

> **🔱 Fork del trabajo original de Dr. Azzy**
> Este repositorio es un fork adaptado y optimizado para servidores **Pre-Renewal** y específicamente para **Arcadia RO**.
> Repositorio original: [@SpenceKonde](https://github.com/SpenceKonde)

**AzzyAI** es una inteligencia artificial avanzada para Homunculus y Mercenarios en Ragnarok Online, diseñada para proporcionar control táctico sofisticado, comportamiento de combate inteligente y personalización completa del comportamiento de tus mascotas.

## Autor Original

**Dr. Azzy** (iRO Chaos/Loki) - [@SpenceKonde](https://github.com/SpenceKonde)

## Este Fork

Mantenido por: [@javierludena](https://github.com/javierludena)
Optimizado para: **Pre-Renewal** servers y **Arcadia RO**

## Características Principales

### 🎯 Sistema de Tácticas Avanzado
- **Tácticas por Monstruo**: Configura comportamientos específicos para cada tipo de enemigo
- **Múltiples Modos de Combate**: Ataque agresivo, reactivo, snipe, tank y más
- **Sistema de Prioridades**: Control fino sobre qué enemigos atacar primero

### 🤖 Comportamiento Inteligente
- **Máquina de Estados**: Sistema robusto que maneja más de 15 estados diferentes
- **Kiting Automático**: Evasión inteligente cuando está rodeado
- **Detección de KS**: Evita robar kills de otros jugadores
- **Gestión de Amigos**: Sistema de listas blancas/negras para jugadores

### ⚔️ Control de Habilidades
- **Uso Automático de Skills**: Configuración detallada para cada habilidad
- **Combos**: Soporte para cadenas de habilidades
- **Anti-Mob**: Detección y uso de AoE cuando hay múltiples enemigos
- **Buffs Automáticos**: Sistema completo de buffs ofensivos y defensivos

### 🛡️ Soporte Completo de Homunculus/Mercenarios
- **Homunculus Originales**: Lif, Amistr, Filir, Vanilmirth
- **Homunculus S**: Eira, Bayeri, Sera, Dieter, Eleanor
- **Mercenarios**: Archer, Lancer, Swordman (todos los tipos)
- **Mercenarios Especiales**: Wild Rose, Doppelganger, Alice, Mimic, etc.

## Instalación

### Para Arcadia RO (Pre-Renewal)

1. **Descargar**: Clona o descarga este repositorio
   ```bash
   git clone https://github.com/javierludena/AzzyAI-RO.git
   ```
2. **Ubicación**: Coloca los archivos en la carpeta `AI/USER_AI/` de tu cliente de Arcadia RO
3. **Estructura necesaria**:
   ```
   RO_Folder/
   └── AI/
       └── USER_AI/
           ├── AI.lua (para Homunculus)
           ├── AI_M.lua (para Mercenarios)
           ├── AI_main.lua
           ├── AzzyUtil.lua
           ├── Const_.lua
           ├── H_Config.lua
           ├── M_Config.lua
           ├── H_Tactics.lua
           ├── M_Tactics.lua
           ├── (otros archivos...)
           └── data/ (crear esta carpeta)
   ```
4. **Carpeta data**: Crea manualmente la carpeta `data/` dentro de `USER_AI/`
5. **Reiniciar**: Reinicia el cliente de Ragnarok Online

## Configuración

### Método Recomendado: GUI

Usa **AzzyAIConfig.exe** para configurar el AI de forma segura:
- Interfaz gráfica intuitiva
- Validación automática de valores
- Prevención de errores de sintaxis
- Documentación integrada

### Método Avanzado: Edición Manual

Edita los archivos de configuración directamente:

- **H_Config.lua** / **M_Config.lua**: Configuración general del comportamiento
- **H_Tactics.lua** / **M_Tactics.lua**: Tácticas específicas por monstruo
- **H_Extra.lua** / **M_Extra.lua**: Extensiones personalizadas
- **A_Friends.lua**: Gestión de amigos/enemigos

#### Configuraciones Clave

```lua
-- Agresividad
AggroHP = 0              -- HP mínimo para atacar (0 = siempre)
UseAttackSkill = 1       -- Usar habilidades de ataque

-- Movimiento
FollowStayBack = 2       -- Distancia del dueño
MobileAggroDist = 7      -- Rango de detección en movimiento
KiteMonsters = 1         -- Activar kiting

-- Habilidades
UseDefensiveBuff = 1     -- Buffs defensivos automáticos
UseOffensiveBuff = 1     -- Buffs ofensivos automáticos
AutoMobMode = 2          -- Modo anti-mob (0=nunca, 1=siempre, 2=inteligente)
```

## Sistema de Tácticas

Las tácticas se definen en `MyTact` como arrays de 13 elementos:

```lua
MyTact[MONSTER_ID] = {
    TACT_ATTACK_H,      -- [1] Táctica básica
    SKILL_ALWAYS,       -- [2] Uso de habilidades
    KITE_REACT,         -- [3] Kiting
    CAST_REACT,         -- [4] Reacción a casts
    PUSH_NEVER,         -- [5] Pushback
    DEBUFF_NEVER,       -- [6] Debuffs
    CLASS_BOTH,         -- [7] Clase de habilidad
    RESCUE_NEVER,       -- [8] Rescate
    -1,                 -- [9] Reserva de SP
    SNIPE_OK,           -- [10] Snipe
    KS_NEVER,           -- [11] Kill steal
    1,                  -- [12] Peso/prioridad
    CHASE_NORMAL        -- [13] Modo de persecución
}
```

### Modos de Táctica Básica

- `TACT_IGNORE` - Ignorar completamente
- `TACT_ATTACK_L/M/H` - Atacar (baja/media/alta agresividad)
- `TACT_REACT_L/M/H` - Solo defenderse cuando es atacado
- `TACT_SNIPE_L/M/H` - Usar habilidad una vez
- `TACT_TANK` - Modo tanque
- `TACT_ATTACK_LAST` - Atacar al último

## Gestión de Amigos

### Agregar Amigos
1. Pon el Homunculus/Mercenario en modo Standby (Ctrl+T / Alt+T)
2. Siéntate 1 celda al OESTE (izquierda) del jugador que quieres agregar
3. El sistema lo detectará automáticamente

### Remover Amigos
1. Pon en modo Standby
2. Siéntate 1 celda al ESTE (derecha) del jugador que quieres remover

### Configuración Manual

Edita `A_Friends.lua`:

```lua
MyFriends={
    [2322797] = FRIEND,   -- Amigo normal
    [1234567] = ALLY,     -- Aliado (recibe buffs)
    [9876543] = KOS,      -- Kill on sight
    [5555555] = ENEMY,    -- Enemigo (evitar)
}
```

## Comandos del Juego

- **Alt+T** (Homun) / **Ctrl+T** (Merc): Modo Standby
- **Alt+Right Click**: Atacar objetivo específico
- **Alt+Double Click**: Mover a ubicación
- Los comandos del juego tienen prioridad sobre el AI

## Archivos del Proyecto

### Archivos Core
- `AI_main.lua` - Motor principal del AI (~4000 líneas)
- `Const_.lua` - Constantes globales y definiciones
- `AzzyUtil.lua` - Funciones de utilidad (~2000+ líneas)

### Configuración
- `H_Config.lua` - Configuración de Homunculus
- `M_Config.lua` - Configuración de Mercenarios
- `H_Tactics.lua` - Tácticas de Homunculus
- `M_Tactics.lua` - Tácticas de Mercenarios

### Listas de Habilidades
- `H_SkillList.lua` - Habilidades de Homunculus
- `M_SkillList.lua` - Habilidades de Mercenarios

### Extensiones
- `H_Extra.lua` - Extensiones personalizadas (Homunculus)
- `M_Extra.lua` - Extensiones personalizadas (Mercenarios)
- `H_Avoid.lua` - Comportamiento de evasión
- `A_Friends.lua` - Sistema de amigos

### Puntos de Entrada
- `AI.lua` - Punto de entrada para Homunculus
- `AI_M.lua` - Punto de entrada para Mercenarios

## Solución de Problemas

### El AI no se carga
- Verifica que la carpeta `data/` existe en `AI/USER_AI/`
- Comprueba los permisos de escritura en la carpeta RO
- Revisa que todos los archivos tienen la versión 1.55

### El Homunculus no ataca
- Verifica `AggroHP` y `AggroSP` en la configuración
- Revisa las tácticas del monstruo específico
- Comprueba que `UseAttackSkill` está activado

### Errores de versión
Todos los archivos core deben ser versión 1.55:
- AI_main.lua
- AzzyUtil.lua
- Const_.lua

### No se guardan los amigos
- La carpeta `data/` debe tener permisos de escritura
- Verifica que el archivo `A_Friends.lua` no está en solo lectura

## Personalización Avanzada

### Crear Extensiones Personalizadas

Usa `H_Extra.lua` o `M_Extra.lua` para añadir funcionalidad sin modificar archivos core:

```lua
-- Ejemplo: Log personalizado
function MyCustomFunction()
    TraceAI("Mi función personalizada ejecutada")
    -- Tu código aquí
end

-- Llamar desde otros hooks si es necesario
```

### API Disponible

El AI tiene acceso a las siguientes funciones del cliente RO:

- `GetV(V_*, id)` - Obtener valores de actores
- `Move(id, x, y)` - Mover
- `Attack(id, targetid)` - Atacar
- `SkillObject(id, level, skill, target)` - Usar habilidad en objetivo
- `SkillGround(id, level, skill, x, y)` - Usar habilidad en suelo
- `GetActors()` - Obtener lista de actores en pantalla
- `GetTick()` - Obtener tiempo del sistema
- `IsMonster(id)` - Verificar si es monstruo

## Versión y Changelog

**Versión Actual**: 1.55 / 1.551 / 1.5511

### Cambios Recientes (1.5511)
- Fix de regresión en 1.551 que causaba error en línea 1376

### Cambios en 1.551
- Corrección de selección de standpoint en homuns con bajo ASPD
- Mejoras en logging de AAI_Closest y AdjustStandPoint()
- Corrección de errores en pathfinding
- Mejora en wrapper de movimiento para persecuciones a larga distancia
- Retorno al owner cuando todos los objetivos son inalcanzables
- Corrección de manejo de obstáculos en bordes de pantalla

Ver `Changelog.txt` para historial completo.

## Licencia y Términos de Uso

### Sobre Este Fork

Este es un **fork no oficial** del trabajo original de Dr. Azzy (SpenceKonde). El repositorio original no incluye una licencia formal.

**Trabajo Original**: Copyright © Dr. Azzy
**Este Fork**: Adaptaciones para Pre-Renewal y Arcadia RO por [@javierludena](https://github.com/javierludena)

### Términos del Autor Original

Según los comentarios en el código fuente:
- ✅ Distribución permitida en forma **NO MODIFICADA**
- ✅ Extensiones permitidas mediante archivos `H_Extra.lua` y `M_Extra.lua`
- ℹ️ Contactar al autor original para modificaciones del core
- 🎯 Diseñado originalmente para servidores oficiales

### Este Fork - Adaptaciones Pre-Renewal

Este repositorio incluye adaptaciones y optimizaciones para:
- ⚔️ Servidores **Pre-Renewal**
- 🏰 **Arcadia RO** específicamente
- 🔧 Configuraciones optimizadas para mecánicas pre-renewal

**Nota**: Todo el crédito del diseño y desarrollo original pertenece a Dr. Azzy. Este fork solo adapta el AI existente para mejor compatibilidad con servidores Pre-Renewal.

## Recursos

### Este Fork (Pre-Renewal / Arcadia RO)
- **Este Repositorio**: [javierludena/AzzyAI-RO](https://github.com/javierludena/AzzyAI-RO)
- **Issues y Soporte**: [GitHub Issues](https://github.com/javierludena/AzzyAI-RO/issues)

### Original
- **Repositorio Original**: [SpenceKonde en GitHub](https://github.com/SpenceKonde)
- **Documentación**: Ver `Documentation.pdf` incluido
- **Configurador GUI**: `AzzyAIConfig.exe`
- **Guía Técnica**: Ver `CLAUDE.md` para detalles de arquitectura

## Soporte

### Para este Fork (Pre-Renewal / Arcadia RO)
1. Abre un [Issue en GitHub](https://github.com/javierludena/AzzyAI-RO/issues)
2. Especifica que estás usando Arcadia RO o servidor Pre-Renewal
3. Incluye detalles del problema y configuración

### Para el AI Original
1. Revisa primero el `Documentation.pdf`
2. Verifica el `Changelog.txt` para ver si ya fue resuelto
3. Contacta al autor original [@SpenceKonde](https://github.com/SpenceKonde)

## Agradecimientos

- **Dr. Azzy (SpenceKonde)** - Autor original, diseñador principal del AI
- **Comunidad de iRO** - Testing y feedback del proyecto original
- **Comunidad de Arcadia RO** - Testing de este fork en Pre-Renewal
- **Gravity Corp** - Ragnarok Online

---

## 📝 Notas Importantes

### Sobre Este Fork
- Este es un **fork no oficial** adaptado para servidores **Pre-Renewal**
- Optimizado y testeado en **Arcadia RO**
- Todo el crédito del diseño original pertenece a **Dr. Azzy**
- El repositorio original no incluye licencia formal

### Compatibilidad
- ✅ Compatible con servidores Pre-Renewal
- ✅ Testeado en Arcadia RO
- ⚠️ Puede requerir ajustes para otros servidores privados
- ℹ️ Requiere cliente de RO con soporte para AI de Lua

### Contribuciones
Las Pull Requests son bienvenidas para:
- Mejoras de compatibilidad Pre-Renewal
- Optimizaciones para Arcadia RO
- Correcciones de bugs
- Nuevas configuraciones tácticas

---

**Versión del README**: 2.0 (Fork)
**Última actualización**: Diciembre 2024
**Mantenedor del Fork**: [@javierludena](https://github.com/javierludena)
