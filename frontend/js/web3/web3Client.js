window.HotelSys = window.HotelSys || {};
HotelSys.web3 = HotelSys.web3 || {};

// =========================================================
// ⬇️ PEGA AQUÍ LA DIRECCIÓN DE TU CONTRATO DESPLEGADO ⬇️
// =========================================================
const HOTEL_ADDRESS = "0x5FbDB2315678afecb367f032d93F642f64180aa3"; // <--- CAMBIA ESTO POR TU DIRECCIÓN REAL
const USDC_ADDRESS = "0x..."; // Solo si vas a probar pagos en USDC, si no, déjalo así.

HotelSys.web3.ensureHardhatNetwork = async function ensureHardhatNetwork(){
  if (!window.ethereum) throw new Error('MetaMask no está disponible');
  try {
    // Intentar cambiar a Hardhat Network (Chain ID 31337 = 0x7a69)
    await window.ethereum.request({ method: 'wallet_switchEthereumChain', params: [{ chainId: '0x7a69' }] });
  } catch (e) {
    // Si la red no existe, agregarla
    if (e.code === 4902) {
      await window.ethereum.request({
        method: 'wallet_addEthereumChain',
        params: [{
          chainId: '0x7a69',
          chainName: 'Hardhat Local',
          rpcUrls: ['http://127.0.0.1:8545'],
          nativeCurrency: { name: 'ETH', symbol: 'ETH', decimals: 18 },
        }],
      });
    } else {
      throw e;
    }
  }
};

HotelSys.web3.isUserRejected = function isUserRejected(e){
  const code = e?.info?.error?.code ?? e?.code;
  const msg = String(e?.info?.error?.message || e?.shortMessage || e?.message || '').toLowerCase();
  return code === 4001 || msg.includes('user denied') || msg.includes('rejected') || msg.includes('denied');
};

HotelSys.web3.payWithETH = async function payWithETH({ reservaId, amountEth, web3cfg }){
  try {
    console.log("Iniciando pago...");
    await HotelSys.web3.ensureHardhatNetwork();
    await window.ethereum.request({ method: 'eth_requestAccounts' });

    const provider = new window.ethers.BrowserProvider(window.ethereum);
    const signer = await provider.getSigner();

    // ---------------------------------------------------------
    // CORRECCIÓN: Usamos la constante HOTEL_ADDRESS si web3cfg falla
    // ---------------------------------------------------------
    const addressToUse = web3cfg?.hotelAddress || HOTEL_ADDRESS; 
    
    console.log("Usando contrato en:", addressToUse);

    if (!addressToUse) {
        throw new Error("No se encontró la dirección del contrato Hotel. Configúrala en web3client.js");
    }

    const hotel = new window.ethers.Contract(addressToUse, web3cfg.hotelABI, signer);

    const value = window.ethers.parseEther(String(amountEth || 0));
    if (value === 0n) {
      throw new Error('Monto inválido (0). Verifica noches/precio y la tasa antes de pagar.');
    }

    console.log(`Pagando reserva ID: ${reservaId} con ${amountEth} ETH`);
    
    // Llamada al contrato
    const tx = await hotel.pagarReserva(String(reservaId), { value });
    console.log("Transacción enviada:", tx.hash);
    
    const receipt = await tx.wait();
    console.log("Transacción confirmada");
    
    return receipt.hash;

  } catch (e) {
    console.error("Error en payWithETH:", e);
    
    const code = e?.info?.error?.code ?? e?.code;
    const msg = String(e?.info?.error?.message || e?.shortMessage || e?.message || '').toLowerCase();

    const isRpcDown = msg.includes('failed to fetch')
      || msg.includes('rpc endpoint returned too many errors')
      || msg.includes('too many errors')
      || msg.includes('could not connect')
      || msg.includes('network error')
      || code === -32002;

    if (isRpcDown) {
      const err = new Error('No se pudo conectar al RPC local (Hardhat). Verifica que hardhat node esté encendido en http://127.0.0.1:8545 y que MetaMask esté en la red Hardhat Local.');
      err.code = 'RPC_DOWN';
      throw err;
    }
    throw e;
  }
};

HotelSys.web3.payWithUSDC = async function payWithUSDC({ reservaId, amountUsdc, web3cfg }){
  try {
    await HotelSys.web3.ensureHardhatNetwork();
    await window.ethereum.request({ method: 'eth_requestAccounts' });

    const provider = new window.ethers.BrowserProvider(window.ethereum);
    const signer = await provider.getSigner();

    const usdcAddr = web3cfg?.usdcAddress || USDC_ADDRESS;
    const hotelAddr = web3cfg?.hotelAddress || HOTEL_ADDRESS;

    const usdc = new window.ethers.Contract(usdcAddr, web3cfg.usdcABI, signer);
    const hotel = new window.ethers.Contract(hotelAddr, web3cfg.hotelABI, signer);

    const amount = window.ethers.parseUnits(String(amountUsdc), 6);
    if (amount === 0n) {
      throw new Error('Monto inválido (0). Verifica noches/precio y la tasa antes de pagar.');
    }

    // Aprobar
    const tx1 = await usdc.approve(hotelAddr, amount);
    await tx1.wait();

    // Pagar
    const tx2 = await hotel.pagarReservaUSDC(String(reservaId), amount);
    const receipt = await tx2.wait();
    return receipt.hash;
  } catch (e) {
     // (Mismo manejo de error RPC que arriba)
     console.error(e);
     throw e;
  }
};
