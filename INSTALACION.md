# Instalación de Dr. Azzy's Homunculus/Mercenary AI para Arcadia RO

## Requisitos

- Arcadia Online instalado
- Homunculus o Mercenario activo en el juego

## Instrucciones de Instalación

### 1. Descomprimir archivos

Extraer todo el contenido de este archivo comprimido en la siguiente ruta:

```
arcadia-online\gamedata\AI\USER_AI
```

**Nota:** Si la carpeta `USER_AI` no existe, créala manualmente.

### 2. Estructura final esperada

Después de descomprimir, deberías tener esta estructura:

```
arcadia-online\gamedata\AI\USER_AI\
├── AI.lua
├── AI_M.lua
├── AI_main.lua
├── AzzyAIConfig.exe
├── AzzyUtil.lua
├── A_Friends.lua
├── Const_.lua
├── Defaults.lua
├── H_Config.lua
├── H_Extra.lua
├── H_Tactics.lua
├── H_PVP_Tact.lua
├── H_SkillList.lua
├── H_Avoid.lua
├── M_Config.lua
├── M_Extra.lua
├── M_Tactics.lua
├── M_PVP_Tact.lua
├── M_SkillList.lua
├── Mob_ID.lua
├── Stubs.lua
├── twRO.lua
├── data\
│   └── dummy.txt
└── [otros archivos]
```

### 3. Activar la IA personalizada en el juego

1. Abre Arcadia Online
2. Dentro del juego, presiona **ALT+Y** para abrir la configuración
3. Ve a la pestaña **"Game Controls"** (Controles del Juego)
4. Busca las opciones de IA avanzada:
   - ☑ Marca **"Use Advanced AI"** (Usar IA Avanzada)
   - ☑ Marca **"Replace builtin Advance AI with user AI"** (Reemplazar IA avanzada incorporada con IA de usuario)
5. Haz clic en **"OK"** o **"Apply"** para guardar los cambios

### 4. Configuración (Opcional)

Para personalizar el comportamiento de tu Homunculus o Mercenario:

- **Opción 1 (Recomendada):** Ejecuta `AzzyAIConfig.exe` desde la carpeta USER_AI para usar la interfaz gráfica de configuración
- **Opción 2:** Edita manualmente los archivos:
  - `H_Config.lua` - Configuración del Homunculus
  - `M_Config.lua` - Configuración del Mercenario
  - `H_Tactics.lua` - Tácticas específicas por monstruo (Homunculus)
  - `M_Tactics.lua` - Tácticas específicas por monstruo (Mercenario)

### 5. Verificación

1. Invoca tu Homunculus o Mercenario en el juego
2. Observa su comportamiento - debería responder según la configuración de la IA
3. Si encuentras problemas, revisa que todos los archivos estén en la ubicación correcta

## Problemas Comunes

### La IA no funciona

- Verifica que marcaste ambas opciones en Game Controls (ALT+Y)
- Asegúrate de que los archivos están en `gamedata\AI\USER_AI\` y no en subcarpetas
- Reinicia el cliente de Ragnarok Online

### El Homunculus/Mercenario no responde

- Comprueba que la IA está habilitada (icono en la barra de estado del Homunculus)
- Verifica la configuración en los archivos H_Config.lua o M_Config.lua

### Errores al cargar la IA

- Asegúrate de que todos los archivos .lua están presentes
- No modifiques los archivos principales (AI.lua, AI_main.lua, Const_.lua, AzzyUtil.lua)
- Usa H_Extra.lua o M_Extra.lua para personalizaciones avanzadas

## Soporte y Documentación

- Consulta `README.md` para información completa sobre el proyecto
- Lee `Documentation.pdf` para guía detallada de configuración
- Revisa `CLAUDE.md` para detalles técnicos de la arquitectura
- Consulta `Changelog.txt` para historial de cambios

## Versión

**Versión:** 1.55 (Pre-Renewal - Adaptado para Arcadia RO)

Basado en Dr. Azzy's Homunculus AI v1.55

---

**¡Disfruta de tu IA mejorada para Homunculus y Mercenarios!**
