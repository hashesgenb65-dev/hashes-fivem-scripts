const $ = (id) => document.getElementById(id);

function clamp(value) {
    const n = Number(value);
    if (!Number.isFinite(n)) return 0;
    return Math.max(0, Math.min(100, n));
}

function update(data) {
    $('health').style.width = clamp(data.health) + '%';
    $('armor').style.width = clamp(data.armor) + '%';

    $('location').classList.toggle('hidden', !data.showLocation);
    $('heading').textContent = data.heading || '';
    $('street').textContent = data.street || '';
    $('zone').textContent = data.zone || '';

    $('vehicle').classList.toggle('hidden', !data.inVehicle);
    $('speed').textContent = String(data.speed || 0);
    $('unit').textContent = data.unit || 'km/h';
}

window.addEventListener('message', (event) => {
    const message = event.data;
    if (!message || typeof message !== 'object') return;

    if (message.type === 'hud' && message.data) {
        update(message.data);
    } else if (message.type === 'visible') {
        $('root').classList.toggle('hidden', !message.value);
    }
});
