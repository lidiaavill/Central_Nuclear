# Sistema de Gestión de Energía - Prácticas Ada

## 📋 Descripción General

Simulación de un sistema de gestión inteligente de energía para una ciudad con **3 plantas de producción** que deben ajustar dinámicamente su producción para mantener el equilibrio con el consumo de la ciudad. El sistema implementa sincronización entre tareas usando **tipos protegidos de Ada** y patrones de monitorización en tiempo real.

Este proyecto forma parte de la asignatura **Programación Concurrente en Ada** en la Universidad de Salamanca.

## 🎯 Objetivos

- Implementar un sistema de control de energía con múltiples tareas concurrentes
- Utilizar tipos protegidos Ada para sincronización thread-safe
- Aplicar patrones de comunicación inter-tareas mediante mensajes
- Simular comportamiento de sensores y actuadores reales
- Gestionar restricciones de tiempo duro (deadlines) en tiempo real
- Mantener un sistema estable mediante realimentación automática

## 🏭 Arquitectura del Sistema

### Componentes Principales

```
┌─────────────────────────────────────────────────────────┐
│           CIUDAD - CONSUMO DE ENERGÍA                   │
│  (Objeto Protegido: modificación cada 6 segundos)       │
└────────────────────┬────────────────────────────────────┘
                     │
        ┌────────────┼────────────┐
        │            │            │
        v            v            v
┌──────────────┐ ┌──────────────┐ ┌──────────────┐
│ PLANTA 1     │ │ PLANTA 2     │ │ PLANTA 3     │
│ (Tarea)      │ │ (Tarea)      │ │ (Tarea)      │
│ Prod: 0-30MW │ │ Prod: 0-30MW │ │ Prod: 0-30MW │
└──────────────┘ └──────────────┘ └──────────────┘
        ^            ^            ^
        │            │            │
        └────────────┼────────────┘
                     │
        ┌────────────v────────────┐
        │   TAREA MONITORIZADORA  │
        │  (Lee cada 1 segundo)   │
        │  (Env. comandos)        │
        └────────────────────────┘
```

## ⚙️ Especificaciones Técnicas

### Plantas de Producción

| Aspecto | Valor | Unidad |
|---------|-------|--------|
| **Número de plantas** | 3 | - |
| **Producción máxima por planta** | 30 | MW |
| **Producción máxima total** | 90 | MW |
| **Producción inicial** | 15 | MW/planta |
| **Incremento/Decremento** | 1 | MW |
| **Tiempo de ajuste** | 3 | segundos |
| **Retardo de actuador** | 0.6 | segundos |
| **Retardo de sensor** | 0.15 | segundos (jitter) |

### Consumo de la Ciudad

| Aspecto | Valor | Unidad |
|---------|-------|--------|
| **Consumo inicial** | 35 | MW |
| **Rango de consumo** | 15-90 | MW |
| **Variación cada 6 segundos** | -3 a +3 | MW (aleatorio) |
| **Permanencia en rango** | Garantizada | - |

### Umbral de Estabilidad

- **Margen aceptable**: < 5% diferencia entre consumo y producción
- **Diferencia > 5%**: Dispara alarma `PELIGRO`
- **Criterio de actuación**:
  - Diferencia > 3 MW: **actúan las 3 plantas**
  - Diferencia = 2 MW: **actúan 2 plantas**
  - Diferencia = 1 MW: **actúa 1 planta**

## 📡 Protocolo de Comunicación Inter-Tareas

### Mensajes a las Plantas

Las tareas de las plantas reciben comandos mediante mensajes:

```ada
type Comando is (Consultar, Aumentar, Disminuir, Mantener);
```

**Descripción de comandos**:

1. **Consultar**: Lee la producción actual de la planta
   - Retardo: 0.15 segundos (simula jitter del sensor)
   - Retorna: Valor de producción actual en MW

2. **Aumentar**: Incrementa producción en 1 MW
   - Retardo inicial: 0.6 segundos (apertura de actuador)
   - Modificación real: 3 segundos después del comando
   - Límite superior: 30 MW

3. **Disminuir**: Decrementa producción en 1 MW
   - Retardo inicial: 0.6 segundos (cierre de actuador)
   - Modificación real: 3 segundos después del comando
   - Límite inferior: 0 MW

4. **Mantener**: No cambia la producción

### Timeout de Monitorización

