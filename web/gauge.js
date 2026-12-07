const SWEEP = 240;
const START = -120;
const MAX_RPM = 8;

const polar = (deg, r) => {
    const rad = ((deg - 90) * Math.PI) / 180;
    return [80 + r * Math.cos(rad), 80 + r * Math.sin(rad)];
};

const svgEl = (tag, attrs) => {
    const node = document.createElementNS('http://www.w3.org/2000/svg', tag);
    Object.entries(attrs).forEach(([k, v]) => node.setAttribute(k, String(v)));
    return node;
};

const addTick = (group, deg, major, value) => {
    const [x1, y1] = polar(deg, major ? 62 : 66);
    const [x2, y2] = polar(deg, 71);
    group.appendChild(svgEl('line', { x1, y1, x2, y2, class: major ? 'tick major' : 'tick' }));
    if (!major) return;
    const [tx, ty] = polar(deg, 52);
    const label = svgEl('text', { x: tx, y: ty, class: 'tick-label' });
    label.textContent = value;
    group.appendChild(label);
};

const drawRedline = () => {
    const from = START + SWEEP * (6.5 / MAX_RPM);
    const [x1, y1] = polar(from, 71);
    const [x2, y2] = polar(START + SWEEP, 71);
    document.getElementById('redline').setAttribute('d', `M${x1} ${y1} A71 71 0 0 1 ${x2} ${y2}`);
};

const buildGauge = () => {
    const group = document.getElementById('ticks');
    group.replaceChildren();
    for (let i = 0; i <= MAX_RPM * 2; i++) {
        addTick(group, START + (SWEEP * i) / (MAX_RPM * 2), i % 2 === 0, i / 2);
    }
    drawRedline();
};

const setRpm = (rpm) => {
    const value = Math.max(0, Math.min(1, rpm));
    document.getElementById('needle').style.transform = `rotate(${START + SWEEP * value}deg)`;
};
