// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

// Interfaz estándar para el token ERC-20
interface IERC20 {
    function transfer(address recipient, uint256 amount) external returns (bool);
    function transferFrom(address sender, address recipient, uint256 amount) external returns (bool);
    function balanceOf(address account) external view returns (uint256);
}

contract AutomatedMarketMaker {
    // ===================================
    //  VARIABLES DE ESTADO
    // ===================================
    
    // Los dos tokens en el par de liquidez
    IERC20 public immutable i_tokenA;
    IERC20 public immutable i_tokenB;
    
    // El producto constante (k) de la fórmula x * y = k
    uint256 public s_k;

    // Tasa de comisión de intercambio (ej. 0.3%)
    uint256 private constant FEE_RATE = 3; // 0.3% * 100 = 3

    // Factor para manejar el porcentaje (1000 = 100%)
    uint256 private constant FEE_DENOMINATOR = 1000; 

    // ===================================
    //  CONSTRUCTOR
    // ===================================

    constructor(address _tokenA, address _tokenB) {
        require(_tokenA != address(0) && _tokenB != address(0), "Invalid token addresses");
        i_tokenA = IERC20(_tokenA);
        i_tokenB = IERC20(_tokenB);
    }

    // ===================================
    //  LÓGICA DE LIQUIDEZ
    // ===================================

    /// @notice Permite al usuario proveer liquidez al pool.
    function addLiquidity(uint256 amountA, uint256 amountB) public {
        // La lógica de un AMM real calcularía el ratio
        // Aquí asumimos que el usuario proporciona un ratio válido.
        require(amountA > 0 && amountB > 0, "Amounts must be > 0");

        // Transferir los tokens al pool (requiere aprobación previa)
        require(i_tokenA.transferFrom(msg.sender, address(this), amountA), "Transfer A failed");
        require(i_tokenB.transferFrom(msg.sender, address(this), amountB), "Transfer B failed");

        // Actualizar el producto constante (k)
        uint256 reserveA = i_tokenA.balanceOf(address(this));
        uint256 reserveB = i_tokenB.balanceOf(address(this));

        s_k = reserveA * reserveB;
    }

    // Nota: La función removeLiquidity se omite para simplificar el ejemplo.

    // ===================================
    //  LÓGICA DE SWAP (x * y = k)
    // ===================================

    /// @notice Intercambia Token A por Token B.
    function swapAForB(uint256 amountInA) public returns (uint256 amountOutB) {
        require(amountInA > 0, "Amount must be > 0");
        
        // 1. Calcular Reservas (x y y)
        uint256 reserveA = i_tokenA.balanceOf(address(this));
        uint256 reserveB = i_tokenB.balanceOf(address(this));
        
        // 2. Aplicar la comisión al monto de entrada
        uint256 amountAAfterFees = amountInA * (FEE_DENOMINATOR - FEE_RATE) / FEE_DENOMINATOR;
        
        // 3. Calcular la nueva reserva de Token A
        uint256 newReserveA = reserveA + amountAAfterFees;
        
        // 4. Calcular la nueva reserva requerida de Token B (basado en x * y = k)
        // newReserveA * newReserveB = k (o s_k)
        // newReserveB = k / newReserveA
        uint256 newReserveB = s_k / newReserveA;
        
        // 5. Calcular la cantidad de Token B a entregar (monto de salida)
        amountOutB = reserveB - newReserveB;
        
        require(amountOutB > 0, "Insufficient liquidity or slippage too high");
        
        // 6. Transferir el Token A de entrada al pool (requiere aprobación)
        require(i_tokenA.transferFrom(msg.sender, address(this), amountInA), "Transfer In failed");
        
        // 7. Transferir el Token B de salida al usuario
        require(i_tokenB.transfer(msg.sender, amountOutB), "Transfer Out failed");

        // 8. El producto constante (k) se actualiza automáticamente con los nuevos balances
        // La nueva 'k' será: (reserveA + amountInA) * (reserveB - amountOutB)
    }

    // Nota: swapBForA sería una función simétrica.

    // ===================================
    //  UTILIDADES
    // ===================================

    function getReserves() public view returns (uint256 reserveA, uint256 reserveB) {
        return (i_tokenA.balanceOf(address(this)), i_tokenB.balanceOf(address(this)));
    }
}