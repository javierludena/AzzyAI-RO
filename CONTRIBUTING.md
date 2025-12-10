# Guía de Contribución - AzzyAI-RO

¡Gracias por tu interés en contribuir a AzzyAI-RO! Este documento te guiará en el proceso.

## 🎯 Sobre Este Fork

Este es un fork del trabajo original de **Dr. Azzy (SpenceKonde)**, adaptado específicamente para:
- Servidores **Pre-Renewal**
- **Arcadia RO** en particular

## 📋 Tipos de Contribuciones Bienvenidas

### ✅ Contribuciones Aceptadas

1. **Optimizaciones Pre-Renewal**
   - Ajustes de configuración para mecánicas Pre-Renewal
   - Correcciones de compatibilidad con Pre-Renewal
   - Optimizaciones de rendimiento

2. **Configuraciones para Arcadia RO**
   - Tácticas específicas para monstruos de Arcadia
   - Configuraciones optimizadas para zonas populares
   - Ajustes para eventos de Arcadia RO

3. **Corrección de Bugs**
   - Fixes de bugs específicos de Pre-Renewal
   - Correcciones de errores en configuraciones
   - Mejoras de estabilidad

4. **Documentación**
   - Mejoras al README en español
   - Guías de configuración
   - Ejemplos de uso
   - Traducciones

5. **Extensiones (H_Extra.lua / M_Extra.lua)**
   - Nuevas funcionalidades vía archivos Extra
   - Scripts personalizados que no modifican el core

### ⚠️ Contribuciones que Requieren Discusión

1. **Modificaciones al Core**
   - Cambios a `AI_main.lua`
   - Modificaciones a `AzzyUtil.lua`
   - Cambios a `Const_.lua`

   ⚠️ **Importante**: El autor original solicita contactarlo para modificaciones del core. Abre un Issue primero para discutirlo.

### ❌ Contribuciones NO Aceptadas

1. Optimizaciones específicas para Renewal (este es un fork Pre-Renewal)
2. Código malicioso o exploits
3. Cambios que violen los términos del autor original
4. Modificaciones que rompan compatibilidad con Arcadia RO

## 🔧 Proceso de Contribución

### 1. Fork y Clone

```bash
# Fork el repositorio en GitHub, luego:
git clone https://github.com/TU_USUARIO/AzzyAI-RO.git
cd AzzyAI-RO
```

### 2. Crea una Rama

```bash
git checkout -b feature/descripcion-corta
```

Nombres sugeridos:
- `feature/nueva-funcionalidad`
- `fix/correccion-bug`
- `docs/mejora-documentacion`
- `config/optimizacion-arcadia`

### 3. Realiza tus Cambios

#### Para Configuraciones
- Testea en Arcadia RO si es posible
- Documenta los cambios en comentarios
- Actualiza `FORK_CHANGELOG.md`

#### Para Código
- Mantén el estilo de código existente
- Añade comentarios explicativos en español
- No cambies la estructura de archivos sin discutirlo

#### Para Documentación
- Usa español claro y conciso
- Incluye ejemplos cuando sea posible
- Verifica la ortografía

### 4. Testea tus Cambios

**Checklist de Testing**:
- [ ] El AI carga sin errores
- [ ] Las configuraciones funcionan en Pre-Renewal
- [ ] No se rompe funcionalidad existente
- [ ] (Opcional) Testeado en Arcadia RO

### 5. Commit

```bash
git add .
git commit -m "feat: descripción clara del cambio"
```

**Formato de commits**:
- `feat:` - Nueva funcionalidad
- `fix:` - Corrección de bug
- `docs:` - Documentación
- `config:` - Cambios de configuración
- `refactor:` - Refactorización sin cambio de funcionalidad
- `test:` - Añadir tests

### 6. Push y Pull Request

```bash
git push origin feature/descripcion-corta
```

Luego en GitHub:
1. Ve a tu fork
2. Click en "Pull Request"
3. Llena la plantilla (ver abajo)

## 📝 Plantilla de Pull Request

