const button = document.querySelector('#connect');
const statusText = document.querySelector('#status');
const detail = document.querySelector('#detail');
const dot = document.querySelector('#dot');
const error = document.querySelector('#error');
const results = document.querySelector('#results');
const servicesList = document.querySelector('#services');
let device;

button.addEventListener('click', async () => {
  error.textContent = '';
  if (!navigator.bluetooth) {
    error.textContent = 'Bluetooth access is unavailable here. Open this page in Bluefy on your iPhone.';
    return;
  }
  button.disabled = true;
  button.textContent = 'Looking nearby…';
  statusText.textContent = 'Choose your band';
  detail.textContent = 'Select Galaxy Fit3 in the Bluetooth list.';
  try {
    device = await navigator.bluetooth.requestDevice({
      filters: [{ namePrefix: 'Galaxy Fit3' }, { namePrefix: 'SM-R390' }],
      optionalServices: ['heart_rate', '00001a1a-0000-1000-8000-00805f9b34fb']
    });
    statusText.textContent = 'Connecting…';
    detail.textContent = 'Accept any pairing prompt on your iPhone.';
    device.addEventListener('gattserverdisconnected', disconnected);
    const server = await device.gatt.connect();
    dot.style.background = '#188253';
    statusText.textContent = 'Connected to your Fit3';
    detail.textContent = 'Checking what the band makes available…';
    const services = await server.getPrimaryServices();
    servicesList.replaceChildren();
    for (const service of services) {
      const item = document.createElement('li');
      item.textContent = service.uuid;
      servicesList.append(item);
    }
    results.hidden = false;
    detail.textContent = services.length ? `${services.length} Bluetooth service${services.length === 1 ? '' : 's'} found. This confirms a link; health data still needs protocol support.` : 'Connected, but no readable services were listed.';
    const heartService = services.find(s => s.uuid === '0000180d-0000-1000-8000-00805f9b34fb');
    const hrHint = document.querySelector('#hr-hint');
    if (heartService) {
      try {
        const measurement = await heartService.getCharacteristic('heart_rate_measurement');
        await measurement.startNotifications();
        measurement.addEventListener('characteristicvaluechanged', event => {
          const data = event.target.value;
          const flags = data.getUint8(0);
          const bpm = flags & 1 ? data.getUint16(1, true) : data.getUint8(1);
          document.querySelector('#bpm').textContent = bpm;
          document.querySelector('#heart-rate').hidden = false;
        });
        hrHint.textContent = 'Waiting for the Fit3 to send a heart-rate reading… Keep the band snug on your wrist.';
      } catch (e) {
        hrHint.textContent = 'The Fit3 advertises heart-rate support, but it did not allow a live reading in this connection.';
      }
    } else {
      hrHint.textContent = 'No standard heart-rate service was reported in this connection.';
    }
    document.querySelector('#disconnect').hidden = false;
    button.textContent = 'Connected';
  } catch (e) {
    statusText.textContent = 'Not connected yet';
    detail.textContent = 'Keep the band nearby and awake, then try again.';
    error.textContent = e.name === 'NotFoundError' ? 'No matching band selected. Wake the Fit3 and try again.' : (e.message || 'Bluetooth connection did not complete.');
    button.textContent = 'Try again';
    dot.style.background = '#c6cec9';
  } finally { button.disabled = false; }
});
function disconnected() {
  statusText.textContent = 'Band disconnected';
  detail.textContent = 'Keep the Fit3 nearby and try again.';
  dot.style.background = '#c6cec9';
  button.textContent = 'Find my Fit3';
  document.querySelector('#disconnect').hidden = true;
}
document.querySelector('#disconnect').addEventListener('click', () => device?.gatt?.disconnect());
