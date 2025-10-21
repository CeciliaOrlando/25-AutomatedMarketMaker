💹 AutomatedMarketMaker.sol: ¡Ya Hice Mi Propio DEX!

¡Hola a todos! Después de pelear con las matemáticas, el código y la transferencia de tokens, ¡he aquí mi propio Automated Market Maker (AMM)! 🤯

 Esto no es solo un contrato; es la prueba de que entendí cómo funcionan realmente los intercambios descentralizados como Uniswap. Dejé atrás los libros de órdenes y abracé la magia de las Liquidity Pools
 
 .🧠 Lecciones Aprendidas: 
 El Secreto del $x \cdot y = k$Este proyecto me llevó al corazón de DeFi. Tuve que dominar tres conceptos que, honestamente, me hicieron sentir como un ingeniero financiero:
 
 1. Liquidity Pools (El Banco de Tokens) 🏦Adiós, Vendedores: En un AMM, no le compras a otra persona, ¡le compras a un Pool de Liquidez!Proveer Liquidez (addLiquidity): Aprendí que para que un pool funcione, necesito que los Proveedores de Liquidez (LP) depositen dos tokens (Token A y Token B) por un valor equitativo. Es el combustible del sistema.El Riesgo Oculto: Entendí el concepto de Pérdida Impermanente. Si el precio de mis tokens cambia mucho mientras están en el pool, podría haber ganado más simplemente manteniéndolos en mi billetera. ¡Es el trade-off de ser un LP!
 
 2. La Constante de Oro: $x \cdot y = k$Esta es la fórmula sagrada que gobierna mi AMM. Es la ley de la oferta y la demanda escrita en código:$$\text{Reserva}_A \cdot \text{Reserva}_B = \text{Constante}$$¿Cómo Funciona? Cuando alguien quiere comprar Token B con Token A, el stock de Token A ($x$) sube y el stock de Token B ($y$) baja.El Ajuste de Precio: Para que el producto ($k$) se mantenga constante, la única manera es que el precio del Token B suba. ¡Cuanto más saques de un token, más caro se pone! Esto garantiza que siempre habrá liquidez, pero el precio se ajusta de inmediato.
 
 3. La Matemática del Swap (swapAForB)Implementar el swap fue la parte más satisfactoria.La Comisión: Primero, tuve que quitar una pequeña comisión del 0.3% (FEE_RATE) del monto de entrada. Esto es lo que ganan los Proveedores de Liquidez.Cálculo Inverso: Usé la fórmula despejada para calcular la cantidad de salida (amountOutB):$$\text{Cantidad\_Salida} = \text{Reserva Antigua}_B - \left( \frac{k}{\text{Reserva Antigua}_A + \text{Monto Entrada}} \right)$$Ejecución: Finalmente, el contrato realiza el transferFrom del token de entrada (Comprador $\rightarrow$ Pool) y el transfer del token de salida (Pool $\rightarrow$ Comprador).
 
 ¡Y listo! El pool se rebalancea, $k$ se mantiene, y la transacción es instantánea y automática. ¡Ya no tengo que esperar a que otro humano quiera vender!🚀 
 
 ¡Mi DEX Está Abierto!Si quieres probar la ley del producto constante, aquí tienes mi pool. Simplemente dame la dirección de Token A y Token B, y ¡a farmear liquidez!