```markdown
## Descripción
[Describe qué hace este PR]

## Tipo de Cambio
- [ ] Bug fix (Pre-Renewal)
- [ ] Nueva funcionalidad
- [ ] Optimización para Arcadia RO
- [ ] Documentación
- [ ] Configuración

## ¿Cómo se ha Testeado?
- [ ] Testeado en Arcadia RO
- [ ] Testeado en otro servidor Pre-Renewal
- [ ] Solo cambios de documentación (no requiere testing)

## Servidor de Prueba
- Servidor: [ej. Arcadia RO]
- Clase probada: [ej. Alchemist con Vanilmirth]
- Nivel: [ej. 99/50]

## Checklist
- [ ] El código sigue el estilo del proyecto
- [ ] He actualizado la documentación relevante
- [ ] He actualizado FORK_CHANGELOG.md
- [ ] No rompe funcionalidad existente
- [ ] Es compatible con Pre-Renewal
```

## 🐛 Reportar Bugs

### Información Necesaria

Al reportar un bug, incluye:

1. **Versión del Fork**: `vX.X.X`
2. **Servidor**: Arcadia RO u otro Pre-Renewal
3. **Tipo de Homun/Merc**: ej. Vanilmirth, Eira, Archer, etc.
4. **Configuración relevante**: Fragmento de H_Config.lua o M_Config.lua
5. **Pasos para reproducir**:
   ```
   1. Configurar X en Y
   2. Atacar monstruo Z
   3. Ver error
   ```
6. **Comportamiento esperado**: Qué debería pasar
7. **Comportamiento actual**: Qué está pasando
8. **Logs si están disponibles**: AAIStartH.txt, etc.

### Template de Issue

```markdown
**Versión**: vX.X.X
**Servidor**: Arcadia RO
**Homun/Merc**: Vanilmirth

**Descripción del Bug**
[Descripción clara]

**Pasos para Reproducir**
1.
2.
3.

**Comportamiento Esperado**
[Qué debería pasar]

**Comportamiento Actual**
[Qué está pasando]

**Configuración Relevante**
```lua
-- Pega tu configuración aquí
```

**Logs/Screenshots**
[Si los tienes]
```

## 💡 Solicitar Funcionalidades

Para solicitar nuevas funcionalidades:

1. **Verifica** que sea relevante para Pre-Renewal/Arcadia RO
2. **Busca** si ya existe un Issue similar
3. **Describe** claramente qué quieres y por qué
4. **Explica** cómo beneficiaría a usuarios de Arcadia RO/Pre-Renewal

## 📚 Recursos Útiles

### Documentación del Proyecto
- `README.md` - Documentación principal
- `CLAUDE.md` - Arquitectura del código
- `Documentation.pdf` - Documentación original
- `Changelog.txt` - Cambios del proyecto original
- `FORK_CHANGELOG.md` - Cambios de este fork

### Archivos Clave
- `AI_main.lua` - Motor principal del AI
- `Const_.lua` - Constantes globales
- `H_Config.lua` / `M_Config.lua` - Configuración
- `H_Tactics.lua` / `M_Tactics.lua` - Tácticas por monstruo
- `H_Extra.lua` / `M_Extra.lua` - Extensiones personalizadas

### Pre-Renewal vs Renewal
Si no estás familiarizado con las diferencias:
- Pre-Renewal: Sistema de combate clásico de RO
- Mecánicas de ASPD diferentes
- Fórmulas de daño diferentes
- Skills pueden comportarse diferente

## ❓ Preguntas

Si tienes preguntas:
1. Revisa primero `README.md` y `Documentation.pdf`
2. Busca en Issues cerrados
3. Abre un nuevo Issue con la etiqueta `question`

## 🙏 Código de Conducta

- Se respetuoso con otros contributores
- Da crédito cuando uses código de otros
- Respeta los términos del autor original
- Enfócate en mejorar el proyecto para la comunidad Pre-Renewal

## 📜 Licencia y Créditos

**Recuerda**:
- Este es un fork del trabajo de **Dr. Azzy (SpenceKonde)**
- El repositorio original no tiene licencia formal
- Todo el crédito del diseño original pertenece al autor original
- Respeta los términos de "distribución no modificada" del core

---

**¡Gracias por contribuir a AzzyAI-RO!** 🎉

Mantenido por [@javierludena](https://github.com/javierludena)
Basado en el trabajo de Dr. Azzy (SpenceKonde)