- **Timeout**: 5 segundos sin recibir mensajes
- **Acción**: Imprime alerta `ALERTA MONITORIZACIÓN ENERGÍA`
- **Propósito**: Detectar fallos en el sistema de control

## 📊 Ciclos Temporales

### Tarea Monitorizadora

```
Tiempo:    0s      0.3s      1.3s      2.3s      ...
           |        |         |         |
           |        [Lee consumo/producción]
           |        |         [Lee consumo/producción]
           |        |         |         [Lee consumo/producción]
           |        ↓         ↓         ↓
           |     [Env. comandos]
           └──────────────────────→
           
Ciclo: Cada 1 segundo comenzando en t=0.3s
```

### Tarea de Consumo

```
Tiempo:    0s      6s       12s       18s       ...
           |       |        |         |
           |    [Variar aleatorio -3 a +3 MW]
           |       |        |         |
           |       ↓        ↓         ↓
           └──────────────────────→
           
Ciclo: Cada 6 segundos, variación aleatoria
```

### Tareas de Plantas

```
Cada planta:
- Recibe mensajes de la monitorizadora
- Espera 3 segundos para modificar producción
- Retardo de actuador: 0.6 segundos
- Timeout de vigilancia: 5 segundos
```

## 📝 Salida por Pantalla

### Mensajes de Estado Estable

```
Estable consumo:38 producción:38
Estable consumo:39 producción:39
Estable consumo:36 producción:36
```

### Mensajes de Sobreproducción

```
PELIGRO SOBRECARGA consumo:35 producción:38
```
Se activa cuando: `(producción - consumo) / consumo > 5%`

### Mensajes de Bajada de Producción

```
PELIGRO BAJADA consumo:45 producción:38
```
Se activa cuando: `(consumo - producción) / consumo > 5%`

### Mensajes de Control

```
Mandado aumentar producción a la planta 1
Mandado disminuir producción a la planta 2
Mandado aumentar producción a la planta 3
```

### Alerta de Timeout

```
ALERTA MONITORIZACIÓN ENERGÍA
```
Se imprime cuando una planta no recibe mensajes durante 5 segundos.

## 📦 Estructura del Proyecto

```
.
├── src/
│   ├── compuertaprotegida.ads      # Especificación: tipo protegido para actuadores
│   ├── compuertaprotegida.adb      # Implementación: control de puertas
│   ├── temperaturaprotegida.ads    # Especificación: tipo protegido para energía
│   ├── temperaturaprotegida.adb    # Implementación: lectura/escritura energía
│   ├── main.adb                    # Programa principal con tareas
│   └── [otros ficheros fuente]
├── obj/                             # Directorio de compilados (ejecutables)
├── Makefile                         # Compilación automática
└── README.md                        # Este fichero
```


### Salida Esperada

```
Planta 1 iniciada - Producción inicial: 15 MW
Planta 2 iniciada - Producción inicial: 15 MW
Planta 3 iniciada - Producción inicial: 15 MW
Consumo inicial de la ciudad: 35 MW

Monitorizadora: Leyendo estado...
Estable consumo:35 producción:45
Mandado aumentar producción a la planta 1
Mandado aumentar producción a la planta 2
...
```

**La ejecución es continua** - Presiona `Ctrl+C` para terminar.


## 📖 Referencias Ada

### Librerías Utilizadas

```ada
with Ada.Text_IO;                use Ada.Text_IO;
with Ada.Integer_Text_IO;        use Ada.Integer_Text_IO;
with Ada.Numerics.Discrete_Random;
with Ada.Real_Time;              use Ada.Real_Time;
with Ada.Synchronous_Task_Control;
with Ada.Finalization;
```

### Conceptos Clave

- **Tipos Protegidos**: Thread-safety sin mutex explícitos
- **Tareas Ada**: Concurrencia ligera (similar a goroutines)
- **Rendezvous**: Sincronización de tareas
- **Select Statement**: Espera con timeout
- **Delay Statement**: Control temporal

### Documentación Oficial

- **ARM (Ada Reference Manual)**: Sección 9 (Tasking)
- **GNAT Documentation**: https://www.adaic.org/

## 👥 Créditos

**Asignatura**: Programación Concurrente en Ada  
**Universidad**: Universidad de Salamanca  
**Autores de la implementación**: Carolina De Jesús Arolas y Lidia Villarreal Castán
**Fecha**: 2025

## 📄 Licencia

Proyecto educativo - Universidad de Salamanca

---

**Última actualización**: Febrero 2026

