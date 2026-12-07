const $ = (id) => document.getElementById(id);
const state = { config: null };

const setIndicator = (id, visible, on, warn) => {
    const node = $(id);
    node.classList.toggle('hidden', !visible);
    node.classList.toggle('on', on);
    node.classList.toggle('warn', warn);
};

const updateLocation = (location) => {
    $('location').classList.toggle('hidden', !location);
    if (!location) return;
    $('direction').textContent = location.direction;
    $('street').textContent = location.street;
    $('zone').textContent = location.zone;
};

const updateFuel = (fuel) => {
    $('fuel-wrap').classList.toggle('hidden', fuel === false);
    if (fuel === false) return;
    $('fuel-bar').style.width = `${fuel}%`;
    $('fuel-value').textContent = `${fuel}%`;
    $('fuel-wrap').classList.toggle('low', fuel <= state.config.vehicle.lowFuel);
};

const updateVehicle = (vehicle) => {
    $('vehicle').classList.toggle('hidden', !vehicle);
    if (!vehicle) return;
    $('speed').textContent = vehicle.speed;
    $('gear').textContent = vehicle.gear;
    setRpm(vehicle.rpm);
    updateFuel(vehicle.fuel);
    const belt = vehicle.seatbelt;
    setIndicator('seatbelt', belt === true || belt === false, belt === true, belt === false && vehicle.speed > 10);
    setIndicator('engine', vehicle.engine === true, false, true);
};

const placeMap = (map) => {
    const hud = $('hud');
    hud.classList.toggle('square-map', Boolean(map && map.square));
    hud.classList.toggle('round-map', Boolean(map && !map.square));
    if (!map || map.square) return;
    hud.style.setProperty('--map-left', `${(map.left * 100).toFixed(3)}vw`);
    hud.style.setProperty('--map-bottom', `${(map.bottom * 100).toFixed(3)}vh`);
    hud.style.setProperty('--map-size', `${(map.size * 100).toFixed(3)}vh`);
};

const init = (data) => {
    state.config = data;
    placeMap(data.minimap);
    document.documentElement.dir = data.rtl ? 'rtl' : 'ltr';
    $('unit').textContent = data.unit === 'mph' ? data.text.mph : data.text.kmh;
    buildDock(data);
    buildGauge();
};

const update = (data) => {
    $('hud').classList.toggle('hidden', !data.show || !state.config);
    if (!data.show || !state.config) return;
    updateStatus(data.status, state.config.text.voiceLevels || []);
    updateVehicle(data.vehicle);
    $('hud').classList.toggle('with-map', Boolean(data.map));
    updateLocation(data.location);
};

window.addEventListener('message', (e) => {
    if (e.data.action === 'init') init(e.data);
    if (e.data.action === 'update') update(e.data);
});

fetch(`https://${GetParentResourceName()}/ready`, { method: 'POST', body: '{}' }).catch(() => {});
