# Contrato Payable Seguro (`PayableContract.sol`)

Contrato inteligente desarrollado en **Solidity (`0.8.24`)** que permite recibir, almacenar y retirar **Ether (ETH)** de forma segura, incorporando control de acceso para el propietario (`onlyOwner`) y protección contra ataques de reentrada mediante **`ReentrancyGuard` de OpenZeppelin**.

## 🚀 Características Principales

* **Recepción de Ether (`payable`):** Cualquier dirección puede depositar fondos en el contrato mediante la función `sendEther()`.
* **Control de Acceso (`onlyOwner`):** Solo la cuenta que desplegó el contrato (`owner`) está autorizada para retirar los fondos acumulados.
* **Protección Anti-Reentrada (`nonReentrant`):** Hereda de `ReentrancyGuard` (OpenZeppelin) para bloquear llamadas recursivas maliciosas durante el envío de Ether con `.call`.
* **Consulta de Saldo (`getBalance`):** Permite verificar en cualquier momento el balance total (en *Wei*) almacenado en el contrato.

## 📂 Estructura del Proyecto

```text
├── PayableContract.sol   # Contrato principal para recepción y retiro seguro de ETH
└── README.md             # Documentación del proyecto
```

## 🛠️ Especificaciones Técnicas

* **Lenguaje:** Solidity `0.8.24`
* **Licencia:** MIT
* **Dependencias:** `@openzeppelin/contracts/utils/ReentrancyGuard.sol`

### Variables de Estado

| Tipo | Identificador | Visibilidad | Descripción |
| :--- | :--- | :--- | :--- |
| `address` | `owner` | `private` | Dirección del propietario del contrato asignada en el despliegue. |

### Modificadores

| Modificador | Descripción |
| :--- | :--- |
| `onlyOwner` | Verifica que `msg.sender == owner`; de lo contrario revierte con `"No eres el dueno"`. |
| `nonReentrant` | Heredado de `ReentrancyGuard` (OpenZeppelin) para prevenir ataques de reentrada en `withdrawEther`. |

### Funciones

| Función | Visibilidad / Mutabilidad | Modificadores | Parámetros / Retorno | Descripción |
| :--- | :--- | :--- | :--- | :--- |
| `constructor` | `public` | — | — | Asigna a `msg.sender` como `owner` del contrato. |
| `sendEther` | `public payable` | — | — | Permite enviar y depositar Ether dentro del contrato. |
| `withdrawEther` | `public` | `onlyOwner`, `nonReentrant` | `(uint256 _amount)` | Transfiere la cantidad indicada (en *Wei*) al `owner` mediante `.call`. |
| `getBalance` | `public view` | — | `returns (uint256)` | Devuelve el balance actual del contrato (`address(this).balance`) en *Wei*. |

## 📋 Uso Rápido

1. **Compilar:** Abre `PayableContract.sol` en Remix IDE (o Hardhat/Foundry) con el compilador **Solidity `0.8.24`** asegurando tener acceso a `@openzeppelin/contracts`.
2. **Desplegar:** Despliega el contrato; la cuenta utilizada quedará registrada como `owner`.
3. **Depositar ETH:** Ingresa un valor en el campo *Value* y llama a `sendEther()`.
4. **Consultar saldo:** Ejecuta `getBalance()` para ver los fondos disponibles en *Wei*.
5. **Retirar ETH:** Desde la cuenta `owner`, llama a `withdrawEther(_amount)` indicando el monto en *Wei*.

## 📄 Licencia

Este proyecto está bajo la Licencia **MIT**.